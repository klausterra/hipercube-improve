# RTK — Rust Token Killer (Cursor)

**Repositório:** [rtk-ai/rtk](https://github.com/rtk-ai/rtk)  
**Autor do setup:** Klaus Terra · Hipercube

RTK filtra e compacta a saída de comandos de terminal **antes** de entrar no contexto do LLM (economia típica de 60–90% em `git`, `pytest`, `npm test`, etc.).

## Instalação (Windows)

```powershell
.\scripts\install-rtk-windows.ps1
```

Ou manualmente:

1. Baixar `rtk-x86_64-pc-windows-msvc.zip` de [Releases](https://github.com/rtk-ai/rtk/releases)
2. Extrair `rtk.exe` para `%USERPROFILE%\.local\bin\`
3. Adicionar essa pasta ao PATH do usuário
4. Integrar ao Cursor:

```powershell
rtk init -g --agent cursor
```

5. **Reiniciar o Cursor**

## Como funciona no Cursor

O hook `preToolUse` em `~/.cursor/hooks.json` reescreve comandos Shell:

```
git status  →  rtk git status  →  saída compacta (~80% menos tokens)
```

O agente **não precisa** prefixar `rtk` manualmente em comandos comuns — o hook faz isso.

## Comandos úteis

```powershell
rtk --version
rtk gain              # estatísticas de economia
rtk gain --history
rtk discover          # oportunidades perdidas
```

## Preferência explícita (quando o hook não cobre)

Ferramentas built-in do Cursor (`Read`, `Grep`, `Glob`) **não** passam pelo hook. Para leitura de arquivos grandes via shell, use:

```bash
rtk read arquivo.ts
rtk grep "pattern" .
rtk find "*.py" .
```

## Configuração

| Arquivo | Escopo |
|---------|--------|
| `%APPDATA%\rtk\filters.toml` | Filtros globais |
| `.rtk/filters.toml` no repo | Filtros por projeto |

Exemplo — não reescrever playwright:

```toml
[hooks]
exclude_commands = ["curl", "playwright"]
```

## Telemetria

Desabilitada por padrão. Para desativar de vez:

```powershell
$env:RTK_TELEMETRY_DISABLED = "1"
```

## Desinstalar

```powershell
rtk init -g --uninstall
Remove-Item "$env:USERPROFILE\.local\bin\rtk.exe"
```

Remover manualmente o bloco `preToolUse` com `rtk hook cursor` em `hooks.json` se necessário.

## Referências

- Site: https://www.rtk-ai.app
- Guia agentes: https://www.rtk-ai.app/guide/getting-started/supported-agents
- Documentação Hipercube: [GUIA-COMPLETO.md](GUIA-COMPLETO.md)
