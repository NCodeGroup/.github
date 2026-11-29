<#
.SYNOPSIS
    Tests tools/Update-InteractionLimit.ps1 without GitHub.

.DESCRIPTION
    Dot-sources the renewal script, replaces its Invoke-GhApi with a stand-in that answers from a table and records
    every call, and checks which repositories the renewal reads and renews, how it words each result, and that a
    repository list that can't be read stops it. The stand-in throws on a call it has no answer for, so a call the
    renewal shouldn't make fails the test. Needs no Pester and no network. Exits 1 on the first failed check.

.EXAMPLE
    ./tests/Test-InteractionLimit.ps1
#>
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

. (Join-Path $PSScriptRoot '../tools/Update-InteractionLimit.ps1')

$script:Answers = @{}
$script:Calls = [System.Collections.Generic.List[string]]::new()

function Assert-That([bool]$Condition, [string]$Message) {
    if (-not $Condition) { throw "FAILED: $Message" }
}

# Replaces the script's own Invoke-GhApi: answers from the table and records the call.
function Invoke-GhApi([string[]]$Arguments) {
    $script:Calls.Add($Arguments -join ' ')
    $key = if ($Arguments[0] -eq '-X') { "$($Arguments[1]) $($Arguments[2])" } else { "GET $($Arguments[0])" }
    if (-not $script:Answers.ContainsKey($key)) { throw "unexpected call: $key" }
    $script:Answers[$key]
}

function New-Answer([bool]$Ok, [string]$Text) {
    [pscustomobject]@{ Ok = $Ok; Text = $Text }
}

function New-Repository([string]$Name, [bool]$Archived = $false, [bool]$Fork = $false) {
    [pscustomobject]@{ name = $Name; archived = $Archived; fork = $Fork }
}

function New-PolicyAnswer([string]$Property, [string]$Value) {
    $json = ConvertTo-Json -InputObject @([pscustomobject]@{ property_name = $Property; value = $Value }) -Compress -Depth 5
    New-Answer $true $json
}

$limitAnswer = '{"limit":"collaborators_only","origin":"repository","expires_at":"2027-06-01T06:23:00Z"}'

# Page 1 holds 98 archived repositories, a fork and alpha: 100 in all, so the renewal asks for page 2.
$page1 = @(1..98 | ForEach-Object { New-Repository "old$_" -Archived $true }) + (New-Repository 'fork1' -Fork $true) + (New-Repository 'alpha')
$page2 = @('bravo', 'charlie', 'delta', 'echo', 'foxtrot', 'golf', 'hotel', 'india', 'juliet', 'kilo' | ForEach-Object { New-Repository $_ })
Assert-That ($page1.Count -eq 100) 'page 1 holds 100 repositories'

$script:Answers['GET orgs/Acme/repos?type=public&per_page=100&page=1'] = New-Answer $true (ConvertTo-Json -InputObject $page1 -Compress -Depth 5)
$script:Answers['GET orgs/Acme/repos?type=public&per_page=100&page=2'] = New-Answer $true (ConvertTo-Json -InputObject $page2 -Compress -Depth 5)

$script:Answers['GET repos/Acme/alpha/properties/values'] = New-PolicyAnswer 'contribution-policy' 'maintainers'
$script:Answers['GET repos/Acme/bravo/properties/values'] = New-Answer $true '[]'
$script:Answers['GET repos/Acme/charlie/properties/values'] = New-PolicyAnswer 'contribution-policy' 'curated'
$script:Answers['GET repos/Acme/delta/properties/values'] = New-PolicyAnswer 'contribution-policy' 'open'
$script:Answers['GET repos/Acme/echo/properties/values'] = New-Answer $false 'gh: Not Found (HTTP 404)'
$script:Answers['GET repos/Acme/foxtrot/properties/values'] = New-PolicyAnswer 'contribution-policy' 'Maintainers'
$script:Answers['GET repos/Acme/golf/properties/values'] = New-PolicyAnswer 'other' 'x'
$script:Answers['GET repos/Acme/hotel/properties/values'] = New-Answer $true 'not json'
$script:Answers['GET repos/Acme/india/properties/values'] = New-PolicyAnswer 'contribution-policy' 'maintainers'
$script:Answers['GET repos/Acme/juliet/properties/values'] = New-PolicyAnswer 'contribution-policy' 'maintainers'
$script:Answers['GET repos/Acme/kilo/properties/values'] = New-Answer $true '{}'

$script:Answers['PUT repos/Acme/alpha/interaction-limits'] = New-Answer $true $limitAnswer
$script:Answers['PUT repos/Acme/bravo/interaction-limits'] = New-Answer $true $limitAnswer
$script:Answers['PUT repos/Acme/foxtrot/interaction-limits'] = New-Answer $false 'gh: Conflict (HTTP 409)'
$script:Answers['PUT repos/Acme/golf/interaction-limits'] = New-Answer $true '{}'
$script:Answers['PUT repos/Acme/india/interaction-limits'] = New-Answer $true '{"limit":"existing_users","origin":"repository","expires_at":"2027-06-01T06:23:00Z"}'
$script:Answers['PUT repos/Acme/juliet/interaction-limits'] = New-Answer $true '{"limit":"collaborators_only","origin":"repository"}'

