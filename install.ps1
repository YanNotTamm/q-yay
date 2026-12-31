<#
.SYNOPSIS
    Cross-agent installer for Q-Yay (Quality Your Agents Yield) on Windows PowerShell.
    Uses Directory Junctions (no Administrator privileges required) with an interactive EN/ID wizard.

.EXAMPLE
    .\install.ps1
    .\install.ps1 -Wizard
    .\install.ps1 -Lang en -RouterOnly
    .\install.ps1 -Lang id -Yes
    .\install.ps1 q-yay-router lean-engineering-workflow vibe-coding-security-guard
    .\install.ps1 -Project C:\path\to\my-app -RouterOnly
    .\install.ps1 -WithVendor
    .\install.ps1 -AllAgents
    .\install.ps1 -Copy
    .\install.ps1 -Uninstall
    .\install.ps1 -Update
    .\install.ps1 -List
    .\install.ps1 -ShowExternal
    .\install.ps1 -Help
#>

param(
    [ValidateSet("en", "id")]
    [string]$Lang,
    [switch]$Wizard,
    [switch]$Yes,
    [switch]$WithVendor,
    [switch]$Copy,
    [switch]$RouterOnly,
    [switch]$AllAgents,
    [switch]$Uninstall,
    [switch]$Update,
    [switch]$List,
    [switch]$ShowExternal,
    [switch]$Help,
    [string]$Project,
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Skills
)

$ErrorActionPreference = "Stop"

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillsSrc = Join-Path $RepoDir "skills"
$RouterPointerFile = Join-Path $SkillsSrc "q-yay-router\.q-yay-root"

# Resolve initial language: explicit -Lang > $env:QYAY_LANG > default "en"
$LangExplicit = -not [string]::IsNullOrWhiteSpace($Lang)
if (-not $LangExplicit) {
    if ($env:QYAY_LANG -in @("en", "id")) {
        $Lang = $env:QYAY_LANG
    }
    else {
        $Lang = "en"
    }
}

