# Build and install THIS local checkout (your fork) into ~/.cargo/bin.
#
# Unlike scripts/install.ps1 (which downloads the upstream RivoLink/leaf
# release binary), this compiles the working tree you're sitting in and
# replaces the `leaf` on your PATH. Run it from anywhere:
#
#   pwsh F:\GitRepos\leaf\scripts\install-local.ps1
#
# Pass extra cargo args through if needed, e.g. --locked:
#
#   .\scripts\install-local.ps1 --locked

param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$CargoArgs
)

$ErrorActionPreference = "Stop"

# Repo root is the parent of this script's directory (scripts/..).
$repoRoot = Split-Path -Parent $PSScriptRoot

Write-Host "Building and installing leaf from $repoRoot ..."
cargo install --path $repoRoot --force @CargoArgs

$leaf = Get-Command leaf -ErrorAction SilentlyContinue
if ($leaf) {
    Write-Host "Installed: $($leaf.Source)"
    & $leaf.Source --version
} else {
    Write-Warning "leaf not found on PATH. Ensure ~/.cargo/bin is in your PATH."
}
