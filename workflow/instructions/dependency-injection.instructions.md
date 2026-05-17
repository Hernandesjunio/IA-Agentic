---
description: 'Injeção de dependências, lifetimes e interfaces para testabilidade.'
applyTo: '**/*.cs'
---

# dependency-injection instructions

- Registrar serviços por assembly/module; evitar service locator.
- Lifetimes corretos: Singleton vs Scoped vs Transient.
- Interfaces para dependências externas (testabilidade).
- `IOptions<T>` para configuração tipada.
- Aplicar DIP: camadas internas dependem de abstrações, não de implementações de infraestrutura.
- Validar options no startup quando configuração é obrigatória para rodar.
- Não injetar `IServiceProvider` em services de domínio/aplicação para resolver dependências dinamicamente.
- Repositórios, HTTP clients, filas, storage e relógio devem ter contratos testáveis quando afetarem regra ou fluxo.