$Messages = @{
    en = @{
        Banner              = "Q-Yay (Quality Your Agents Yield) - Installer Wizard"
        UsageTitle          = "Usage: .\install.ps1 [OPTIONS] [skill-name...]"
        HelpBody            = @"
Options:
  -Wizard           Launch interactive EN/ID setup wizard
  -Lang <en|id>     Set language (English or Bahasa Indonesia; also via `$env:QYAY_LANG)
  -Yes              Skip interactive wizard and install all skills immediately
  -RouterOnly       Zero-Bloat mode: install ONLY q-yay-router (remove sibling Q-Yay skills in target)
  -Project <dir>    Install into <dir>\.agents\skills (single project scope)
  -WithVendor       Fetch 21 upstream repos into vendor-skills\ (shallow submodules)
  -AllAgents        Force-create and install into all 13 global agent directories
  -Copy             Copy folders instead of creating Directory Junctions
  -Update           Pull latest Q-Yay changes (git pull --ff-only) and sync new skills/submodules
  -Uninstall        Remove only Q-Yay skills from target directories (keeps third-party skills)
  -List             List all Q-Yay skills and exit
  -ShowExternal     Show curated external tools & MCP install guide (install-external.sh)
  -Help             Show this help guide

Examples:
  .\install.ps1
  .\install.ps1 -Wizard
  .\install.ps1 -Lang en -RouterOnly
  .\install.ps1 -Project C:\projects\web-app -RouterOnly
  .\install.ps1 q-yay-router lean-engineering-workflow vibe-coding-security-guard
  .\install.ps1 -Uninstall
"@
        ListHeader          = "Q-Yay Skills ({0} total):"
        ExtMissing          = "[SKIP] install-external.sh not found."
        WizardModeHeader    = "Select install mode:"
        WizardMode1         = "  [1] Router Only - every skill stays callable (Recommended, leanest context)"
        WizardMode2         = "  [2] All core skills ({0} skills)"
        WizardMode3         = "  [3] Pick specific skills"
        WizardMode4         = "  [4] Uninstall Q-Yay"
        WizardMode5         = "  [5] Update Q-Yay (git pull + sync new skills)"
        WizardChoicePrompt  = "Choice [1-5] (default 1)"
        WizardInvalidChoice = "[WARN] Invalid choice; defaulting to [1] Router Only."
        WizardPickPrompt    = "Enter skill numbers or names (comma or space separated, e.g. 1,14,15)"
        WizardNoValidSkills = "[ERROR] No valid skills selected. Aborting."
        WizardVendorPrompt  = "Also fetch 21 upstream repos into vendor-skills\ (--depth 1)? [y/N]"
        UpdatePull          = "[INFO] Pulling latest Q-Yay updates (git pull --ff-only)..."
        UpdateNotGit        = "[ERROR] Not a Git repository. Clone https://github.com/YanNotTamm/q-yay.git to use -Update."
        UpdatePullFailed    = "git pull --ff-only failed (exit code {0}). Commit/stash local changes and retry."
        UpdateKeepRouter    = "[INFO] Existing Zero-Bloat install detected; keeping -RouterOnly mode."
        UpdateKeepVendor    = "[INFO] Initialized vendor-skills\ detected; updating submodules too."
        ActiveTargets       = "[INFO] Active targets ({0}):"
        InitVendor          = "[INFO] Initializing vendor-skills\ submodules (--depth 1)..."
        VendorFallback      = "[WARN] Shallow pinned submodule checkout failed; retrying with latest shallow tip (--remote --depth 1 --force)..."
        VendorWarnContinue  = "[WARN] Some vendor-skills\ submodules failed to download; continuing with core Q-Yay skills."
        VendorFailed        = "Failed to fetch vendor-skills\ submodules (exit code {0})."
        NoGitmodules        = "[SKIP] .gitmodules not found; skipping vendor-skills\ download."
        SkillMissing        = "[SKIP] Skill not found: {0}"
        VerbCopied          = "Copied"
        VerbLinked          = "Linked"
        InstallOk           = "[OK] {0} {1} -> {2} target(s)"
        UninstallOk         = "[OK] Uninstall complete. Removed {0} Q-Yay entries from {1} target(s)."
        ZeroBloatActive     = "[INFO] Zero-Bloat mode active: only q-yay-router installed (.q-yay-root -> {0})."
        DoneHeader          = "Done. Q-Yay (Quality Your Agents Yield) is ready!"
        DoneHint            = 'Try telling your agent: "Use q-yay-router to build feature X"'
    }
    id = @{
        Banner              = "Q-Yay (Quality Your Agents Yield) - Wizard Installer"
        UsageTitle          = "Penggunaan: .\install.ps1 [OPSI] [nama-skill...]"
        HelpBody            = @"
Opsi:
  -Wizard           Jalankan wizard interaktif EN/ID
  -Lang <en|id>     Pilih bahasa (en = English, id = Bahasa Indonesia; atau `$env:QYAY_LANG)
  -Yes              Lewati wizard interaktif dan langsung pasang seluruh skill
  -RouterOnly       Mode Zero-Bloat: pasang HANYA q-yay-router (hapus skill saudara Q-Yay di target)
  -Project <dir>    Pasang ke <dir>\.agents\skills (khusus satu proyek)
  -WithVendor       Unduh 21 repositori upstream di vendor-skills\ (shallow submodule)
  -AllAgents        Paksa buat & pasang ke seluruh 13 direktori agent global
  -Copy             Salin folder alih-alih membuat Directory Junction
  -Update           Tarik pembaruan terbaru (git pull --ff-only) & sinkronkan skill/submodule baru
  -Uninstall        Hapus hanya skill Q-Yay dari direktori target (tanpa menyentuh skill lain)
  -List             Tampilkan daftar seluruh skill Q-Yay dan keluar
  -ShowExternal     Tampilkan panduan instalasi tool & MCP eksternal (install-external.sh)
  -Help             Tampilkan panduan bantuan ini

Contoh:
  .\install.ps1
  .\install.ps1 -Wizard
  .\install.ps1 -Lang id -RouterOnly
  .\install.ps1 -Project C:\projects\web-app -RouterOnly
  .\install.ps1 q-yay-router lean-engineering-workflow vibe-coding-security-guard
  .\install.ps1 -Uninstall
"@
        ListHeader          = "Q-Yay Skills ({0} total):"
        ExtMissing          = "[SKIP] install-external.sh tidak ditemukan."
        WizardModeHeader    = "Pilih mode instalasi:"
        WizardMode1         = "  [1] Router Saja - semua skill tetap bisa dipanggil (Direkomendasikan, paling hemat konteks)"
        WizardMode2         = "  [2] Semua skill inti ({0} skill)"
        WizardMode3         = "  [3] Pilih skill tertentu"
        WizardMode4         = "  [4] Uninstall Q-Yay"
        WizardMode5         = "  [5] Update Q-Yay (git pull + sinkron skill baru)"
        WizardChoicePrompt  = "Pilihan [1-5] (default 1)"
        WizardInvalidChoice = "[WARN] Pilihan tidak valid; memakai default [1] Router Saja."
        WizardPickPrompt    = "Masukkan nomor atau nama skill (pisahkan koma atau spasi, contoh: 1,14,15)"
        WizardNoValidSkills = "[ERROR] Tidak ada skill valid yang dipilih. Batal."
        WizardVendorPrompt  = "Sekalian unduh 21 repo upstream ke vendor-skills\ (--depth 1)? [y/N]"
        UpdatePull          = "[INFO] Menarik pembaruan terbaru Q-Yay (git pull --ff-only)..."
        UpdateNotGit        = "[ERROR] Folder ini bukan repositori Git. Clone https://github.com/YanNotTamm/q-yay.git untuk memakai -Update."
        UpdatePullFailed    = "git pull --ff-only gagal (exit code {0}). Commit/stash perubahan lokal lalu coba lagi."
        UpdateKeepRouter    = "[INFO] Terdeteksi mode Zero-Bloat sebelumnya; mempertahankan -RouterOnly."
        UpdateKeepVendor    = "[INFO] Terdeteksi vendor-skills\ aktif; sekalian memperbarui submodule."
        ActiveTargets       = "[INFO] Target aktif ({0}):"
        InitVendor          = "[INFO] Menginisialisasi submodule vendor-skills\ (--depth 1)..."
        VendorFallback      = "[WARN] Checkout shallow submodule yang dipin gagal; mencoba ulang dengan versi terbaru (--remote --depth 1 --force)..."
        VendorWarnContinue  = "[WARN] Sebagian submodule vendor-skills\ gagal diunduh; melanjutkan pemasangan skill inti Q-Yay."
        VendorFailed        = "Gagal mengunduh submodule vendor-skills\ (exit code {0})."
        NoGitmodules        = "[SKIP] .gitmodules tidak ditemukan; lewati unduhan vendor-skills\."
        SkillMissing        = "[SKIP] Skill tidak ditemukan: {0}"
        VerbCopied          = "Copied"
        VerbLinked          = "Linked"
        InstallOk           = "[OK] {0} {1} -> {2} target"
        UninstallOk         = "[OK] Uninstall selesai. {0} entri Q-Yay dihapus dari {1} target."
        ZeroBloatActive     = "[INFO] Mode Zero-Bloat aktif: hanya q-yay-router terpasang (.q-yay-root -> {0})."
        DoneHeader          = "Selesai. Q-Yay (Quality Your Agents Yield) siap digunakan!"
        DoneHint            = 'Coba ketik ke agent kamu: "Pakai q-yay-router untuk bikin fitur X"'
    }
}

