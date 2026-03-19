param(
  [Parameter(ValueFromRemainingArguments = $true)]
  [string[]]$Args
)

$ErrorActionPreference = 'Stop'

Push-Location $PSScriptRoot
try {
  $cabal = Get-Command cabal -ErrorAction SilentlyContinue
  if (-not $cabal) {
    Write-Host 'cabal not found. Install cabal-install first.'
    exit 1
  }
  & cabal --verbose=0 run haskellings -- @Args
  exit $LASTEXITCODE
}
finally {
  Pop-Location
}
