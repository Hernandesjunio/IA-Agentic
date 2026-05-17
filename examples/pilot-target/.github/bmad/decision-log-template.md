# Decision log

| Data | Decisão | Alternativas | Motivo |
|------|---------|--------------|--------|
| 2026-05-17 | Minimal API + camadas | Monólito único arquivo | Alinhado stack .NET 8 |
| 2026-05-17 | Dapper | EF Core | Performance e stack definida |
| 2026-05-17 | Soft delete | Hard delete | Auditoria e critério de aceite |
| 2026-05-17 | Auth adiada | JWT imediato | Fora de escopo brief; UQ-001 |
