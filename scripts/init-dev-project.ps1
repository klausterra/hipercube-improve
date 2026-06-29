# Bootstrap .cursor/ em um novo repositório de código
# Uso: .\init-dev-project.ps1 -ProjectPath C:\path\to\repo

param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectPath
)

$ErrorActionPreference = 'Stop'
$templateRoot = Join-Path $env:USERPROFILE '.cursor\templates\dev-project'
$cursorDir = Join-Path $ProjectPath '.cursor'

New-Item -ItemType Directory -Force -Path (Join-Path $cursorDir 'memory') | Out-Null

$memoryFiles = @{
    'activeContext.md' = @"
# Active Context

## Foco Atual

[Descreva a tarefa atual]

## Repositório

| Papel | Caminho |
|-------|---------|
| Código | ``$(Split-Path $ProjectPath -Leaf)`` |
"@
    'progress.md'      = @"
# Progress

## Concluído

- [ ] Inicializar projeto

## Pendente

- [ ]
"@
    'techContext.md'   = @"
# Tech Context

## Stack

[Preencher: linguagem, framework, testes]

## Comandos

\`\`\`bash
# testes
\`\`\`
"@
}

foreach ($entry in $memoryFiles.GetEnumerator()) {
    $path = Join-Path $cursorDir "memory\$($entry.Key)"
    if (-not (Test-Path $path)) {
        Set-Content -Path $path -Value $entry.Value -Encoding UTF8
        Write-Host "Criado: $path"
    }
}

# MCP mínimo de programação (opcional — global mcp.json já cobre a maioria)
$mcpPath = Join-Path $cursorDir 'mcp.json'
if (-not (Test-Path $mcpPath)) {
    @'
{
  "mcpServers": {
    "context7": {
      "command": "bunx",
      "args": ["-y", "@upstash/context7-mcp@latest"]
    },
    "repomix": {
      "command": "cmd",
      "args": ["/c", "npx", "-y", "repomix", "--mcp"]
    }
  }
}
'@ | Set-Content -Path $mcpPath -Encoding UTF8
    Write-Host "Criado: $mcpPath"
}

Write-Host "`nProjeto preparado. Regras globais em $env:USERPROFILE\.cursor\rules\ ja se aplicam."
Write-Host "Opcional: copie AGENTS.md do workspace Atimus ou crie um local."
