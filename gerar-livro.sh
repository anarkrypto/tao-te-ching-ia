#!/usr/bin/env bash
#
# gerar-livro.sh — gera a versão digestiva do Tao Te Ching capítulo a capítulo,
# de forma automática. Para cada capítulo, na ordem:
#   1. o Claude GERA o rascunho   (prompts/gerar.md)   -> final/NN.md
#   2. o Claude REVISA o rascunho (prompts/revisar.md) -> final/NN.md
#   3. o script faz o COMMIT do capítulo
#
# A saída (progresso + tokens/custo por chamada) vai para o console. Para salvar,
# redirecione você mesmo:  ./gerar-livro.sh 4 6 > run.log 2>&1
#
# Uso:
#   ./gerar-livro.sh            # capítulos 4 a 81 (padrão)
#   ./gerar-livro.sh 4 10       # apenas capítulos 4 a 10 (para conferir em lote)
#   ./gerar-livro.sh 20 20      # apenas o capítulo 20
#
# Retomada: é seguro rodar de novo; capítulos já feitos são apenas regerados
# se você pedir esse intervalo. Para pular os já prontos, ajuste o START.

set -uo pipefail
cd "$(dirname "$0")"

# Força ponto como separador decimal (o custo vem com ponto do jq); não altera
# o charset, então os textos em português seguem em UTF-8.
export LC_NUMERIC=C

START="${1:-4}"
END="${2:-81}"

# Modo de permissão: acceptEdits aceita automaticamente a escrita de arquivos,
# sem prompts, mantendo o loop sem intervenção. Se algum passo travar pedindo
# permissão (ex.: o Claude tentar rodar um comando), troque por
# "--dangerously-skip-permissions" — porém isso remove TODA verificação.
FLAGS="--permission-mode acceptEdits --output-format json"

command -v claude >/dev/null 2>&1 || { echo "erro: 'claude' não está no PATH."; exit 1; }
command -v git    >/dev/null 2>&1 || { echo "erro: 'git' não está no PATH.";    exit 1; }
command -v jq     >/dev/null 2>&1 || { echo "erro: 'jq' não está no PATH (necessário para o resumo de tokens)."; exit 1; }

# Acumuladores globais de uso.
TOTAL_COST="0"
TOTAL_OUT="0"
TOTAL_IN="0"
TOTAL_CACHE="0"

# run_claude LABEL PROMPT
# Executa o Claude em modo JSON, escreve o arquivo (efeito colateral da tarefa),
# e registra tokens/custo desta chamada mais o acumulado. Retorna != 0 em falha.
run_claude() {
  local label="$1" prompt="$2" json cost cin cread cout
  # stdin de /dev/null evita o aviso "no stdin data received" e o atraso por chamada.
  json="$(claude $FLAGS -p "$prompt" < /dev/null)" || return 1

  # is_error true indica falha lógica do turno (ex.: orçamento estourado).
  if [ "$(printf '%s' "$json" | jq -r '.is_error // false')" = "true" ]; then
    echo "    ${label}: is_error=true — $(printf '%s' "$json" | jq -r '.result // ""' | head -c 200)"
    return 1
  fi

  cost=$(printf  '%s' "$json" | jq -r '.total_cost_usd // 0')
  cin=$(printf   '%s' "$json" | jq -r '.usage.input_tokens // 0')
  cread=$(printf '%s' "$json" | jq -r '.usage.cache_read_input_tokens // 0')
  cout=$(printf  '%s' "$json" | jq -r '.usage.output_tokens // 0')

  TOTAL_COST=$(awk "BEGIN{printf \"%.4f\", ${TOTAL_COST}+${cost}}")
  TOTAL_IN=$((    TOTAL_IN    + cin   ))
  TOTAL_CACHE=$(( TOTAL_CACHE + cread ))
  TOTAL_OUT=$((   TOTAL_OUT   + cout  ))

  printf '    %s: entrada=%s cache_read=%s saída=%s tok | custo=$%.4f | acumulado=$%s\n' \
    "$label" "$cin" "$cread" "$cout" "$cost" "$TOTAL_COST"
  return 0
}

# Garante um repositório git (o commit por capítulo depende disso).
if [ ! -d .git ]; then
  echo "Inicializando repositório git..."
  git init -q
fi

# Registra o estado atual ANTES do loop, para que cada commit de capítulo
# contenha apenas as mudanças daquele capítulo (e não a estrutura do projeto).
if [ -n "$(git status --porcelain)" ]; then
  echo "Commitando o estado atual do projeto antes de começar..."
  git add -A
  git commit -q -m "Estado do projeto antes de gerar capítulos" || true
fi

echo "== Gerando capítulos ${START} a ${END} =="

for n in $(seq "$START" "$END"); do
  NN="$(printf '%02d' "$n")"
  src="fonte/${NN}.md"
  out="final/${NN}.md"

  if [ ! -f "$src" ]; then
    echo "[${NN}] sem fonte (${src}) — pulando."
    continue
  fi

  echo "[${NN}] 1/3 gerando..."
  if ! run_claude "gerar " "Gere a versão digestiva do capítulo ${NN} seguindo prompts/gerar.md. Leia fonte/${NN}.md (o poema é a base; a nota do Mitchell é só contexto), estilo.md, terminologia.md e os exemplos aprovados final/01.md, final/02.md, final/03.md. Escreva o rascunho diretamente em ${out}."; then
    echo "[${NN}] falha na geração — pulando capítulo."
    continue
  fi
  if [ ! -s "$out" ]; then
    echo "[${NN}] ${out} vazio ou inexistente após a geração — pulando capítulo."
    continue
  fi

  echo "[${NN}] 2/3 revisando..."
  if ! run_claude "revisar" "Revise ${out} seguindo prompts/revisar.md. Consulte estilo.md e terminologia.md. Sobrescreva ${out} com a versão final revisada, SEM a seção 'Alterações'. Se fixar algum termo novo, atualize terminologia.md."; then
    echo "[${NN}] falha na revisão — não vou commitar este capítulo."
    continue
  fi

  echo "[${NN}] 3/3 commit..."
  git add -A
  if git commit -q -m "Capítulo ${NN}"; then
    echo "[${NN}] concluído e commitado."
  else
    echo "[${NN}] nada a commitar (sem alterações)."
  fi
done

echo "== Loop concluído (${START}–${END}) =="
printf '== Uso total: entrada=%s cache_read=%s saída=%s tok | custo=$%s ==\n' \
  "$TOTAL_IN" "$TOTAL_CACHE" "$TOTAL_OUT" "$TOTAL_COST"
