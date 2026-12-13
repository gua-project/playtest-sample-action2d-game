param()
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$archive = Join-Path $root '.deps/gua-godot-addon-v1.5.4.zip'
$sha = 'bb5091fe455e6c8c877dba5876451699881b0d310ae518acbd468c6dcea5ed56'
New-Item -ItemType Directory -Force (Split-Path $archive) | Out-Null
if (-not (Test-Path $archive)) {
    Invoke-WebRequest 'https://github.com/gua-project/gua/releases/download/gua-v1.5.4/gua-godot-addon-v1.5.4.zip' -OutFile $archive
}
if ((Get-FileHash $archive -Algorithm SHA256).Hash.ToLowerInvariant() -ne $sha) { throw 'Gua 1.5.4 checksum mismatch' }
$expanded = Join-Path $root '.deps/verified-gua-1.5.4'
Expand-Archive -LiteralPath $archive -DestinationPath $expanded -Force
New-Item -ItemType Directory -Force (Join-Path $root 'addons') | Out-Null
Copy-Item (Join-Path $expanded 'addons/gua') (Join-Path $root 'addons') -Recurse -Force
Set-Content (Join-Path $root 'addons/gua/.gua-version') '1.5.4'
Write-Host 'Official Gua 1.5.4 installed inside this checkout.'
