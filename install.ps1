<#
.SYNOPSIS
    Installer lintas AI coding agent untuk SuperVibe Skill di Windows PowerShell.
    Menggunakan Directory Junction (tidak memerlukan hak Administrator).

.EXAMPLE
    .\install.ps1
    .\install.ps1 supervibe-router lean-engineering-workflow vibe-coding-security-guard
    .\install.ps1 -WithVendor
    .\install.ps1 -Copy
#>

param(
    [switch]$WithVendor,
    [switch]$Copy,
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Skills
)

$ErrorActionPreference = "Stop"

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillsSrc = Join-Path $RepoDir "skills"

$Targets = @(
    (Join-Path $HOME ".claude\skills"),
    (Join-Path $HOME ".codex\skills"),
    (Join-Path $HOME ".gemini\skills"),
    (Join-Path $HOME ".gemini\antigravity\skills"),
    (Join-Path $HOME ".cursor\skills"),
    (Join-Path $HOME ".windsurf\skills"),
    (Join-Path $HOME ".opencode\skills"),
    (Join-Path $HOME ".config\agents\skills")
)

function Remove-ExistingDestination {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) {
        return
    }
    $item = Get-Item -LiteralPath $Path -Force
    if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
        # Aman untuk junction/symlink: hapus tautan saja tanpa menyentuh isi folder asli
        [System.IO.Directory]::Delete($Path)
    }
    else {
        Remove-Item -LiteralPath $Path -Recurse -Force
    }
}

function Install-Skill {
    param([string]$SkillName)
    $skillPath = Join-Path $SkillsSrc $SkillName
    $skillFile = Join-Path $skillPath "SKILL.md"
    if (-not (Test-Path -LiteralPath $skillFile)) {
        Write-Host "[SKIP] Skill tidak ditemukan: $SkillName" -ForegroundColor Yellow
        return
    }

    $usedFallbackCopy = $false
    foreach ($target in $Targets) {
        if (-not (Test-Path -LiteralPath $target)) {
            New-Item -ItemType Directory -Force -Path $target | Out-Null
        }
        $dest = Join-Path $target $SkillName
        Remove-ExistingDestination -Path $dest

        if ($Copy) {
            Copy-Item -LiteralPath $skillPath -Destination $dest -Recurse -Force
        }
        else {
            try {
                New-Item -ItemType Junction -Path $dest -Target $skillPath -ErrorAction Stop | Out-Null
            }
            catch {
                Copy-Item -LiteralPath $skillPath -Destination $dest -Recurse -Force
                $usedFallbackCopy = $true
            }
        }
    }

    if ($Copy -or $usedFallbackCopy) {
        Write-Host "[OK] Copied $SkillName -> semua direktori AI coding agent" -ForegroundColor Green
    }
    else {
        Write-Host "[OK] Linked $SkillName -> semua direktori AI coding agent" -ForegroundColor Green
    }
}

if ($WithVendor) {
    $gitmodulesPath = Join-Path $RepoDir ".gitmodules"
    if (Test-Path -LiteralPath $gitmodulesPath) {
        Write-Host "[INFO] Menginisialisasi submodule vendor-skills/ (--depth 1)..." -ForegroundColor Cyan
        git -C $RepoDir submodule update --init --depth 1
        if ($LASTEXITCODE -ne 0) {
            throw "Gagal mengunduh submodule vendor-skills/ (exit code $LASTEXITCODE)."
        }
    }
    else {
        Write-Host "[SKIP] .gitmodules tidak ditemukan; lewati unduhan vendor-skills/." -ForegroundColor Yellow
    }
}

if ($Skills -and $Skills.Count -gt 0) {
    foreach ($skillName in $Skills) {
        Install-Skill -SkillName $skillName
    }
}
else {
    Get-ChildItem -LiteralPath $SkillsSrc -Directory | Sort-Object Name | ForEach-Object {
        Install-Skill -SkillName $_.Name
    }
}

Write-Host ""
Write-Host "Selesai. SuperVibe Skill siap digunakan!" -ForegroundColor Cyan
Write-Host 'Coba ketik ke agent kamu: "Pakai supervibe-router untuk bikin fitur X"'
