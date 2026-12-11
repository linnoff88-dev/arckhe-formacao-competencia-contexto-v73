#!/usr/bin/env bash
# capturar.sh — roda cada bloco de captura/blocos/*.sh numa bancada nova e grava a saída em captura/saidas/<bloco>.txt.
#
#   bash captura/capturar.sh            # todos os blocos
#   bash captura/capturar.sh a4b-buscar # só os citados
#
# Bancada = um HOME temporário (mktemp) com um ~/formacao-competencia-contexto-kit clonado de novo a cada bloco
# (o a1a é o próprio clone). Nenhum bloco chama modelo nem lê o ~/.claude de verdade.
# KIT_LOCAL=<pasta> faz o `git clone https://github.com/linnoff88-dev/formacao-competencia-contexto-kit` vir dessa pasta
# (antes do push); sem ela, clona do GitHub.
# A linha "Ran N tests in X.XXXs" do unittest muda de tempo a cada execução: é a única parte variável.
set -uo pipefail
C=$(cd "$(dirname "$0")" && pwd)
REPO=https://github.com/linnoff88-dev/formacao-competencia-contexto-kit
alvos=("$@"); [ ${#alvos[@]} -eq 0 ] && alvos=($(cd "$C/blocos" && ls *.sh | sed 's/\.sh$//'))
SEM_CAPTURA="a1c-seu-projeto"   # roda no projeto do aluno: não tem saída de referência
git_env=(); [ -n "${KIT_LOCAL:-}" ] && git_env=(GIT_CONFIG_COUNT=1 "GIT_CONFIG_KEY_0=url.$KIT_LOCAL.insteadOf" "GIT_CONFIG_VALUE_0=$REPO")
for b in "${alvos[@]}"; do
  case " $SEM_CAPTURA " in *" $b "*) echo "$b: sem captura (declarado)"; continue;; esac
  H=$(mktemp -d /tmp/cck.XXXX)
  [ "$b" = a1a-baixar ] || env "${git_env[@]}" git clone -q "$REPO" "$H/formacao-competencia-contexto-kit"
  ( cd /tmp && env "${git_env[@]}" HOME="$H" timeout "${CAPTURA_TIMEOUT:-120}" bash "$C/blocos/$b.sh" ) 2>&1 \
    | sed "s#$H#~#g" > "$C/saidas/$b.txt"
  echo "$b: $(wc -l < "$C/saidas/$b.txt") linhas"
  rm -rf "$H"
done
