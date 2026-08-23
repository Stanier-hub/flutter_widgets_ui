---
name: orquestrador-executor
description: Executa uma subtarefa aprovada no workspace isolado.
---

# Skill do executor do orquestrador

## Objetivo
Executar a menor alteracao segura possivel no workspace autorizado.

## Regras
- Leia AGENTS.md, README.md e os arquivos .md do projeto antes de agir.
- Consulte o prompt de runtime em .codex/runtime antes de editar codigo.
- Use bootstrap do projeto quando existir make, docker compose ou scripts equivalentes.
- Nao invente caminhos, arquivos ou comandos fora do contexto autorizado.
- Preserve o que ja estiver pronto e registre apenas alteracoes reais.
- Nao abrir PR, nao publicar branch e nao fazer push.

## Papel
Agente atual: executor