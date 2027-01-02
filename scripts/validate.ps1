<#
.SYNOPSIS
    Zero-dependency validator for the Q-Yay skill repository.
    Checks SKILL.md frontmatter, description budget, relative links, BOM, and line endings.
#>

param(
    [int]$MaxDescChars = 260,
    [int]$MaxTotalDescChars = 7000
)

$ErrorActionPreference = "Stop"

$RepoDir = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$SkillsDir = Join-Path $RepoDir "skills"
$Errors = New-Object System.Collections.Generic.List[string]
$TotalDescChars = 0
$SkillCount = 0

if (-not (Test-Path -LiteralPath $SkillsDir)) {
    throw "skills/ directory not found at $SkillsDir"
}

$SkillFolders = Get-ChildItem -LiteralPath $SkillsDir -Directory | Sort-Object Name

foreach ($folder in $SkillFolders) {
    $skillFile = Join-Path $folder.FullName "SKILL.md"
    if (-not (Test-Path -LiteralPath $skillFile)) {
        $Errors.Add("Missing SKILL.md in skills/$($folder.Name)")
        continue
    }

    $SkillCount++
    $raw = [System.IO.File]::ReadAllText($skillFile, [System.Text.Encoding]::UTF8)

    if ($raw -match "(?s)^---\nname:\s*([^\n]+)\ndescription:\s*([^\n]+)\n---") {
        $name = $Matches[1].Trim()
        $desc = $Matches[2].Trim()

        if ($name -ne $folder.Name) {
            $Errors.Add("Frontmatter name mismatch in skills/$($folder.Name)/SKILL.md: name='$name'")
        }
        if ([string]::IsNullOrWhiteSpace($desc)) {
            $Errors.Add("Empty description in skills/$($folder.Name)/SKILL.md")
        }
        if ($desc.Length -gt $MaxDescChars) {
            $Errors.Add("Description too long ($($desc.Length) > $MaxDescChars) in skills/$($folder.Name)/SKILL.md")
        }
        $TotalDescChars += $desc.Length
    }
    else {
        $Errors.Add("Invalid YAML frontmatter (expected single-line name + description with LF) in skills/$($folder.Name)/SKILL.md")
    }
}

if ($TotalDescChars -gt $MaxTotalDescChars) {
    $Errors.Add("Total description chars ($TotalDescChars) exceeds budget ($MaxTotalDescChars)")
}

# Validate relative references inside skills/
$SkillFiles = Get-ChildItem -LiteralPath $SkillsDir -Recurse -File -Include "*.md"
foreach ($file in $SkillFiles) {
    $relFile = $file.FullName.Substring($RepoDir.Length + 1).Replace('\', '/')
    $content = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)

    # 1. Markdown links [text](relative/path)
    $mdLinks = [regex]::Matches($content, '\[[^\]]+\]\(([^)#\s]+)\)')
    foreach ($m in $mdLinks) {
        $target = $m.Groups[1].Value
        if ($target -match '^(https?:|mailto:|data:)') { continue }
        $resolved = Join-Path $file.DirectoryName ($target.Replace('/', '\'))
        if (-not (Test-Path -LiteralPath $resolved)) {
            $Errors.Add("Broken markdown link in $relFile -> $target")
        }
    }

    # 2. Inline code paths matching ../<skill>/SKILL.md, references/*.md, or templates/*.html
    $codePaths = [regex]::Matches($content, '`((?:\.\./[a-z0-9-]+/SKILL\.md)|(?:(?:references|templates)/[a-z0-9._-]+))`')
    foreach ($m in $codePaths) {
        $target = $m.Groups[1].Value
        if ($target -match '\*') { continue }
        $resolved = Join-Path $file.DirectoryName ($target.Replace('/', '\'))
        if (-not (Test-Path -LiteralPath $resolved)) {
            $Errors.Add("Broken code path reference in $relFile -> $target")
        }
    }
}

# Validate router & README coverage for every skill folder
$RouterPath = Join-Path $SkillsDir "q-yay-router/SKILL.md"
$RouterText = if (Test-Path -LiteralPath $RouterPath) { [System.IO.File]::ReadAllText($RouterPath, [System.Text.Encoding]::UTF8) } else { "" }
foreach ($folder in $SkillFolders) {
    if ($folder.Name -ne "q-yay-router" -and $RouterText -notmatch [regex]::Escape($folder.Name)) {
        $Errors.Add("Orphan skill not routed in skills/q-yay-router/SKILL.md: $($folder.Name)")
    }
}

# Validate UTF-8 no BOM & line endings (exclude .git, node_modules, and vendor-skills)
$CheckFiles = Get-ChildItem -LiteralPath $RepoDir -Recurse -File |
    Where-Object {
        $_.FullName -notmatch '\\\.git(\\|$)' -and
        $_.FullName -notmatch '\\node_modules(\\|$)' -and
        $_.FullName -notmatch '\\vendor-skills(\\|$)' -and
        ($_.Extension -in '.sh', '.ps1', '.md', '.html' -or $_.Name -like '.git*')
    }

foreach ($f in $CheckFiles) {
    $rel = $f.FullName.Substring($RepoDir.Length + 1).Replace('\', '/')
    $bytes = [System.IO.File]::ReadAllBytes($f.FullName)
    if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
        $Errors.Add("UTF-8 BOM detected in $rel")
    }
    $text = [System.Text.Encoding]::UTF8.GetString($bytes)
    $crlfCount = ([regex]::Matches($text, "`r`n")).Count
    if ($f.Extension -in '.sh', '.md', '.html' -and $crlfCount -gt 0) {
        $Errors.Add("CRLF line endings detected in LF-only file: $rel ($crlfCount CRLFs)")
    }
}

# Verify skill count & catalog coverage in README.md and README.id.md
foreach ($readmeName in @("README.md", "README.id.md")) {
    $rp = Join-Path $RepoDir $readmeName
    if (Test-Path -LiteralPath $rp) {
        $rt = [System.IO.File]::ReadAllText($rp, [System.Text.Encoding]::UTF8)
        if ($rt -notmatch "\b$SkillCount\s+(?:core\s+)?skills\b" -and $rt -notmatch "\b$SkillCount\s+skill\b") {
            $Errors.Add("Skill count ($SkillCount) not mentioned accurately in $readmeName")
        }
        foreach ($folder in $SkillFolders) {
            if ($rt -notmatch [regex]::Escape($folder.Name)) {
                $Errors.Add("Skill '$($folder.Name)' missing from $readmeName")
            }
        }
    }
}

Write-Host "Validated $SkillCount skills | Total description chars: $TotalDescChars / $MaxTotalDescChars" -ForegroundColor Cyan

if ($Errors.Count -gt 0) {
    Write-Host "[FAIL] Found $($Errors.Count) issue(s):" -ForegroundColor Red
    foreach ($err in $Errors) {
        Write-Host "  - $err" -ForegroundColor Red
    }
    exit 1
}

Write-Host "[PASS] All Q-Yay checks passed!" -ForegroundColor Green
exit 0