function Get-Msg {
    param(
        [string]$Key,
        [object[]]$FormatArgs = @()
    )
    $template = $Messages[$Lang][$Key]
    if ($FormatArgs.Count -gt 0) {
        return ($template -f $FormatArgs)
    }
    return $template
}

$AgentTargets = @(
    @{ Name = "claude";             Parent = (Join-Path $HOME ".claude");              Path = (Join-Path $HOME ".claude\skills") },
    @{ Name = "codex";              Parent = (Join-Path $HOME ".codex");               Path = (Join-Path $HOME ".codex\skills") },
    @{ Name = "gemini";             Parent = (Join-Path $HOME ".gemini");              Path = (Join-Path $HOME ".gemini\skills") },
    @{ Name = "antigravity-config"; Parent = (Join-Path $HOME ".gemini\config");       Path = (Join-Path $HOME ".gemini\config\skills") },
    @{ Name = "antigravity";        Parent = (Join-Path $HOME ".gemini\antigravity");  Path = (Join-Path $HOME ".gemini\antigravity\skills") },
    @{ Name = "cursor";             Parent = (Join-Path $HOME ".cursor");              Path = (Join-Path $HOME ".cursor\skills") },
    @{ Name = "windsurf";           Parent = (Join-Path $HOME ".windsurf");            Path = (Join-Path $HOME ".windsurf\skills") },
    @{ Name = "windsurf-codeium";   Parent = (Join-Path $HOME ".codeium\windsurf");    Path = (Join-Path $HOME ".codeium\windsurf\skills") },
    @{ Name = "opencode";           Parent = (Join-Path $HOME ".opencode");            Path = (Join-Path $HOME ".opencode\skills") },
    @{ Name = "opencode-xdg";       Parent = (Join-Path $HOME ".config\opencode");     Path = (Join-Path $HOME ".config\opencode\skills") },
    @{ Name = "copilot";            Parent = (Join-Path $HOME ".copilot");             Path = (Join-Path $HOME ".copilot\skills") },
    @{ Name = "agents";             Parent = (Join-Path $HOME ".agents");              Path = (Join-Path $HOME ".agents\skills") },
    @{ Name = "agents-xdg";         Parent = (Join-Path $HOME ".config\agents");       Path = (Join-Path $HOME ".config\agents\skills") }
)

