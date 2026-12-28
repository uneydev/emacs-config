# Installs this Emacs config on Windows. Existing files are moved to a backup folder.
$ErrorActionPreference = 'Stop'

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
