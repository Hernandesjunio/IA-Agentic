# dependency-injection instructions

- Registrar serviços por assembly/module; evitar service locator.
- Lifetimes corretos: Singleton vs Scoped vs Transient.
- Interfaces para dependências externas (testabilidade).
- `IOptions<T>` para configuração tipada.
