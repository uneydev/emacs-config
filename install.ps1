# Installs this Emacs config on Windows. Existing files are moved to a backup folder.
$ErrorActionPreference = 'Stop'

# Install Emacs and Git with winget if they are missing.
function Install-WithWinget($id) {
    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
        throw "winget not found. Please install $id manually and run this script again."
    }
    Write-Host "Installing the latest $id ..."
    winget install --exact --id $id --source winget
    if ($LASTEXITCODE -ne 0) { throw "Installing $id failed (winget exit code $LASTEXITCODE)." }
}

$hasEmacs = (Get-Command emacs -ErrorAction SilentlyContinue) -or
            (Test-Path "$env:ProgramFiles\Emacs\*\bin\runemacs.exe")
if ($hasEmacs) { Write-Host "Emacs is already installed" } else { Install-WithWinget 'GNU.Emacs' }

if (Get-Command git -ErrorAction SilentlyContinue) { Write-Host "Git is already installed" } else { Install-WithWinget 'Git.Git' }


$target = if ($env:HOME) { $env:HOME } else { $env:APPDATA }
$backup = Join-Path $target ("emacs-backup-" + (Get-Date -Format 'yyyyMMdd-HHmmss'))
$items  = '.emacs', '.emacs.rc', '.emacs.local', '.emacs.snippets', '.emacs.custom.el'

foreach ($name in $items) {
    $destination = Join-Path $target $name
    if (Test-Path -LiteralPath $destination) {
        New-Item -ItemType Directory -Force -Path $backup | Out-Null
        Move-Item -LiteralPath $destination -Destination $backup
        Write-Host "Backed up $name to $backup"
    }
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot $name) -Destination $destination -Recurse
    Write-Host "Installed $name"
}

Write-Host "Done. Start Emacs; the first start downloads the packages."
