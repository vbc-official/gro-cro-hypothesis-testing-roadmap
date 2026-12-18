<#
.SYNOPSIS
PowerShell runner for standalone skill repository gro-cro-hypothesis-testing-roadmap.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/gro-cro-hypothesis-testing-roadmap'
)

$ErrorActionPreference = 'Stop'
$SkillId = '334'
$SkillSlug = 'gro-cro-hypothesis-testing-roadmap'
$RepoUrl = 'https://github.com/vbc-official/gro-cro-hypothesis-testing-roadmap.git'

$RequiredInputs = @(
    @{ Field = 'Page-Level Funnel Analytics'; Detail = 'Monthly unique visitors, bounce rate, and step-by-step conversion rates for key landing, product, pricing, and checkout pages.' },
    @{ Field = 'Qualitative Friction Evidence'; Detail = 'Session recordings, heatmaps, exit-intent surveys, support tickets, or user-testing transcripts.' },
    @{ Field = 'Experimentation Tooling & Constraints'; Detail = 'A/B testing platform, dev capacity per sprint, and maximum acceptable test duration.' },
    @{ Field = 'Revenue & Guardrail Baseline'; Detail = 'Current AOV, Revenue Per Visitor (RPV), refund rate, and core web vitals.' }
)
$Checklist = @(
    'Research synthesis deck combining analytics drop-offs with qualitative UX findings.',
    'Prioritized 12-week CRO roadmap with ICE/PXL scores and sample-size runtime estimates.',
    'Formal hypothesis brief and QA checklist for the top 3 upcoming experiments.',
    'Standardized experiment results template for post-test archival.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Building a Data-Backed Conversion Rate Optimization (CRO) Roadmap'
            Category = 'Growth, Paid Ads & CRO'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
