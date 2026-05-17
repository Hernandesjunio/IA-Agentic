# review-sql

Revisar SQL/migrations no projeto alvo.

## Pré-condições

- `stack.md` define SQL Server (ou outro — seguir stack)
- database-agent ou techlead solicitou revisão

## Entrada

- Scripts `.sql`, EF migrations ou stored procedures alterados

## Checklist

- [ ] Índices para filtros/joins frequentes
- [ ] Sem `SELECT *` em hot paths
- [ ] Transações e isolamento adequados
- [ ] Compatível com `model-analysis` / ADRs

## Saída

- Findings em evidence
- Bloqueio formal se risco de produção → `blocker-declaration-template.md`
