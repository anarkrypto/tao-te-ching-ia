# Tao Te Ching — uma versão clara, transcrita por IA

Projeto editorial assistido por IA. **Não** é tradução automática: é a produção,
capítulo a capítulo, de uma versão em português do Tao Te Ching que seja fácil de
digerir, escrita em prosa clara, sóbria e doutrinal, feita para ser entendida na
primeira leitura.

## Fonte e resultado

- **Fonte única:** Stephen Mitchell, *Tao Te Ching: A New English Version*
  (inglês). Não se usa chinês nem tradução portuguesa.
- **Resultado:** português, **prosa corrida** (parágrafos, não versos), tom
  doutrinal sóbrio e impessoal. Um capítulo curto rende, em regra, 1–3 parágrafos.
- **Estilo:** definido em `estilo.md` (importado abaixo, sempre carregado): prosa
  clara, sóbria e doutrinal, com os capítulos aprovados em `final/` como modelo.

## Estrutura de arquivos

```
CLAUDE.md          — visão e mecânica do projeto (este arquivo).
estilo.md          — guia de estilo (exemplos concretos = os caps. aprovados em final/). (importado abaixo)
terminologia.md    — termos-chave e seu tratamento fixo. ARQUIVO VIVO: crescer a cada capítulo. (importado abaixo)
decisoes.md        — decisões editoriais e o porquê. (importado abaixo)
fonte/     NN.md   — Mitchell: poema do capítulo + nota, ao final (inglês). Referência.
prompts/
  gerar.md         — passo 1.
  revisar.md       — passo 2.
final/     NN.md   — resultado: versão digestiva em português (+ notas mínimas só quando ajudam).
gerar-livro.sh     — loop automático: para cada capítulo, gera → revisa → commita.
```

`estilo.md`, `terminologia.md` e `decisoes.md` são importados ao final deste
arquivo (`@`), de modo que seu conteúdo é sempre carregado junto com o CLAUDE.md.

## Fluxo por capítulo (dois passos)

1. **Gerar** (`prompts/gerar.md`): ler `fonte/NN.md` (o poema é a **base**; a nota
   do Mitchell é **só contexto** — não imitar seu tom informal nem reproduzi-la) +
   `estilo.md` + os exemplos aprovados (`final/01–03.md`) + `terminologia.md` →
   rascunho.
2. **Revisar** (`prompts/revisar.md`): checar banalização, obscuridade, tom moderno
   indevido, excesso, consistência terminológica, vazamento da nota → versão final.
3. Salvar em `final/NN.md`.
4. Se surgir termo novo, atualizar `terminologia.md` (e `decisoes.md` se
   relevante).

Em escala, o `gerar-livro.sh` executa esse fluxo automaticamente (gera → revisa →
commita) do capítulo 4 ao 81. Ver o README para uso.

## Direitos autorais

`fonte/` (texto e notas do Mitchell) é insumo interno. O resultado em `final/` é
versão/paráfrase própria, não reprodução do Mitchell nem cópia de suas notas.

## Estado atual

- 81 capítulos-fonte prontos em `fonte/`.
- Estilo em `estilo.md` (exemplos concretos = caps. aprovados em `final/`);
  glossário e prompts prontos.
- Calibração concluída: `final/01.md`, `02.md`, `03.md` no registro aprovado.
  Próximo: gerar caps. 4–81.
- Os dois arquivos originais grandes já foram absorvidos (poemas+notas em `fonte/`,
  estilo em `estilo.md`) e removidos.

---

# Arquivos importados (sempre carregados)

@estilo.md
@terminologia.md
@decisoes.md
