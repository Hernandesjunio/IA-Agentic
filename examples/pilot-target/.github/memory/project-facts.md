# Project facts (ground truth)

Somente fatos **verificados** (código, docs, usuário, evidence).

| Fato | Fonte | Verificado em |
|------|-------|---------------|
| Stack: .NET 8 Minimal API + SQL Server + Dapper | `stack.md` (status: defined) | 2026-05-17 |
| Piloto persiste em SQLite (`pilot-customers.db`) | `appsettings.json`, build | 2026-05-17 |
| Gates architect e techlead APPROVED | `gates/*.md` | 2026-05-17 |
| API expõe `/api/customers` CRUD + `/health` | `Program.cs`, CustomersApiTests | 2026-05-17 |
| 8 testes unitários/integração passando | `dotnet test` output | 2026-05-17 |
| CNPJ: 14 dígitos após normalização | CnpjValidatorTests | 2026-05-17 |
| Duplicata documento ativo → HTTP 409 | CustomersApiTests | 2026-05-17 |
| Auth OAuth fora de escopo v1 | UQ-001 | 2026-05-17 |
