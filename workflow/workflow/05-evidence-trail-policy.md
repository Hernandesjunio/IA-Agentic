# 05 — Evidence trail policy

Evidence operacional: `/<projeto-alvo>/.github/evidence/`.

Templates: `templates/evidence/`.

## Obrigatório registrar

- Comandos executados (build, test, lint)
- Fontes consultadas (arquivos, docs, APIs)
- Resultado de validações
- Confidence score quando inferência for usada
- Declaração de blocker quando uma etapa não puder avançar

## Templates

- `evidence-trail-template.md`
- `source-map-template.md`
- `validation-report-template.md`
- `command-execution-report-template.md`
- `confidence-score-template.md`

## Checagem objetiva mínima

`check-evidence-trail` valida por script:

- existência de arquivos markdown preenchidos em `/.github/evidence/`;
- linhas de evidence com conteúdo real, não apenas cabeçalho de template;
- `command-execution-report-template.md` com comando e `Exit` numérico quando houver comando registrado;
- `source-map-template.md` com referência e status verificado quando houver afirmação registrada;
- `confidence-score-template.md` com score `0-1` e base de evidence quando houver inferência registrada.

Ainda exige revisão agentica ou humana:

- suficiência semântica da evidência;
- aderência entre decisão, fonte e conclusão;
- validação de usuário para confidence baixo;
- resolução real de blockers e contradições.