if ($Help) {
    Write-Host (Get-Msg "Banner") -ForegroundColor Cyan
    Write-Host ""
    Write-Host (Get-Msg "UsageTitle")
    Write-Host ""
    Write-Host (Get-Msg "HelpBody")
    exit 0
}

$AllSkillDirs = Get-ChildItem -LiteralPath $SkillsSrc -Directory |
    Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName "SKILL.md") } |
    Sort-Object Name

if ($List) {
    Write-Host (Get-Msg "ListHeader" @($AllSkillDirs.Count)) -ForegroundColor Cyan
    $i = 1
    foreach ($dir in $AllSkillDirs) {
        Write-Host ("  {0:D2}. {1}" -f $i, $dir.Name)
        $i++
    }
    exit 0
}

if ($ShowExternal) {
    $extPath = Join-Path $RepoDir "install-external.sh"
    if (Test-Path -LiteralPath $extPath) {
        $content = Get-Content -LiteralPath $extPath -Raw
        if ($content -match "(?s)cat << 'EOF'\r?\n(.*?)\r?\nEOF") {
            Write-Host $Matches[1]
        }
        else {
            Write-Host $content
        }
    }
    else {
        Write-Host (Get-Msg "ExtMissing") -ForegroundColor Yellow
    }
    exit 0
}

