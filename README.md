# Hipercube Improve — Harness de IA no Cursor

**Autor:** Klaus Terra  
**Organização:** [Hipercube](https://github.com/klausterra/hipercube)  
**Atualizado:** junho de 2026

Repositório de referência com a documentação consolidada do **harness de engenharia assistida por IA** usado por Klaus Terra nos projetos **Hipercube**, **Atimus Agro** e demais repositórios de código.

## Conteúdo

| Documento | Descrição |
|-----------|-----------|
| [docs/GUIA-COMPLETO.md](docs/GUIA-COMPLETO.md) | Compilado técnico: arquitetura, instalação, fluxos, MCPs, agentes |
| [docs/INSTRUCOES-RAPIDAS.md](docs/INSTRUCOES-RAPIDAS.md) | Cheat sheet para uso diário no Cursor |
| [docs/RTK.md](docs/RTK.md) | RTK — proxy CLI, economia de tokens no Cursor |
| [scripts/install-rtk-windows.ps1](scripts/install-rtk-windows.ps1) | Instalar RTK + hook Cursor |

## Início rápido

1. Instale o [Cursor](https://cursor.com) e reinicie após mudanças em `~/.cursor/`.
2. Leia o [Guia Completo](docs/GUIA-COMPLETO.md) — seção **Arquitetura em camadas**.
3. Para um repo novo:

```powershell
& "$env:USERPROFILE\.cursor\scripts\init-dev-project.ps1" -ProjectPath C:\caminho\do\projeto
```

   Ou use a cópia deste repositório:

```powershell
.\scripts\init-dev-project.ps1 -ProjectPath C:\caminho\do\projeto
```

4. Abra o projeto no Cursor (**File → Open Folder**) e descreva a tarefa em português.

## RTK — economia de tokens

| Item | Caminho |
|------|---------|
| [docs/RTK.md](docs/RTK.md) | Guia RTK + integração Cursor |
| [scripts/install-rtk-windows.ps1](scripts/install-rtk-windows.ps1) | Instalação automática (Windows) |

Upstream: [rtk-ai/rtk](https://github.com/rtk-ai/rtk)

## Repositórios relacionados

| Repo | Papel |
|------|-------|
| [klausterra/hipercube](https://github.com/klausterra/hipercube) | Site institucional + Academy (Next.js) |
| [klausterra/hipercube-improve](https://github.com/klausterra/hipercube-improve) | Este guia e scripts |
| [Atimus-Agro/athos-backend-new](https://github.com/Atimus-Agro/athos-backend-new) | API Athos (FastAPI) |
| [Atimus-Agro/athos-frontend-new](https://github.com/Atimus-Agro/athos-frontend-new) | Portal Athos (React) |

## Licença

Uso interno Hipercube / Klaus Terra. Adapte livremente para sua máquina.
