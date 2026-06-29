# Guia completo — Harness de IA (Cursor)

**Autor:** Klaus Terra  
**Organização:** Hipercube  
**Atualizado:** junho de 2026

Documento mestre do setup de engenharia assistida por IA usado por Klaus Terra nos projetos Hipercube, Atimus Agro e repositórios relacionados.

---

## 1. Visão geral

O harness combina:

| Componente | Função |
|------------|--------|
| **Regras globais** (`~/.cursor/rules/`) | Comportamento do agente em todos os projetos |
| **Agentes custom** | architect, developer, tester, reviewer, explorer, security-auditor, intake |
| **ECC** (Everything Claude Code) | Reviewers por stack (`ecc-*`), skills, hooks |
| **MCPs** | context7, playwright, cloudflare-docs, etc. |
| **RTK** | Compactação de saída de terminal (−60–90% tokens) |
| **Memory Bank** (por repo) | Contexto persistente em `.cursor/memory/` |
| **Session Orchestrator** (opcional) | Sessões longas `/session` → `/go` → `/close` |

---

## 2. Arquitetura em camadas

```
┌─────────────────────────────────────────────────────────┐
│  GLOBAL  %USERPROFILE%\.cursor\                         │
│  rules · agents · skills · mcp.json · hooks.json · RTK  │
└──────────────────────────┬──────────────────────────────┘
                           │ mescla
┌──────────────────────────▼──────────────────────────────┐
│  PROJETO  repo\.cursor\                                 │
│  memory/ · mcp.json local · rules extras                │
└──────────────────────────┬──────────────────────────────┘
                           │
┌──────────────────────────▼──────────────────────────────┐
│  AGENTS.md na raiz do repo (se existir)                 │
└─────────────────────────────────────────────────────────┘
```

**Regra prática:** o global define *como* o agente trabalha; o projeto define *o quê* está em foco.

---

## 3. Fluxo de programação

```
INTAKE (pedido vago) → architect → developer → tester → reviewer → DONE
```

- **INTAKE:** skill `project-intake-orchestrator`
- **Feature grande (5+ arquivos):** Session Orchestrator manual
- **Idioma:** português nas respostas; código em inglês
- **Conclusão:** não declarar pronto sem testes + revisão

Detalhes rápidos: [INSTRUCOES-RAPIDAS.md](INSTRUCOES-RAPIDAS.md)

---

## 4. Instalação global (uma vez por máquina)

### 4.1 Cursor + PATH

1. Instalar [Cursor](https://cursor.com)
2. Garantir `%USERPROFILE%\.local\bin` no PATH (RTK e outras CLIs)

### 4.2 ECC

```powershell
cd C:\Claude\tools\everything-claude-code
node scripts\install-apply.js --target cursor python typescript
```

Destino: `C:\Users\<user>\.cursor\`

### 4.3 Orquestrador Atimus (global)

Copiar para `~/.cursor/`:

- `rules/programming-focus.mdc`, `rules/orchestrator-core.mdc`
- `agents/` — architect, developer, tester, reviewer, explorer, security-auditor, intake
- `skills/` — orchestrate-workflow, delegate-subagents, update-memory-bank, project-intake-orchestrator

*(Já aplicado na máquina Klaus Terra em jun/2026.)*

### 4.4 RTK

```powershell
# Deste repositório:
.\scripts\install-rtk-windows.ps1
```

Ou:

```powershell
# Binário em ~/.local/bin + hook Cursor
rtk init -g --agent cursor
```

Reiniciar Cursor. Testar: `git status` no terminal do agente.

Guia dedicado: [RTK.md](RTK.md) · Upstream: [github.com/rtk-ai/rtk](https://github.com/rtk-ai/rtk)

---

## 5. Bootstrap por projeto

```powershell
.\scripts\init-dev-project.ps1 -ProjectPath C:\caminho\do\repo
```

Cria:

```
repo/.cursor/
├── mcp.json          # context7 + repomix (mínimo)
└── memory/
    ├── activeContext.md
    ├── progress.md
    └── techContext.md
```

**Exemplo aplicado:** [klausterra/hipercube](https://github.com/klausterra/hipercube) (commit com `.cursor/`).

---

## 6. MCPs (global)

| MCP | Uso |
|-----|-----|
| context7 | Documentação de bibliotecas |
| playwright | E2E browser |
| chrome-devtools | Debug web |
| cloudflare-docs | Deploy Workers/Pages |
| repomix | Contexto de repositório |
| windows-mcp | QA desktop (excepcional) |

Config: `~/.cursor/mcp.json` — reiniciar Cursor após alterações.

---

## 7. Agentes

### Custom (orquestração)

| Agente | Papel |
|--------|-------|
| architect | Plano e mapa |
| developer | Implementação |
| tester | Testes e evidência |
| reviewer | Revisão final |
| explorer | Busca no código |
| security-auditor | Auditoria readonly |
| intake | Pedidos vagos |

### ECC (revisão por stack)

Usar sob demanda: `ecc-fastapi-reviewer`, `ecc-react-reviewer`, `ecc-build-error-resolver`, `ecc-code-reviewer`, `ecc-security-reviewer`, `ecc-tdd-guide`, `ecc-e2e-runner`.

**Evitar por padrão:** marketing, chief-of-staff, gan-*, SEO.

---

## 8. Quality gates por produto

### Hipercube (Next.js)

```bash
npm run lint && npm run build
```

### Athos backend

```bash
pytest -q && ruff check .
```

### Athos frontend

```bash
npm test && npm run build:spa
```

---

## 9. Repositórios

| Repo | Stack | URL prod |
|------|-------|----------|
| hipercube | Next.js 14, Firebase, Cloudflare Pages | Site + Academy |
| athos-backend-new | FastAPI, PostgreSQL | api.atimus.agr.br |
| athos-frontend-new | React, Vite | newathos.atimus.agr.br |
| hipercube-improve | Documentação + scripts | — |

---

## 10. Manutenção

| Tarefa | Comando / ação |
|--------|----------------|
| Atualizar ECC | Reexecutar `install-apply.js` |
| Ver economia RTK | `rtk gain` |
| Novo projeto | `init-dev-project.ps1` |
| Mudou mcp.json | Reiniciar Cursor |
| Atualizar rules SO | Copiar de `session-orchestrator/.cursor/rules/` |

---

## 11. Pendências conhecidas

- Plane MCP (self-hosted) — aguarda URL + token
- Session Orchestrator — só no monorepo `C:\Cursor` (opcional por repo)
- Claude Desktop — n8n + repomix configurados separadamente

---

## 12. Referências externas

- [RTK](https://github.com/rtk-ai/rtk) — Rust Token Killer
- [Everything Claude Code](https://github.com/affaan-m/everything-claude-code)
- [Session Orchestrator](https://github.com/nicepkg/session-orchestrator) (se instalado)
- [Cursor Docs](https://cursor.com/docs)

---

*Documento mantido por Klaus Terra · Hipercube · [hipercube-improve](https://github.com/klausterra/hipercube-improve)*
