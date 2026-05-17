# review-pr

Revisar alterações de código (PR ou diff) no projeto alvo.

## Pré-condições

- Código entregue por backend-developer-agent
- Gates architect/techlead já APPROVED (revisão não substitui gates)

## Entrada

- Referência PR ou lista de arquivos
- `stack.md`, `project-facts.md`

## Checklist

- [ ] Alinhado ao escopo da tarefa em `task-memory.md`
- [ ] Sem violação de camadas, boundaries ou direção de dependência aprovada
- [ ] SOLID aplicado onde reduz acoplamento real; sem abstrações artificiais
- [ ] Testes presentes e passando
- [ ] Contratos públicos, DTOs, ProblemDetails e OpenAPI coerentes com stack
- [ ] Sem secrets hardcoded
- [ ] Riscos OWASP/API e autorização revisados quando houver rota pública
- [ ] Logging/observabilidade conforme instructions
- [ ] Sem violação de decisões em `decision-memory.md`

## Saída

- Relatório em `evidence/validation-report-template.md`
- Se crítico: recomendar `BLOCKED` ou novo ciclo architect — **não** merge silencioso

## Negative validation

Tentar invalidar hipótese “está correto”: listar cenários que quebrariam a mudança.
