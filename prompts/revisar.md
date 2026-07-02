# Prompt — Passo 2: revisar

Uso típico no Claude Code:

> "Revise o rascunho do capítulo NN seguindo `prompts/revisar.md`."

Este passo importa mais do que parece: a primeira geração tende a **explicar
demais**. A revisão corta o excesso e verifica a consistência.

---

## Instrução

Revise a versão digestiva abaixo (ou em `final/NN.md` provisório) contra os
critérios seguintes. Consulte o guia de estilo em `estilo.md` e
`terminologia.md`.

### Critérios

1. **Banalização** — ficou claro a ponto de virar paráfrase óbvia, perdendo a
   densidade do original? Se sim, recomprima.
2. **Obscuridade** — ficou curto a ponto de permanecer obscuro? Se sim, acrescente
   só o mínimo que remove a obscuridade real.
3. **Tom moderno indevido** — há linguagem motivacional, autoajuda, misticismo
   vago, psicologização, segunda pessoa exortativa ou pergunta retórica? Remova.
4. **Excesso** — há oração, exemplo ou adjetivo que não acrescenta distinção
   real? Corte.
5. **Consistência terminológica** — todo termo-chave está conforme o glossário?
   Corrija divergências.
6. **Tom** — soa como exposição metafísica sóbria, não como poesia nem
   como comentário acadêmico? Ajuste.
7. **Vazamento da nota** — sobrou algum eco do tom informal ou do conteúdo da
   nota do Mitchell? Remova.

### Saída

```
# NN

[versão revisada]

## Notas
- [notas mínimas, se necessárias]

## Alterações
- [lista curta do que mudou e por quê]

## Glossário
- [termos novos a fixar em terminologia.md, se houver]
```

Após a revisão, esta é a versão a salvar em `final/NN.md` (sem a seção
"Alterações", que é só para o usuário conferir).
