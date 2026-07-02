# Tao Te Ching — uma versão clara, transcrita por IA

Uma versão em português do **Tao Te Ching** reescrita para ser **fácil de
digerir**: prosa transparente, sóbria e doutrinal, feita para ser entendida na
primeira leitura — sem virar autoajuda nem comentário acadêmico.

Não é uma tradução automática. É um projeto editorial assistido por IA: cada
capítulo é gerado, revisado e salvo com apoio do Claude Code, seguindo um guia de
estilo e um glossário fixos que garantem consistência do capítulo 1 ao 81.

## A ideia central

O Tao Te Ching diz muito em pouquíssimas palavras. Traduzido ao pé da letra, fica
enigmático. A proposta aqui é **traduzir o pensamento, não a frase**: desdobrar
cada verso comprimido numa afirmação que se entende de imediato, reaproveitando os
termos do original (inominável, nomear, mistério, não-agir…) dentro da explicação.

> **Espelhado, obscuro:** "O inominável é a origem do céu e da terra."
>
> **Desdobrado e claro:** "Antes que algo possa ser nomeado ou distinguido, há o
> princípio inominável, de onde surgem o céu e a terra."

A regra é usar o **mínimo de palavras para ficar claro** — não o mínimo que
mantém a obscuridade.

## Estrutura do projeto

```
CLAUDE.md          Visão e mecânica do projeto (lido pelo Claude Code em toda sessão).
estilo.md          Guia de estilo (exemplos concretos = os capítulos aprovados em final/).
terminologia.md    Termos-chave e seu tratamento fixo. Cresce a cada capítulo.
decisoes.md        Registro das decisões editoriais e o porquê.
fonte/    01–81.md  Texto-base: poema (Stephen Mitchell) + nota, por capítulo.
prompts/  gerar.md  Passo 1 — instrução de geração.
          revisar.md Passo 2 — instrução de revisão.
final/    NN.md      Resultado: a versão digestiva em português.
gerar-livro.sh       Loop automático: gera → revisa → commita, cap. a cap.
```

`estilo.md`, `terminologia.md` e `decisoes.md` são importados pelo `CLAUDE.md`
(via `@`), então ficam sempre carregados quando você trabalha com o Claude Code.

## Como gerar os capítulos

O fluxo de cada capítulo tem **dois passos** — o Claude **gera** o rascunho e
depois **revisa** — seguidos de um **commit**. Há duas formas de rodar isso.

### Modo automático — `gerar-livro.sh`

Para produzir muitos capítulos sem intervenção, use o script. Ele percorre os
capítulos em ordem e, para cada um, chama o Claude para gerar, chama o Claude para
revisar e faz o commit:

```bash
./gerar-livro.sh          # capítulos 4 a 81 (padrão)
./gerar-livro.sh 4 10     # apenas 4 a 10 (bom para conferir em lote antes de seguir)
./gerar-livro.sh 20 20    # apenas o capítulo 20
```

Cada capítulo vira um commit ("Capítulo NN"). A saída (progresso + tokens e custo
por chamada, com acumulado) vai para o console; para salvar, redirecione:
`./gerar-livro.sh 4 6 > run.log 2>&1` (os `*.log` estão no `.gitignore`).

Rode um lote pequeno primeiro (ex.: `4 6`) e confira antes de soltar o resto — e
não mexa no git em paralelo enquanto o script roda.

### Modo manual (um capítulo por vez)

Útil para calibrar ou refazer um capítulo. Dentro do Claude Code:

1. **Gerar:** "Gere a versão digestiva do capítulo 4 seguindo `prompts/gerar.md`."
   O modelo lê `fonte/04.md` (poema como base; nota do Mitchell só como contexto),
   aplica `estilo.md`, usa `final/01–03.md` como exemplos e `terminologia.md`, e
   escreve o rascunho em `final/04.md`.
2. **Revisar:** "Revise `final/04.md` seguindo `prompts/revisar.md`." O modelo
   confere clareza, obscuridade, excesso, tom e consistência terminológica, e
   sobrescreve `final/04.md` com a versão final.
3. **Glossário:** se surgiu um termo novo, registre-o em `terminologia.md` (e a
   decisão em `decisoes.md`, se relevante) para manter a consistência adiante.

## Estado atual

- Os 81 capítulos-fonte estão prontos em `fonte/`.
- O estilo, o glossário e os prompts estão prontos.
- **Calibração concluída** nos capítulos 1–3 (`final/01.md`, `02.md`, `03.md`),
  que definem o registro-alvo. Os demais (4–81) ainda serão gerados.

## Fontes e direitos

O texto-base em `fonte/` vem da versão inglesa de Stephen Mitchell (*Tao Te Ching:
A New English Version*) e é insumo interno. O resultado em `final/` é uma
versão/paráfrase própria em português — não reproduz o texto nem as notas do
Mitchell.
