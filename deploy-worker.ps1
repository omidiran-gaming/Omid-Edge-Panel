$ErrorActionPreference = "Stop"
$configPath = Join-Path $PSScriptRoot "wrangler.toml"
$configText = Get-Content $configPath -Raw
if ($configText -notmatch '(?m)^\s*\[\[kv_namespaces\]\]\s*$' -or
    $configText -notmatch '(?m)^\s*binding\s*=\s*"KV"\s*$' -or
    $configText -notmatch '(?m)^\s*id\s*=\s*"[a-fA-F0-9]{32}"\s*$') {
    throw "Set the existing 32-character KV namespace ID in wrangler.toml under [[kv_namespaces]] before deploying. No deployment was started."
}
Push-Location $PSScriptRoot
try {
    npx wrangler deploy --config $configPath
    if ($LASTEXITCODE -ne 0) { throw "Worker deployment failed." }
}
finally {
    Pop-Location
}
