# Contexto: o que o agente lê

![ARCKHÉ AI](capa/capa.png)


Formação Competência com Agentes · curso 2 de 15 · ARCKHÉ AI Learning v7.3 · conteúdo aberto e gratuito do ARCKHÉ AI.

Sete aulas para quem já usa o Claude Code: medir o que entra na janela, cortar o CLAUDE.md com o teste da linha, pôr regras por caminho e por pasta, trancar o `.env`, separar sessões e garimpar conversas antigas, delegar a subagentes, entrar num projeto grande com inventário e escopo, e ligar uma memória mínima por hook.

- Kit: `~/projetos/formacao-competencia-contexto-kit` (repo próprio, tags `aula1`…`aula7`).
- Plano, conferência das afirmações e correções: [PLANO.md](PLANO.md).

## O processo, do início ao fim

1. 🧠 Plano do curso e conferência das afirmações na documentação oficial → `PLANO.md`.
2. 🧠 Kit escrito e testado, uma tag por aula → `~/projetos/formacao-competencia-contexto-kit`.
3. 🧠 Aulas com marcadores em `captura/aulas-com-marcadores/*.json` (`@@bloco`, `@@saida`, `@@arquivo`).
4. ⚙️ Capturas reais, duas vezes, em bancadas novas: `KIT_LOCAL=~/projetos/formacao-competencia-contexto-kit bash captura/capturar.sh`.
5. ⚙️ Imagens pelo Codex image_gen (assinatura): `bash longrun/imagens.sh`.
6. ⚙️ `cp captura/aulas-com-marcadores/*.json conteudo/pt/aulas/ && python3 ~/.claude/skills/formato-curso-v73/scripts/resolver-kit.py . && python3 ~/.claude/skills/formato-curso-v73/scripts/resolver-kit.py . --conferir`.
7. ⚙️ Portão: `python3 gerar.py && python3 validar.py --links` e `node ~/.claude/skills/formato-curso-v73/scripts/conferir-tela.cjs .`.
8. 🤖 Revisor independente (agente novo, quem escreveu não revisa).
9. 🧠 Publicar (repo + Pages + kit) só depois da aprovação do Nei.

## Mais no ARCKHÉ AI

- [Ficha deste curso](https://linnoff88-dev.github.io/arckhe-formacao-competencia-contexto-v73/cursos/396-formacao-competencia-com-agentes-2-contexto-o-que-o-agente-le-v7-3/)
- [Guia: como aprender inteligência artificial](https://linnoff88-dev.github.io/arckhe-formacao-competencia-contexto-v73/aprender-inteligencia-artificial/)
- [Todos os cursos](https://linnoff88-dev.github.io/arckhe-formacao-competencia-contexto-v73/cursos/)