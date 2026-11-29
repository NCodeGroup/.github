<#
.SYNOPSIS
    Renews the collaborators_only interaction limit, for six months, on every public repository of an organization whose
    contribution policy makes it closed.

.DESCRIPTION
    A repository's interaction limit lasts six months at most, so a repository that takes no outside contributions stays
    closed only while the limit is renewed. This script lists the organization's public repositories, skips the archived
    ones and the forks, reads each remaining repository's `contribution-policy` custom property, and renews the limit
    with `PUT repos/{owner}/{repo}/interaction-limits` (limit `collaborators_only`, expiry `six_months`). It prints each
    new expiry as GitHub wrote it.

    The property is compared case-sensitively, as the repository baseline does. A repository whose policy is
    `maintainers`, that has no policy, or whose policy is none of `open`, `curated` and `maintainers` is renewed, because
    ADR-0052 decision 4 enforces a repository without a policy as `maintainers`. A repository whose policy is `open` or
    `curated` is left alone: ADR-0052 gives neither an interaction limit.

    A property that can't be read, a refused renewal, or an answer without a collaborators_only limit and an expiry fails
    that repository, and so does a property answer that isn't a list. The script tries every repository, then exits 1.
    A repository list that can't be read stops the run at once with exit 1. It exits 0 when no repository failed.
    ADR-1002 in docs/decisions/ says why.

    It talks to GitHub through gh, which needs GH_TOKEN: a token with Administration: write on the repositories. The
    interaction-limits workflow passes a GitHub App's token. When dot-sourced, the script only defines its functions.

.PARAMETER Owner
    The organization whose public repositories to renew. NCodeGroup by default.

.EXAMPLE
    ./tools/Update-InteractionLimit.ps1
#>
[CmdletBinding()]
param(
    [string]$Owner = 'NCodeGroup'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$policyProperty = 'contribution-policy'
$pageSize = 100
$renewedLimit = 'collaborators_only'
$renewedExpiry = 'six_months'

# Runs gh api and returns whether it succeeded with its output, so that a caller can word the failure.
function Invoke-GhApi([string[]]$Arguments) {
    # Under Stop, a stderr line from gh would throw before its exit code is read, so the exit code decides.
    $ErrorActionPreference = 'Continue'
    $out = @(& gh api @Arguments 2>&1)
    $ok = ($LASTEXITCODE -eq 0)
    $stdout = @($out | Where-Object { $_ -isnot [System.Management.Automation.ErrorRecord] } | ForEach-Object { "$_" })
    $stderr = @($out | Where-Object { $_ -is [System.Management.Automation.ErrorRecord] } | ForEach-Object { "$_" })
    # Only stdout is parsed; stderr is kept for the message of a failed call.
    $text = if ($ok) { $stdout -join "`n" } else { (@($stderr) + @($stdout)) -join "`n" }
    return [pscustomobject]@{ Ok = $ok; Text = $text }
}

# Collapses whitespace, so that a gh message fits on one line.
function Format-GhText([string]$Text) { ($Text -replace '\s+', ' ').Trim() }

# Renews the limit of every closed public repository, and returns one result per repository, sorted by name.
function Update-InteractionLimit([string]$Owner) {
    $repositories = @()
    for ($page = 1; ; $page++) {
        $r = Invoke-GhApi -Arguments @("orgs/$Owner/repos?type=public&per_page=$pageSize&page=$page")
        if (-not $r.Ok) {
            throw "couldn't list the public repositories: $(Format-GhText $r.Text)"
        }
        $items = ConvertFrom-Json -InputObject $r.Text -NoEnumerate
        if ($items -isnot [array]) {
            throw "couldn't list the public repositories: $(Format-GhText $r.Text)"
        }
        $repositories += @($items | Where-Object { -not $_.archived -and -not $_.fork })
        if ($items.Count -lt $pageSize) { break }
    }

    foreach ($repository in @($repositories | Sort-Object -Property name)) {
        $name = $repository.name
        $action = 'failed'
        $detail = ''

        $r = Invoke-GhApi -Arguments @("repos/$Owner/$name/properties/values")
        if (-not $r.Ok) {
            $detail = "couldn't read the contribution-policy property: $(Format-GhText $r.Text)"
        } else {
            $properties = $null
            $isJson = $true
            try {
                $properties = ConvertFrom-Json -InputObject $r.Text -NoEnumerate
            } catch {
                $isJson = $false
            }
            if (-not $isJson) {
                $detail = "couldn't read the contribution-policy property: an answer that is not JSON"
            } elseif ($properties -isnot [array]) {
                $detail = "couldn't read the contribution-policy property: an answer that is not a list of property values"
            } else {
                $entry = @($properties | Where-Object { $_.property_name -eq $policyProperty }) | Select-Object -First 1
                $value = if ($entry) { $entry.value } else { $null }

                $why = $null
                if ($null -ne $value -and $value -cin 'open', 'curated') {
                    $action = 'left'
                    $detail = "contribution policy $value; interaction limit left as it is"
                } elseif ($null -ne $value -and $value -ceq 'maintainers') {
                    $why = 'maintainers'
                } elseif ([string]::IsNullOrEmpty($value)) {
                    $why = 'none, so closed (ADR-0052)'
                } else {
                    $why = "'$value', which isn't open, curated or maintainers, so closed (ADR-0052)"
                }

                if ($null -ne $why) {
                    $r = Invoke-GhApi -Arguments @('-X', 'PUT', "repos/$Owner/$name/interaction-limits", '-f', "limit=$renewedLimit", '-f', "expiry=$renewedExpiry")
                    $text = Format-GhText $r.Text
                    if (-not $r.Ok) {
                        $detail = "contribution policy $why; renewal refused: $text"
                    } else {
                        # The expires_at is read from the raw text because ConvertFrom-Json turns it into a local DateTime,
                        # and the run prints the date as GitHub wrote it.
                        $limit = [regex]::Match($r.Text, '"limit"\s*:\s*"([^"]+)"')
                        $expires = [regex]::Match($r.Text, '"expires_at"\s*:\s*"([^"]+)"')
                        if (-not $limit.Success -or $limit.Groups[1].Value -cne $renewedLimit -or -not $expires.Success -or -not $expires.Groups[1].Value) {
                            $detail = "contribution policy $why; the renewal's answer has no collaborators_only limit and expiry: $text"
                        } else {
                            $action = 'renewed'
                            $detail = "contribution policy $why; interaction limit $renewedLimit renewed, expires $($expires.Groups[1].Value)"
                        }
                    }
                }
            }
        }

        [pscustomobject]@{ Repository = $name; Action = $action; Detail = $detail }
    }
}

# Prints the results and returns the exit code: 1 when the list can't be read or a repository failed, else 0.
function Invoke-InteractionLimitRenewal([string]$Owner) {
    try {
        $results = @(Update-InteractionLimit -Owner $Owner)
    } catch {
        Write-Host "${Owner}: $($_.Exception.Message)"
        return 1
    }

    foreach ($result in $results) {
        Write-Host "$($result.Repository): $($result.Detail)"
    }
    $renewed = @($results | Where-Object { $_.Action -eq 'renewed' }).Count
    $left = @($results | Where-Object { $_.Action -eq 'left' }).Count
    $failed = @($results | Where-Object { $_.Action -eq 'failed' }).Count
    Write-Host "Renewed $renewed, left $left as they are, $failed failed."
    if ($failed -gt 0) { return 1 }
    return 0
}

if ($MyInvocation.InvocationName -eq '.') { return }

exit (Invoke-InteractionLimitRenewal -Owner $Owner)
