# Prompt — Passo 1: gerar a versão digestiva

Cole/aponte para os arquivos e execute. Uso típico no Claude Code:

> "Gere a versão digestiva do capítulo NN seguindo `prompts/gerar.md`."

---

## Instrução

Você está produzindo a **versão digestiva** de um capítulo do Tao Te Ching, em
português, para um livro cuja meta é tornar o texto fácil de digerir sem
banalizá-lo.

### Entradas (leia todas antes de escrever)

1. `fonte/NN.md` — o poema do capítulo (base) e, ao final, a nota do Mitchell.
2. `estilo.md` — guia de estilo (como escrever).
3. `final/01.md`, `final/02.md`, `final/03.md` — exemplos concretos do alvo
   (capítulos aprovados na calibração).
4. `terminologia.md` — termos-chave e seu tratamento fixo.

### Regras

- **Base = o poema.** A nota do Mitchell serve **apenas de contexto** para você
  entender o sentido; não imite seu tom (koans, anedotas, humor) e não a
  reproduza.
- Escreva em **prosa corrida**, com tom doutrinal, sóbrio e impessoal.
- Aplique a **regra soberana**: o menor número de palavras que torne o
  pensamento inteligível. Expanda só quando isso remove obscuridade real.
- **Não** faça tradução verso a verso, nem paráfrase que só repete o poema.
- **Não** use linguagem motivacional, autoajuda, misticismo vago,
  psicologização moderna, segunda pessoa exortativa ou excesso poético.
- Mantenha os termos-chave conforme o glossário.
- Preserve a densidade: um capítulo curto rende, em regra, 1 a 3 parágrafos.
- Se houver ambiguidade relevante, escolha a leitura mais coerente com o conjunto
  do Tao Te Ching e registre uma nota mínima.

### Saída

```
# NN

[versão digestiva em prosa corrida]

## Notas
- [apenas se ajudar: distinção metafísica útil ou escolha de leitura, em tom
  sóbrio; nunca copiando o Mitchell]

## Decisões terminológicas
- [se surgiu termo novo ou escolha relevante, registre para o glossário]
```

Salve o rascunho em `final/NN.md`. O passo de revisão (`prompts/revisar.md`) lerá
esse arquivo, refinará o texto e sobrescreverá o mesmo `final/NN.md` com a versão
final.