function Show-Logo {
    # Pure-ASCII rendering of assets/q-yay-logo.png (safe across PowerShell 5.1 / CMD / UTF-8)
    Write-Host '              /\               ' -ForegroundColor White
    Write-Host '         _.--/' -ForegroundColor White -NoNewline
    Write-Host '^^' -ForegroundColor Cyan -NoNewline
    Write-Host '\--._          ' -ForegroundColor White
    Write-Host '      .-"   /====\   "-.       ' -ForegroundColor White -NoNewline
    Write-Host '  ___         __   __   ___   __   __' -ForegroundColor Cyan
    Write-Host '    ."   _./__\/__\._   ".     ' -ForegroundColor White -NoNewline
    Write-Host ' / _ \        \ \ / /  / _ \  \ \ / /' -ForegroundColor Cyan
    Write-Host '   |   /  .-o-  -o-.  \   |    ' -ForegroundColor White -NoNewline
    Write-Host '| | | |  ---   \ V /  | |_| |  \ V / ' -ForegroundColor Cyan
    Write-Host '   |  |  /          \  |  |    ' -ForegroundColor White -NoNewline
    Write-Host '| |_| |         | |   |  _  |   | |  ' -ForegroundColor Cyan
    Write-Host '  {   | |    ' -ForegroundColor White -NoNewline
    Write-Host '</>' -ForegroundColor Cyan -NoNewline
    Write-Host '     | |   }   ' -ForegroundColor White -NoNewline
    Write-Host ' \__\_\         |_|   |_| |_|   |_|  ' -ForegroundColor Cyan
    Write-Host '   |  |  \          /  |  |    ' -ForegroundColor White
    Write-Host '   |  /\  \________/  /\  |    ' -ForegroundColor White -NoNewline
    Write-Host '      Quality Your Agents Yield      ' -ForegroundColor Gray
    Write-Host '    ". |  ' -ForegroundColor White -NoNewline
    Write-Host 'o' -ForegroundColor Cyan -NoNewline
    Write-Host '\ |  | /' -ForegroundColor White -NoNewline
    Write-Host 'o' -ForegroundColor Cyan -NoNewline
    Write-Host '  | ."     ' -ForegroundColor White -NoNewline
    Write-Host '  -----------------------------------' -ForegroundColor DarkGray
    Write-Host '      "-.___\\/\//___.-"       ' -ForegroundColor White
    Write-Host '              \/               ' -ForegroundColor White
    Write-Host ""
}

$HasActionFlags = $RouterOnly -or $Uninstall -or $Update -or $Yes -or $WithVendor -or $AllAgents -or $Copy -or (-not [string]::IsNullOrWhiteSpace($Project)) -or ($Skills -and $Skills.Count -gt 0)
$IsInteractive = [Environment]::UserInteractive -and (-not [Console]::IsInputRedirected)
$RunWizard = $Wizard -or ((-not $HasActionFlags) -and $IsInteractive)

if ($RunWizard) {
    if (-not $LangExplicit) {
        try { Clear-Host } catch {}
        Show-Logo
        Write-Host "Select language / Pilih bahasa:"
        Write-Host "  [1] English (EN)"
        Write-Host "  [2] Bahasa Indonesia (ID)"
        $langChoice = Read-Host "Choice / Pilihan [1-2] (default 1)"
        if ($langChoice -eq "2" -or $langChoice -match "^(id|ID|bahasa|indonesia)$") {
            $Lang = "id"
        }
        else {
            $Lang = "en"
        }
    }

    try { Clear-Host } catch {}
    Show-Logo
    Write-Host (Get-Msg "Banner") -ForegroundColor Cyan
    Write-Host (Get-Msg "WizardModeHeader")
    Write-Host (Get-Msg "WizardMode1")
    Write-Host (Get-Msg "WizardMode2" @($AllSkillDirs.Count))
    Write-Host (Get-Msg "WizardMode3")
    Write-Host (Get-Msg "WizardMode4")
    Write-Host (Get-Msg "WizardMode5")
    $modeChoice = Read-Host (Get-Msg "WizardChoicePrompt")
    if ([string]::IsNullOrWhiteSpace($modeChoice)) { $modeChoice = "1" }

    switch ($modeChoice.Trim()) {
        "1" { $RouterOnly = $true }
        "2" { $RouterOnly = $false; $Skills = @() }
        "3" {
            Write-Host ""
            Write-Host (Get-Msg "ListHeader" @($AllSkillDirs.Count)) -ForegroundColor Cyan
            $idx = 1
            foreach ($dir in $AllSkillDirs) {
                Write-Host ("  {0:D2}. {1}" -f $idx, $dir.Name)
                $idx++
            }
            $rawPick = Read-Host (Get-Msg "WizardPickPrompt")
            $tokens = $rawPick -split '[,;\s]+' | Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
            $picked = @()
            foreach ($tok in $tokens) {
                if ($tok -match '^\d+$') {
                    $num = [int]$tok
                    if ($num -ge 1 -and $num -le $AllSkillDirs.Count) {
                        $picked += $AllSkillDirs[$num - 1].Name
                    }
                }
                else {
                    $picked += $tok
                }
            }
            if ($picked.Count -eq 0) {
                Write-Host (Get-Msg "WizardNoValidSkills") -ForegroundColor Red
                exit 1
            }
            $Skills = $picked | Select-Object -Unique
        }
        "4" { $Uninstall = $true }
        "5" { $Update = $true }
        default {
            Write-Host (Get-Msg "WizardInvalidChoice") -ForegroundColor Yellow
            $RouterOnly = $true
        }
    }

    if (-not $Uninstall -and -not $Update -and -not $WithVendor) {
        $vendorChoice = Read-Host (Get-Msg "WizardVendorPrompt")
        if ($vendorChoice -match '^(y|Y|yes|YES|ya|YA)$') {
            $WithVendor = $true
        }
    }
    Write-Host ""
}

