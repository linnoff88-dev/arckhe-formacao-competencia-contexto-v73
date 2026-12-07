#!/usr/bin/env bash
# Gera as imagens do curso formacao-competencia-contexto-v73 pelo Codex image_gen (assinatura), uma por vez.
# Uso: imagens.sh [nome ...]   (sem argumento = todas que ainda não existem)
# Modelo: agente-por-pecas-v73/longrun/2026-11-14-construir-v73/imagens.sh. Capa no padrão V15; heróis no padrão V18 (DESIGN.md).
# Sem o fallback ~/.codex/generated_images: outros cursos rodam em paralelo e a imagem de um cairia no outro.
set -u
export PATH="$HOME/.npm-global/bin:$PATH"
CURSO=~/projetos/formacao-competencia-contexto-v73
TMP=${IMG_TMP:-/tmp/claude-1000/s/763842393399/scratchpad/formacao-competencia-contexto-v73-img}
REF=~/projetos/do-chat-ao-agente-terminal-v72/assets/img/capa.jpg
mkdir -p "$TMP" "$CURSO/assets/img/hero"
BASE="Foto comercial de campanha publicitária de tecnologia: um herói grande e claro em close ou plano médio, fundo grafite simples, luz de estúdio limpa e forte com contraluz branca recortando o herói, alto contraste, nitidez de produto. Cor do tema: rosa-coral (#FB7185) e branco frio; um único detalhe pequeno em amarelo #FACC15 como acento. Proibido: tom retrô, sépia, âmbar ou alaranjado lavando a cena, luz de abajur, madeira à noite, granulado. SEM nenhum texto, letra, logotipo ou número na imagem; telas desfocadas, sem texto legível. Pessoas adultas, mãos naturais, sem destaque em mãos."
declare -A P
P[capa]="Capa de curso no MESMO estilo da imagem anexada (siga a composição, a luz e a tipografia dela): foto calma e escura, luz neutra; à direita, poucos objetos sobre uma mesa escura: uma pequena pilha de cartões de fichário bem aparados e, ao lado, uma lupa; espaço vazio à esquerda. No terço esquerdo, desenhado dentro da arte: uma linha pequena em caixa alta cinza 'CURSO 2 · 7 AULAS'; o título em serifa branca, grande, em duas linhas: 'Contexto:' e 'o que o agente lê'; abaixo, uma linha de apoio em sem serifa cinza clara: 'Sessões melhores e mais baratas'; embaixo, 'INEMA.CLUB' em branco com o ponto em amarelo. Sem letra grande amarela, sem brilho, sem neon. Exatamente esses textos, sem erro de grafia; nenhum outro texto."
P[inicio]="Uma mulher de uns 35 anos, de frente, olhando com atenção para uma pilha pequena e bem escolhida de cartões que segura na mão, enquanto atrás dela, desfocada, há uma montanha bagunçada de papéis; o recorte de luz separa o essencial do excesso."
P[camadas]="Cinco bandejas de documentos de acrílico transparente empilhadas uma sobre a outra, vistas em ângulo de três quartos, nítidas e bem separadas; cada bandeja guarda um tipo diferente de conteúdo (uma folha única, uma pasta, um maço de fichas, um caderno, uma pilha alta de papéis), a de baixo é a mais cheia; uma pequena etiqueta amarela em branco presa na bandeja de cima."
P[dieta]="Close de uma tesoura de aço cortando uma tira longa de papel em branco, com várias tiras cortadas caindo; um cartão curto e limpo fica na frente, nítido."
P[rules]="Um molho de chaves metálicas, cada chave com uma etiqueta em branco de cor diferente, uma delas encaixada numa fechadura; close de produto."
P[sessoes]="Uma mulher de uns 40 anos, de frente, com uma lanterna de mão iluminando uma estante de arquivo com muitas pastas iguais; o feixe de luz destaca uma única pasta puxada para fora, onde se vê um único cartão marcado com um pequeno clipe amarelo; cada pasta da estante tem uma etiqueta lateral em branco, sem texto."
P[subagentes]="Um homem de uns 30 anos de frente entregando uma pasta fechada a três robôs humanoides industriais estilo Tesla Optimus, de acabamento fosco e visor preto na cabeça, cada um segurando uma lupa."
P[repo-grande]="Um mapa dobrado gigante aberto sobre uma mesa escura, com um único alfinete marcando um ponto e um círculo de luz sobre ele; close, o resto do mapa desfocado e sem texto legível."
P[memoria]="Close de uma caixa de fichário aberta com poucos cartões em branco bem organizados, um cartão puxado para cima em destaque, iluminado por contraluz."
ordem=(capa inicio camadas dieta rules sessoes subagentes repo-grande memoria)
[ $# -gt 0 ] && ordem=("$@")
for n in "${ordem[@]}"; do
  if [ "$n" = capa ]; then dest="$CURSO/assets/img/capa.jpg"; W=1400; H=788; anexo=(-i "$REF")
  elif [ "$n" = inicio ]; then dest="$CURSO/assets/img/hero/inicio.jpg"; W=1536; H=1024; anexo=()
  else dest="$CURSO/assets/img/hero/$n.jpg"; W=1536; H=1024; anexo=(); fi
  [ -s "$dest" ] && [ $# -eq 0 ] && { echo "pula $n"; continue; }
  d="$TMP/$n"; rm -rf "$d"; mkdir -p "$d"
  if [ "$n" = capa ]; then texto="${P[$n]}"; else texto="${P[$n]} ${BASE}"; fi
  for t in 1 2 3; do
    (cd "$d" && printf '%s\n' "Use a ferramenta image_gen para gerar UMA imagem em formato paisagem: ${texto} Salve o arquivo final como arte.png nesta pasta e responda só OK." \
      | timeout 900 codex exec --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox "${anexo[@]}" -o resposta.txt - >log-$t.txt 2>&1)
    f=$(ls -t "$d"/*.png 2>/dev/null | head -1)
    if [ -n "$f" ]; then
      python3 - "$f" "$dest" "$W" "$H" <<'EOF'
import sys
from PIL import Image
src, dst, W, H = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
im = Image.open(src).convert("RGB")
r = max(W / im.width, H / im.height)
im = im.resize((round(im.width * r), round(im.height * r)), Image.LANCZOS)
l, t = (im.width - W) // 2, (im.height - H) // 2
im.crop((l, t, l + W, t + H)).save(dst, quality=88)
EOF
      echo "OK $n (tentativa $t)"; break
    fi
    echo "falhou $n tentativa $t: $(tail -2 "$d/log-$t.txt" | tr '\n' ' ')"
  done
done
echo "FIM imagens"
