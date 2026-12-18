<#
.SYNOPSIS
PowerShell runner for standalone skill repository seo-saas-comparison-alternatives-copy.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/seo-saas-comparison-alternatives-copy'
)

$ErrorActionPreference = 'Stop'
$SkillId = '314'
$SkillSlug = 'seo-saas-comparison-alternatives-copy'
$RepoUrl = 'https://github.com/vbc-official/seo-saas-comparison-alternatives-copy.git'

$RequiredInputs = @(
    @{ Field = 'Competitor Profile & Positioning'; Detail = 'Target competitor''s pricing tiers, core strengths, known user complaints (from G2/Capterra/Reddit), and ideal customer.' },
    @{ Field = 'Your Product Differentiators'; Detail = 'Exact workflows, pricing advantages, UX differences, and customer segments where your product clearly wins.' },
    @{ Field = 'Migration & Switching Proof'; Detail = 'Importer tools, onboarding timeline, and quotes from customers who switched from that competitor.' },
    @{ Field = 'Target Query & Page Type'; Detail = 'Whether the URL is a 1-v-1 comparison (`A vs B`) or a multi-option roundup (`Top B Alternatives`).' }
)
$Checklist = @(
    'Complete comparison or alternatives page copy deck with TL;DR verdict, factual table, workflow breakdowns, and FAQ.',
    'Verified competitor fact sheet with source URLs and verification date.',
    'Switcher customer proof and migration-timeline section.',
    'Honesty, trademark-compliance, and dated-claim QA sign-off.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Honest, High-Converting Comparison and Alternatives Pages'
            Category = 'SEO, Content & Copywriting'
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