function Resolve-TargetDirectories {
    if ($Project) {
        $projSkills = Join-Path ([System.IO.Path]::GetFullPath($Project)) ".agents\skills"
        return @($projSkills)
    }

    if ($AllAgents) {
        return $AgentTargets | ForEach-Object { $_.Path }
    }

    $detected = @()
    foreach ($t in $AgentTargets) {
        if ((Test-Path -LiteralPath $t.Parent) -or (Test-Path -LiteralPath $t.Path)) {
            $detected += $t.Path
        }
    }

    if ($detected.Count -eq 0) {
        $detected = @((Join-Path $HOME ".agents\skills"))
    }
    return $detected
}

function Remove-ExistingDestination {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) {
        return
    }
    $item = Get-Item -LiteralPath $Path -Force
    if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
        # Safe for junctions/symlinks: remove the link only without touching target contents
        [System.IO.Directory]::Delete($Path)
    }
    else {
        Remove-Item -LiteralPath $Path -Recurse -Force
    }
}

function Write-RouterRootPointer {
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($RouterPointerFile, "$RepoDir`n", $utf8NoBom)
}

function Remove-RouterRootPointer {
    if (Test-Path -LiteralPath $RouterPointerFile) {
        Remove-Item -LiteralPath $RouterPointerFile -Force
    }
}

