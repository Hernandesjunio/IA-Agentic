# Architecture plan

## Contexto

## Componentes

## Camadas e boundaries

| Camada | Responsabilidade | Dependências permitidas |
|--------|------------------|-------------------------|
| Domain | Regras e invariantes de negócio | Nenhuma dependência de infraestrutura |
| Application | Casos de uso, DTOs internos, portas/interfaces | Domain |
| Infrastructure | Persistência, integrações, providers externos | Application/Domain abstractions |
| API/Functions/Worker | Entrada, contratos, auth, observabilidade | Application |

## SOLID / Clean Architecture

- Dependências apontam para dentro; domínio não depende de infraestrutura.
- SRP: handlers/services não misturam transporte, domínio e persistência.
- DIP: integrações externas e repositórios entram por abstrações.
- Contratos externos usam DTOs separados do domínio quando houver risco de acoplamento.
- Testes cobrem domínio, aplicação e bordas relevantes.

## Integrações

## Segurança

## Resiliência

## ADRs propostos

## Riscos arquiteturais

## Definition of done (mínimo)

- [ ] Componentes e boundaries descritos de forma que guiem implementação e testes
- [ ] Direção de dependências está coerente com Clean Architecture (domínio não depende de infraestrutura)
- [ ] Integrações externas e contratos estão explicitados (o suficiente para planejamento)
- [ ] Segurança e resiliência têm decisões/mitigações mínimas (ou decisão explícita de adiar, com risco aceito)
- [ ] Riscos arquiteturais principais registrados com mitigação/monitoramento
