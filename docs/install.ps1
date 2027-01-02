# TIRIPS Hanareum — Official Windows 1-Line Installer (PowerShell 5.1 & 7+)
# Usage: irm https://tirips-han.github.io/hanareum-ai/install.ps1 | iex
# Optional env vars:
#   $env:HANAREUM_VERSION     = "v0.9.10"         # Pin specific tag (default: latest)
#   $env:HANAREUM_INSTALL_DIR = "C:\path\to\dir"  # Custom install dir (default: %LOCALAPPDATA%\TIRIPS-Hanareum)
#   $env:HANAREUM_NO_PATH     = "1"               # Skip adding to User PATH
#   $env:HANAREUM_NO_LAUNCH   = "1"               # Install only without launching

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Write-Info($msg) { Write-Host "[Hanareum] $msg" -ForegroundColor Cyan }
function Write-Ok($msg)   { Write-Host "[Hanareum] $msg" -ForegroundColor Green }
function Write-Warn($msg) { Write-Host "[Hanareum] $msg" -ForegroundColor Yellow }

$Repo = "tirips-han/hanareum-ai"
$InstallDir = if ($env:HANAREUM_INSTALL_DIR) { $env:HANAREUM_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA "TIRIPS-Hanareum" }

function Resolve-LatestTag {
    if ($env:HANAREUM_VERSION) {
        $v = $env:HANAREUM_VERSION.Trim()
        if ($v -notmatch '^v') { $v = "v$v" }
        return $v
    }
    # Method 1: Follow /releases/latest redirect (zero GitHub API rate-limit issues on shared office/school NAT IPs!)
    try {
        $req = [System.Net.HttpWebRequest]::Create("https://github.com/$Repo/releases/latest")
        $req.AllowAutoRedirect = $false
        $req.UserAgent = "TIRIPS-Hanareum-Installer"
        $resp = $req.GetResponse()
        $loc = $resp.Headers["Location"]
        $resp.Close()
        if ($loc -and ($loc -match '/tag/(v[0-9A-Za-z.\-]+)$')) {
            return $Matches[1]
        }
    } catch {
        # Fallback to GitHub REST API
    }
    $api = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/releases/latest" -Headers @{ "User-Agent" = "TIRIPS-Hanareum-Installer" }
    if (-not $api.tag_name) {
        throw "Failed to resolve latest release tag from $Repo"
    }
    return [string]$api.tag_name
}

Write-Host ""
Write-Host "  ==========================================================" -ForegroundColor DarkCyan
Write-Host "   TIRIPS Hanareum — Official One-Line Installer (Windows)" -ForegroundColor White
Write-Host "   Ultra-Light All-in-One Local AI Agent · Zero Admin Setup" -ForegroundColor Gray
Write-Host "  ==========================================================" -ForegroundColor DarkCyan
Write-Host ""

if (-not [Environment]::Is64BitOperatingSystem) {
    throw "TIRIPS Hanareum Windows binary requires 64-bit Windows 10/11 (x64)."
}

$Tag = Resolve-LatestTag
$AssetName = "TIRIPS-Hanareum-$Tag-Windows-x64.zip"
$BaseDownloadUrl = "https://github.com/$Repo/releases/download/$Tag"
$ZipUrl = "$BaseDownloadUrl/$AssetName"
$SumsUrl = "$BaseDownloadUrl/SHA256SUMS.txt"

Write-Info "Latest version : $Tag"
Write-Info "Install folder : $InstallDir"

$TempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("hanareum-install-" + [Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $TempRoot | Out-Null

try {
    $ZipPath = Join-Path $TempRoot $AssetName
    $SumsPath = Join-Path $TempRoot "SHA256SUMS.txt"
    $ExtractDir = Join-Path $TempRoot "extract"

    Write-Info "Downloading $AssetName ..."
    $ProgressPreference = 'SilentlyContinue'
    Invoke-WebRequest -Uri $ZipUrl -OutFile $ZipPath -UseBasicParsing
    Invoke-WebRequest -Uri $SumsUrl -OutFile $SumsPath -UseBasicParsing

    # Fail-closed SHA-256 verification against official release manifest
    Write-Info "Verifying SHA-256 integrity..."
    $ExpectedHash = $null
    foreach ($line in (Get-Content -Path $SumsPath)) {
        if ($line -match '^([0-9a-fA-F]{64})\s+\*?(.+)$') {
            $fname = $Matches[2].Trim()
            if ($fname -eq $AssetName) {
                $ExpectedHash = $Matches[1].ToLowerInvariant()
                break
            }
        }
    }
    if (-not $ExpectedHash) {
        throw "SHA-256 entry for $AssetName not found in SHA256SUMS.txt! Aborting installation."
    }
    $ActualHash = (Get-FileHash -Algorithm SHA256 -Path $ZipPath).Hash.ToLowerInvariant()
    if ($ActualHash -ne $ExpectedHash) {
        throw "SHA-256 checksum mismatch! Expected $ExpectedHash, got $ActualHash. Aborting installation."
    }
    Write-Ok "SHA-256 verified: $ActualHash"

    Write-Info "Extracting package..."
    Expand-Archive -Path $ZipPath -DestinationPath $ExtractDir -Force

    # Locate unpacked root folder containing hanareum.exe
    $ExeFound = Get-ChildItem -Path $ExtractDir -Filter "hanareum.exe" -Recurse | Select-Object -First 1
    if (-not $ExeFound) {
        throw "hanareum.exe not found inside archive."
    }
    $PkgRoot = $ExeFound.Directory.FullName

    # Create install dir & upgrade safely without wiping existing user workspace files
    New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
    $TargetExe = Join-Path $InstallDir "hanareum.exe"

    # Wait briefly for transient antivirus scan locks, or warn cleanly if hanareum.exe is running here
    if (Test-Path $TargetExe) {
        $locked = $true
        for ($try = 1; $try -le 4; $try++) {
            try {
                $fs = [System.IO.File]::Open($TargetExe, 'Open', 'Write', 'None')
                $fs.Close()
                $locked = $false
                break
            } catch {
                if ($try -lt 4) { Start-Sleep -Milliseconds 1500 }
            }
        }
        if ($locked) {
            Write-Warn "An existing hanareum.exe process is running in $InstallDir."
            Write-Warn "Please stop it from the Hanareum UI (Shut down server) and re-run this command to upgrade cleanly."
            throw "Target binary is currently in use: $TargetExe"
        }
    }

    # Copy top-level binary, launchers, license with brief retry for AV scans & clear Mark-of-the-Web
    Get-ChildItem -Path $PkgRoot -File | ForEach-Object {
        $dst = Join-Path $InstallDir $_.Name
        $copied = $false
        for ($try = 1; $try -le 4; $try++) {
            try {
                Copy-Item -Path $_.FullName -Destination $dst -Force
                Unblock-File -Path $dst -ErrorAction SilentlyContinue
                $copied = $true
                break
            } catch {
                if ($try -lt 4) { Start-Sleep -Milliseconds 1500 } else { throw }
            }
        }
    }

    # Seed workspace/ ONLY if missing (never overwrite existing user projects/docs!)
    $SrcWorkspace = Join-Path $PkgRoot "workspace"
    $DstWorkspace = Join-Path $InstallDir "workspace"
    if (Test-Path $SrcWorkspace) {
        if (-not (Test-Path $DstWorkspace)) {
            Copy-Item -Path $SrcWorkspace -Destination $DstWorkspace -Recurse -Force
        } else {
            Write-Info "Existing workspace preserved at $DstWorkspace"
        }
    }

    # Add InstallDir to User PATH (zero admin required)
    if ($env:HANAREUM_NO_PATH -ne "1") {
        $UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
        if (-not $UserPath) { $UserPath = "" }
        $Parts = $UserPath -split ';' | Where-Object { $_ -and $_.Trim() -ne "" }
        $AlreadyInPath = $Parts | Where-Object { $_.TrimEnd('\').Equals($InstallDir.TrimEnd('\'), [System.StringComparison]::OrdinalIgnoreCase) }
        if (-not $AlreadyInPath) {
            $NewPath = if ($UserPath.Trim()) { "$UserPath;$InstallDir" } else { $InstallDir }
            [Environment]::SetEnvironmentVariable("Path", $NewPath, "User")
            Write-Ok "Added $InstallDir to your User PATH."
        }
        if ($env:Path -notlike "*$InstallDir*") {
            $env:Path = "$InstallDir;$env:Path"
        }
    }

    Write-Host ""
    Write-Ok "TIRIPS Hanareum $Tag installed successfully!"
    Write-Host "  Location : $InstallDir" -ForegroundColor Gray
    Write-Host "  Command  : hanareum" -ForegroundColor White
    Write-Host "  Web UI   : http://127.0.0.1:1900" -ForegroundColor White
    Write-Host ""

    if ($env:HANAREUM_NO_LAUNCH -ne "1") {
        Write-Info "Launching TIRIPS Hanareum (http://127.0.0.1:1900)..."
        try {
            Start-Process -FilePath $TargetExe -WorkingDirectory $InstallDir
        } catch {
            Write-Warn "Windows security/SmartScreen paused auto-launch for the freshly downloaded binary."
            Write-Warn "Open a new terminal and run 'hanareum', or double-click: $TargetExe"
        }
    } else {
        Write-Info "Silent install mode (HANAREUM_NO_LAUNCH=1). Run 'hanareum' whenever you are ready."
    }
} finally {
    if (Test-Path $TempRoot) {
        Remove-Item -Path $TempRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}
