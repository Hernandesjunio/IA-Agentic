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
- `blocker-declaration-template.md` — usar quando uma etapa não puder avançar (gate ou tarefa em `BLOCKED`, bloqueios críticos `open`; ver política **08**, handoff).

## Validation report (`validation-report-template.md`) — obrigatoriedade

- **Durante desenvolvimento / solução:** após **`validate-solution`** (exit code e saídas relevantes registados na tabela *Scripts executados*, conclusão `pass` ou `fail`).
- **Review de PR ou fase `review` em `workflow-state.md`:** ficheiro **obrigatório** no sentido normativo da esteira — sem ambiguidade na secção **Conclusão** (deve ler-se `pass` ou `fail`, não só o marcador modelo `pass | fail`).

## Checagem objetiva mínima

`check-evidence-trail` valida por script:

- existência de arquivos markdown preenchidos em `/.github/evidence/`;
- linhas de evidence com conteúdo real, não apenas cabeçalho de template;
- `command-execution-report-template.md` com comando e `Exit` numérico quando houver comando registrado;
- `source-map-template.md` com referência e status verificado quando houver afirmação registrada;
- `confidence-score-template.md` com score `0-1` e base de evidence quando houver inferência registrada;
- `evidence-trail-template.md` com linhas preenchidas: `Timestamp`, `Ação`, `Resultado` (pass/fail/BLOCKED ou equivalente registado), `Ref` não vazio — quando existirem linhas de dados (sem validação só de cabeçalho isolado para este ficheiro);
- quando `workflow-state.md` declarar **`phase: review`**, `validation-report-template.md` com tabela de scripts preenchida, `Exit code` numérico por linha com script indicado e conclusão explícita `pass` ou `fail` (não apenas o marcador textual `pass \| fail` do modelo).

Para o **trail** em geral (**append-only**, decisões semânticas), o script cobre apenas a integridade estrutural mínima quando há dados; continuam obrigatórias revisão e julgamento de suficiência fora da automação:

Ainda exige revisão agentica ou humana:

- suficiência semântica da evidência;
- aderência entre decisão, fonte e conclusão;
- validação de usuário para confidence baixo;
- resolução real de blockers e contradições.
