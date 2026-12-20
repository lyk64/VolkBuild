<#
  Copies VolkBuild's shared config files into the repo that has VolkBuild as a submodule:

    pwsh external\VolkBuild\Sync-Config.ps1
#>
[CmdletBinding()]
param(
    # The repo to update; by default, the one VolkBuild is a submodule of.
    [string]$Repo = (git -C $PSScriptRoot rev-parse --show-superproject-working-tree)
)

$ErrorActionPreference = 'Stop'
if (-not $Repo) { throw "VolkBuild isn't a submodule of another repo here; pass -Repo with the repo to update." }

$files = '.gitignore', '.gitattributes', '.editorconfig', '.clang-format'
foreach ($file in $files) {
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot $file) -Destination $Repo
}
git -C $Repo status --short -- $files
