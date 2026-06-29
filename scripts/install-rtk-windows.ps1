# Instala RTK (Rust Token Killer) no Windows e integra ao Cursor
# Klaus Terra / Hipercube — https://github.com/rtk-ai/rtk

$ErrorActionPreference = 'Stop'

$binDir = Join-Path $env:USERPROFILE '.local\bin'
$rtkExe = Join-Path $binDir 'rtk.exe'
$zip = Join-Path $env:TEMP 'rtk-x86_64-pc-windows-msvc.zip'
$url = 'https://github.com/rtk-ai/rtk/releases/latest/download/rtk-x86_64-pc-windows-msvc.zip'

Write-Host "RTK — instalacao para Cursor (Hipercube)" -ForegroundColor Cyan

New-Item -ItemType Directory -Force -Path $binDir | Out-Null

if (-not (Test-Path $rtkExe)) {
    Write-Host "Baixando RTK..."
    Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing
    Expand-Archive -Path $zip -DestinationPath $binDir -Force
    Remove-Item $zip -ErrorAction SilentlyContinue
}

$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if ($userPath -notlike "*$binDir*") {
    [Environment]::SetEnvironmentVariable('Path', "$binDir;$userPath", 'User')
    $env:Path = "$binDir;$env:Path"
    Write-Host "PATH atualizado: $binDir"
}

& $rtkExe --version
& $rtkExe init -g --agent cursor

# Caminho absoluto no hook (Cursor pode nao ver PATH novo ate reiniciar)
$hooksPath = Join-Path $env:USERPROFILE '.cursor\hooks.json'
if (Test-Path $hooksPath) {
    $hooks = Get-Content $hooksPath -Raw | ConvertFrom-Json
    if ($hooks.hooks.preToolUse) {
        foreach ($h in $hooks.hooks.preToolUse) {
            if ($h.command -match 'rtk') {
                $h.command = "$rtkExe hook cursor"
            }
        }
        $hooks | ConvertTo-Json -Depth 10 | Set-Content $hooksPath -Encoding UTF8
    }
}

Write-Host ""
Write-Host "Concluido. Reinicie o Cursor e teste: git status" -ForegroundColor Green
Write-Host "Docs: hipercube-improve/docs/RTK.md"
