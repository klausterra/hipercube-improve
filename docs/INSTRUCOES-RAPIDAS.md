# Instruções rápidas — Cursor + Hipercube

**Klaus Terra · Hipercube**

---

## Antes de cada sessão

1. Abra a **pasta do projeto** (não só o monorepo pai, se quiser contexto local).
2. Novo chat no Cursor.
3. O agente já carrega regras globais de `C:\Users\klaus\.cursor\`.

---

## Pedir código (fluxo padrão)

```
Você → descreve a tarefa
Agente → architect (plano) → developer (código) → tester (testes) → reviewer (revisão)
```

**Pedido vago** (ex.: “melhore o login”): peça para rodar **INTAKE** primeiro.

**Feature grande** (5+ arquivos): no workspace Athos, use `/session feature` → `/go` → `/close`.

---

## Comandos úteis no chat

| Você diz | Efeito |
|----------|--------|
| “Leia o Memory Bank” | Carrega `.cursor/memory/activeContext.md` |
| “Use o architect” | Plano técnico antes de codar |
| “Rode os testes” | Delega ao agente `tester` |
| “Revise antes de concluir” | Delega ao `reviewer` |
| “Consulte a doc da lib X” | MCP **context7** |
| “Teste no browser” | MCP **playwright** |

---

## Quality gates por projeto

### Hipercube (`hipercube`)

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

## Novo repositório

```powershell
& "$env:USERPROFILE\.cursor\scripts\init-dev-project.ps1" -ProjectPath C:\path\to\repo
```

Cria `.cursor/memory/` + `mcp.json` mínimo.

---

## Reiniciar Cursor quando

- Alterou `~/.cursor/mcp.json`
- Instalou/atualizou ECC
- Adicionou rules em `~/.cursor/rules/`
- MCP novo (ex.: windows-mcp) não aparece

---

## O que ignorar por padrão

Skills/agentes de marketing, SEO, investidores, chief-of-staff — salvo pedido explícito (`programming-focus` global).

---

## RTK (economia de tokens)

Comandos de terminal passam pelo hook `rtk hook cursor` — saída compacta automática.

```powershell
rtk gain    # ver economia acumulada
```

Instalar em máquina nova: `.\scripts\install-rtk-windows.ps1`  
Detalhes: [RTK.md](RTK.md)

---

## Ajuda

Guia detalhado: [GUIA-COMPLETO.md](GUIA-COMPLETO.md)
