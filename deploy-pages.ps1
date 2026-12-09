$ErrorActionPreference = "Stop"
$pagesDir = Join-Path $PSScriptRoot "Pages-Deploy"
Push-Location $pagesDir
try {
    npx wrangler pages deploy . --project-name "omidiran35-bwv"
    if ($LASTEXITCODE -ne 0) { throw "Pages deployment failed." }
}
finally {
    Pop-Location
}