$results = @(Update-InteractionLimit -Owner 'Acme')

Assert-That (($results.Repository -join ',') -ceq 'alpha,bravo,charlie,delta,echo,foxtrot,golf,hotel,india,juliet,kilo') 'the results are alpha to kilo in order'
Assert-That (($results.Action -join ',') -ceq 'renewed,renewed,left,left,failed,failed,failed,failed,failed,failed,failed') "the actions are renewed, renewed, left, left, then seven failed, not $($results.Action -join ', ')"
Assert-That ($results[0].Detail.Contains('expires 2027-06-01T06:23:00Z')) "alpha's detail shows the expiry as GitHub wrote it: $($results[0].Detail)"
Assert-That ($results[1].Detail.Contains('none, so closed')) "bravo's detail says it has no policy: $($results[1].Detail)"
Assert-That ($results[5].Detail.Contains('HTTP 409')) "foxtrot's detail shows the refusal: $($results[5].Detail)"
Assert-That ($results[4].Detail.Contains("couldn't read the contribution-policy property")) "echo's detail says its property can't be read: $($results[4].Detail)"
Assert-That ($results[7].Detail.Contains('an answer that is not JSON')) "hotel's detail says its answer is not JSON: $($results[7].Detail)"
Assert-That ($results[8].Detail.Contains('has no collaborators_only limit and expiry')) "india's detail says the answer has the wrong limit: $($results[8].Detail)"
Assert-That ($results[9].Detail.Contains('has no collaborators_only limit and expiry')) "juliet's detail says the answer has no expiry: $($results[9].Detail)"
Assert-That ($results[10].Detail.Contains('not a list of property values')) "kilo's detail says its answer is not a list: $($results[10].Detail)"

$puts = @($script:Calls | Where-Object { $_.StartsWith('-X PUT ') })
$expectedPuts = @('alpha', 'bravo', 'foxtrot', 'golf', 'india', 'juliet' | ForEach-Object { "-X PUT repos/Acme/$_/interaction-limits -f limit=collaborators_only -f expiry=six_months" })
Assert-That (($puts -join "`n") -ceq ($expectedPuts -join "`n")) "the PUT calls are exactly those for alpha, bravo, foxtrot, golf, india and juliet, not: $($puts -join '; ')"
Assert-That (@($script:Calls | Where-Object { $_.Contains('repos/Acme/old') -or $_.Contains('repos/Acme/fork1/') }).Count -eq 0) 'archived repositories and forks are never read'

# A failed repository fails the run.
$script:Calls.Clear()
$code = @(Invoke-InteractionLimitRenewal -Owner 'Acme' 6>$null)
Assert-That ($code.Count -eq 1 -and $code[0] -eq 1) "a run with failed repositories returns exactly the exit code 1, not: $($code -join ', ')"

# A run without a failure exits 0.
$script:Answers = @{}
$script:Calls.Clear()
$script:Answers['GET orgs/Acme/repos?type=public&per_page=100&page=1'] = New-Answer $true (ConvertTo-Json -InputObject @(New-Repository 'alpha') -Compress -Depth 5)
$script:Answers['GET repos/Acme/alpha/properties/values'] = New-PolicyAnswer 'contribution-policy' 'maintainers'
$script:Answers['PUT repos/Acme/alpha/interaction-limits'] = New-Answer $true $limitAnswer
$code = @(Invoke-InteractionLimitRenewal -Owner 'Acme' 6>$null)
Assert-That ($code.Count -eq 1 -and $code[0] -eq 0) "a clean run returns exactly the exit code 0, not: $($code -join ', ')"

# A repository list that can't be read stops the run.
$script:Answers = @{}
$script:Calls.Clear()
$script:Answers['GET orgs/Acme/repos?type=public&per_page=100&page=1'] = New-Answer $false 'gh: Forbidden (HTTP 403)'
$message = $null
try {
    [void](Update-InteractionLimit -Owner 'Acme')
} catch {
    $message = $_.Exception.Message
}
Assert-That ($null -ne $message) 'an unreadable repository list throws'
Assert-That ($message.Contains("couldn't list the public repositories")) "the message says the list can't be read: $message"
$code = @(Invoke-InteractionLimitRenewal -Owner 'Acme' 6>$null)
Assert-That ($code.Count -eq 1 -and $code[0] -eq 1) "an unreadable repository list returns exactly the exit code 1, not: $($code -join ', ')"

# A repository list that isn't an array stops the run too.
$script:Answers = @{}
$script:Calls.Clear()
$script:Answers['GET orgs/Acme/repos?type=public&per_page=100&page=1'] = New-Answer $true '{}'
$message = $null
try {
    [void](Update-InteractionLimit -Owner 'Acme')
} catch {
    $message = $_.Exception.Message
}
Assert-That ($null -ne $message) 'a repository list that is not an array throws'
Assert-That ($message.Contains("couldn't list the public repositories")) "the message says a list that is not an array can't be read: $message"

Write-Host 'Interaction limit tests passed.'
