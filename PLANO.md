# PLANO — Contexto: o que o agente lê (Formação Competência com Agentes · curso 2 de 15)

- Formato: ARCKHÉ AI Learning v7.3 (skill `formato-curso-v73`), 7 aulas, kit em repo próprio `~/projetos/formacao-competencia-contexto-kit` (tags `aula1`…`aula7`).
- Público: quem já usa o Claude Code e quer respostas melhores e sessões mais baratas.
- Promessa: medir o que o agente lê, cortar o que sobra, pôr cada regra no lugar certo, delegar a leitura pesada e ter uma memória mínima que entra sozinha.
- Status: **local, nada publicado** (sem remote, sem Pages, sem portal). Data: 07/12/2026.

## Aulas

| # | aula (slug) | objetivo | diagrama (fluxo) | prática ("pronto quando") | aula-fonte | atualizado em |
|---|---|---|---|---|---|---|
| 1 | camadas | medir o que entra sempre × sob demanda, no kit e no seu projeto | vida de uma sessão: abre → sempre → pedido → lê → sob demanda → cheia? → compacta → de novo | medir.py na loja (225 linhas, sob demanda vazio); /context e medir.py no seu projeto anotados no MEDICOES.md | 009, 010 | 07/12/2026 |
| 2 | dieta | cortar o CLAUDE.md para < 200 linhas com o teste da linha e medir a queda | teste da linha: erraria? → corta / toda sessão? → fica / muda; volta para a próxima linha | conferir_claudemd (antes: "Corrija antes de seguir."; depois ≈222 tokens); dieta do seu CLAUDE.md; /context antes × depois | 010, 011 | 07/12/2026 |
| 3 | rules | mostrar que mexer em api/rotas.py traz só as regras da API; trancar o .env | o Claude abre um arquivo: paths casa? pasta tem CLAUDE.md? é .env? → janela | medir --tocando (API traz 2; frete nada); rule de testes sua; deny do .env negando | 010, 011 | 07/12/2026 |
| 4 | sessoes | garimpar a decisão do frete grátis e virá-la rule | antes de cada pedido: assunto? longa? passado? → garimpo → regra → segue | garimpo projetos/buscar/mostrar no kit; nas suas conversas; uma decisão sua vira regra; uma semana de sessões com nome | 012, 014 | 07/12/2026 |
| 5 | subagentes | conferir revisor/simplificador e usar 2 dos 4 padrões | fazer aqui ou delegar? lê muito? → subagente → resumo → revisa → volta | conferir_agentes (0 erros, revisor não edita); revisão de janela limpa; um revisor seu | 013, 012 | 07/12/2026 |
| 6 | repo-grande | inventário + correção cirúrgica até os 8 testes passarem | chegou → inventário → sabe onde? → reconhecer/cirúrgico → passou? (volta) → guarda | inventario.py (8 testes); inventário completo por subagentes; correção cirúrgica (OK); planta do cupom no modo plano | 014, 013 | 07/12/2026 |
| 7 | memoria | ligar o hook que injeta o PRIME e protege a compactação | SessionStart → hook → janela → trabalho → cheia? → PreCompact → volta; fim atualiza | echo do SessionStart/PreCompact; sessão que já sabe (Bia, cupom); PRIME do seu projeto < 200 tokens | 015 | 07/12/2026 |

## Conferência das afirmações (fonte oficial, 07/12/2026)

Fontes: code.claude.com/docs/en/ memory, hooks, sub-agents, agent-teams, context-window, sessions, commands, permissions, settings-reference, permission-modes; `claude --help` da versão 2.1.337 instalada.

