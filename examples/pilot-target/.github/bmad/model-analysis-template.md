# Model analysis — piloto

## Entidades

| Entidade | Atributos principais |
|----------|----------------------|
| Customer | Id, Name, Document (CNPJ), Email, IsActive, CreatedAt, UpdatedAt |

## Relacionamentos

- Customer 1:N AuditEntry (opcional fase 2 — fora do escopo piloto mínimo)

## Regras de domínio

- Document (CNPJ) único entre clientes ativos
- Email obrigatório e formato válido
- Soft delete: `IsActive = false`, não remover registro

## Eventos

- CustomerCreated
- CustomerUpdated
- CustomerDeactivated

## Questões em aberto

- Autenticação: adiada (ver `unresolved-questions.md` UQ-001)