function Install-Skill {
    param(
        [string]$SkillName,
        [string[]]$Targets
    )
    $skillPath = Join-Path $SkillsSrc $SkillName
    $skillFile = Join-Path $skillPath "SKILL.md"
    if (-not (Test-Path -LiteralPath $skillFile)) {
        Write-Host (Get-Msg "SkillMissing" @($SkillName)) -ForegroundColor Yellow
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

    $verb = if ($Copy -or $usedFallbackCopy) { Get-Msg "VerbCopied" } else { Get-Msg "VerbLinked" }
    Write-Host (Get-Msg "InstallOk" @($verb, $SkillName, $Targets.Count)) -ForegroundColor Green
}

$ResolvedTargets = Resolve-TargetDirectories

if ($Uninstall) {
    $removedCount = 0
    foreach ($target in $ResolvedTargets) {
        if (-not (Test-Path -LiteralPath $target)) { continue }
        foreach ($dir in $AllSkillDirs) {
            $dest = Join-Path $target $dir.Name
            if (Test-Path -LiteralPath $dest) {
                Remove-ExistingDestination -Path $dest
                $removedCount++
            }
        }
    }
    Remove-RouterRootPointer
    Write-Host (Get-Msg "UninstallOk" @($removedCount, $ResolvedTargets.Count)) -ForegroundColor Cyan
    exit 0
}

if ($Update) {
    if (-not (Test-Path -LiteralPath (Join-Path $RepoDir ".git"))) {
        Write-Host (Get-Msg "UpdateNotGit") -ForegroundColor Red
        exit 1
    }
    Write-Host (Get-Msg "UpdatePull") -ForegroundColor Cyan
    git -C $RepoDir pull --ff-only
    if ($LASTEXITCODE -ne 0) {
        throw (Get-Msg "UpdatePullFailed" @($LASTEXITCODE))
    }
    # Refresh skill list so newly pulled skill folders are included immediately
    $AllSkillDirs = Get-ChildItem -LiteralPath $SkillsSrc -Directory |
        Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName "SKILL.md") } |
        Sort-Object Name

    if (-not $RouterOnly -and -not ($Skills -and $Skills.Count -gt 0) -and $ResolvedTargets.Count -gt 0) {
        $probeTarget = $ResolvedTargets[0]
        if ((Test-Path -LiteralPath (Join-Path $probeTarget "q-yay-router"))) {
            $siblingCount = 0
            foreach ($dir in $AllSkillDirs) {
                if ($dir.Name -eq "q-yay-router") { continue }
                if (Test-Path -LiteralPath (Join-Path $probeTarget $dir.Name)) {
                    $siblingCount++
                }
            }
            if ($siblingCount -eq 0) {
                $RouterOnly = $true
                Write-Host (Get-Msg "UpdateKeepRouter") -ForegroundColor Cyan
            }
        }
    }

    if (-not $WithVendor) {
        $vendorDir = Join-Path $RepoDir "vendor-skills"
        if (Test-Path -LiteralPath $vendorDir) {
            $hasInitVendor = Get-ChildItem -LiteralPath $vendorDir -Directory -ErrorAction SilentlyContinue |
                Where-Object { (Get-ChildItem -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue | Measure-Object).Count -gt 0 } |
                Select-Object -First 1
            if ($hasInitVendor) {
                $WithVendor = $true
                Write-Host (Get-Msg "UpdateKeepVendor") -ForegroundColor Cyan
            }
        }
    }
}

Write-Host (Get-Msg "ActiveTargets" @($ResolvedTargets.Count)) -ForegroundColor Cyan
foreach ($t in $ResolvedTargets) {
    Write-Host "  - $t"
}

if ($WithVendor) {
    $gitmodulesPath = Join-Path $RepoDir ".gitmodules"
    if (Test-Path -LiteralPath $gitmodulesPath) {
        Write-Host (Get-Msg "InitVendor") -ForegroundColor Cyan
        git -C $RepoDir submodule sync --recursive | Out-Null
        git -C $RepoDir -c core.longpaths=true submodule update --init --depth 1
        if ($LASTEXITCODE -ne 0) {
            Write-Host (Get-Msg "VendorFallback") -ForegroundColor Yellow
            git -C $RepoDir -c core.longpaths=true submodule update --init --remote --depth 1 --force
            if ($LASTEXITCODE -ne 0) {
                Write-Host (Get-Msg "VendorWarnContinue") -ForegroundColor Yellow
            }
        }
    }
    else {
        Write-Host (Get-Msg "NoGitmodules") -ForegroundColor Yellow
    }
}

Write-RouterRootPointer

if ($RouterOnly) {
    foreach ($target in $ResolvedTargets) {
        if (-not (Test-Path -LiteralPath $target)) { continue }
        foreach ($dir in $AllSkillDirs) {
            if ($dir.Name -eq "q-yay-router") { continue }
            $dest = Join-Path $target $dir.Name
            if (Test-Path -LiteralPath $dest) {
                Remove-ExistingDestination -Path $dest
            }
        }
    }
    Install-Skill -SkillName "q-yay-router" -Targets $ResolvedTargets
    Write-Host (Get-Msg "ZeroBloatActive" @($RepoDir)) -ForegroundColor Cyan
}
elseif ($Skills -and $Skills.Count -gt 0) {
    foreach ($skillName in $Skills) {
        Install-Skill -SkillName $skillName -Targets $ResolvedTargets
    }
}
else {
    foreach ($dir in $AllSkillDirs) {
        Install-Skill -SkillName $dir.Name -Targets $ResolvedTargets
    }
}

Write-Host ""
Write-Host (Get-Msg "DoneHeader") -ForegroundColor Cyan
Write-Host (Get-Msg "DoneHint")
