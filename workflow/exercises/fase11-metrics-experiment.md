# Exercício Fase 11 — métricas e experimentos A–E

## Objetivo

Medir a esteira no projeto alvo conforme `workflow/workflow/11-quality-criteria.md`.

## Passos

1. Concluir ou usar entrega existente (ex.: `examples/pilot-target/`).
2. Ler protocolos em `workflow/experiments/experiment-a-gates.md` … `experiment-e-definition-of-done.md`.
3. Executar na raiz do alvo:

```bash
# do repo IA-Agentic
bash workflow/scripts/collect-workflow-metrics.sh examples/pilot-target
```

4. Abrir `examples/pilot-target/.github/metrics/workflow-metrics-report.md`.
5. Preencher campos **manual** (Exp. D: clareza handoff 1–5; baseline se houver).
6. Registrar evidence: copiar resumo para `evidence/validation-report-template.md`.

## Critério de sucesso

- Experimento **E** = `DONE` (7/7) ou `PARTIAL` (≥5/7) com gaps documentados.
- Métricas A–C com ✓ nas metas quantitativas do piloto.

## Referências

- `docs/Fase11.md`
- `workflow/templates/metrics/workflow-metrics-report.md.template`