| afirmação usada no curso | onde | resultado |
|---|---|---|
| Campo da rule é `paths` (lista YAML ou texto com vírgulas), o único lido; rule sem `paths` entra sempre | aula 3, kit | confirmado (memory). A fonte dizia `globs`: **corrigido** |
| Rule com paths entra quando o Claude usa Read/Write/Edit num arquivo que casa, ou um `cat`/`head` dele | aulas 1, 3 | confirmado (memory) |
| CLAUDE.md de subpasta entra quando o Claude lê/edita algo naquela pasta | aulas 1, 3 | confirmado (memory) |
| Meta "abaixo de 200 linhas por CLAUDE.md"; aviso ao abrir e no `/status` quando passa | aula 2 | confirmado (memory). A fonte trazia 16/29/50/60/200: **uma regra só** (200 + teste da linha) |
| `@import` não reduz o custo: o importado entra junto | aula 2 | confirmado (memory) |
| MEMORY.md da memória automática: entram as primeiras 200 linhas ou 25 KB; arquivos de tema sob demanda | aulas 1, 7 | confirmado (memory) |
| "Dreaming" da memória | — | **não confirmado**: fora do curso |
| Depois da compactação: raiz e memória automática voltam do disco; rules com paths e CLAUDE.md de pasta voltam sob demanda | aula 1 | confirmado (context-window) |
| `/context` mostra a janela por categoria e quais CLAUDE.md/memórias entraram | aula 1 | confirmado (context-window) |
| Sessões em `~/.claude/projects/<projeto>/<id>.jsonl`, caminho com não alfanuméricos trocados por `-`; formato interno; 30 dias (`cleanupPeriodDays`) | aula 4 | confirmado (sessions) |
| `/resume` mostra o repositório atual; `Ctrl+A` todos os projetos; `claude --resume <nome>`; `/rename`; `claude -n` | aula 4 | confirmado (sessions, `claude --help`) |
| `/compact` aceita instrução do que manter | aula 4 | confirmado (hooks: a entrada do PreCompact traz `custom_instructions`, o texto passado ao `/compact`) |
| SessionStart: matchers startup/resume/clear/compact/fork; `hookSpecificOutput.additionalContext` | aula 7, kit | confirmado (hooks) |
| PreCompact: saída do hook vira instrução para o resumo | aula 7, kit | confirmado (hooks) |
| Hook roda fora do modelo, mas o que devolve como contexto entra na janela | aula 1 | confirmado (hooks: stdout/additionalContext entram no contexto). A fonte dizia "zero token": **corrigido** |
| Da skill, só nome e descrição entram desde o início; o corpo entra quando ela é usada | aula 1 | confirmado (skills: listagem de nomes e descrições; "skill content lifecycle") |
| Hooks e `.claude/settings.json` carregam da pasta onde a sessão abre, sem subir para as pastas de cima; `.claude/agents/` é procurado subindo até a raiz do repositório; `CLAUDE_PROJECT_DIR` = pasta onde a sessão começou | aulas 3, 5, 7 (por isso as práticas abrem o Claude Code em `loja/`) | confirmado (permissions, sub-agents, hooks) |
| Built-ins Explore/Plan/general-purpose; Explore sem Edit/Write; Explore e Plan começam sem o CLAUDE.md | aula 5 | confirmado (sub-agents). "Explore roda em Haiku" da fonte: **falso hoje**, fora do curso |
| Subagente: janela própria, devolve só o resumo, consome o mesmo limite de uso | aula 5 | confirmado (sub-agents) |
| Frontmatter do subagente: `name` e `description` obrigatórios; `tools` opcional (herda tudo); `model` sonnet/opus/haiku/fable/inherit/id | aula 5, kit | confirmado (sub-agents) |
| Agent teams: experimental, desligado, `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`, só interativo; colegas conversam e dividem tarefas | aula 5 | confirmado (agent-teams) |
| `permissions.deny` com `Read(./.env)`: nega Read, `cat .env` e buscas; não cobre script nem `grep -r`; sandbox para trava no sistema | aula 3, kit | confirmado (settings-reference, permissions) |
| Modo plano: `Shift+Tab`, `/plan` ou `--permission-mode plan` | aula 6 | confirmado (permission-modes) |
| Números de tokens por camada da fonte (5–7 mil, 50–150, 500–800), "13 a 18 eventos", janelas de 5 milhões, planos de US$ 100/200, "Opus 4.6", estatísticas de memória (61→95 %, 96,6 %) | — | sem fonte oficial: **fora do curso**; o aluno mede no `/context` |

## Correções e cortes em relação à fonte

- Um critério de tamanho só (200 linhas + teste da linha), no lugar de cinco números diferentes.
- `paths` no lugar de `globs`; hooks não são "zero token" quando injetam contexto; Explore não roda mais em Haiku por padrão.
- Repositórios de demonstração que não vieram foram trocados por uma loja de exemplo nossa (`loja/`), com bug plantado e CLAUDE.md inchado.
- O script de garimpo foi escrito do zero e busca em **todos** os projetos (a fonte prometia e não fazia).
- Memória: em vez da entrevista longa com arquivos faltantes, três arquivos + um hook testável com `echo`; sem banco vetorial, sem macOS.
- Cortado: caso de cliente do autor, CTA de produtos, framework que exige API paga, menções a código vazado, números sem fonte.
- Lacunas cobertas: trava do `.env` com `permissions.deny` (a fonte só alertava), `@import` não emagrece, `/compact` com instrução, prazo de 30 dias das sessões.

## Kit (tags)

aula1 loja inchada + medir.py + conferir_claudemd.py · aula2 raiz enxuta + rules · aula3 CLAUDE.md da pasta api + deny do .env ·
aula4 garimpo.py + conversas de exemplo + rule do frete · aula5 subagentes + conferir_agentes.py + prompts ·
aula6 inventario.py + cartões + correção do frete · aula7 memória mínima (PRIME + hook).
Nenhuma ferramenta chama modelo nem API. Capturas: `KIT_LOCAL=~/projetos/formacao-competencia-contexto-kit bash captura/capturar.sh` (2 rodadas em bancadas novas: iguais, fora o tempo do unittest).

## Pendências

- Publicar (repo do curso + kit + Pages) só quando o Nei aprovar; antes disso, `validar.py --links` acusa 404 no link do kit (esperado).
- Revisão r2 (aprovado, nota 9) aplicada em 07/12/2026: clone local na aula 1, .env de teste na aula 3, settings.json completo na aula 7, caminho do inventario.py e alternativa git diff nos cartões (kit aula6/aula7), 3 quizzes com certa mais curta, imagem da aula 4 refeita.
- Revisão independente r1 (nota 7, reprovado) aplicada em 07/12/2026: quiz 3·4, alt da capa, hero da aula 1 refeito, nome do método na chamada, termos explicados, E3 paralelo na aula 5, garimpo "em 2 de 4 sessões". O "PRO" do cabeçalho vem do formato e não foi mexido.
- Não testado numa sessão real: o deny do `.env`, os subagentes e o hook carregando dentro do Claude Code aberto em `loja/` (a documentação confirma a pasta; o hook foi testado só por `echo`). Sem captura real de sessão do Claude Code (o `claude -p` foi negado nesta sessão): as práticas E2 das aulas 5–7 são feitas pelo aluno na sessão dele, com "pronto quando" estrutural.
- EN/ES não feitos.
