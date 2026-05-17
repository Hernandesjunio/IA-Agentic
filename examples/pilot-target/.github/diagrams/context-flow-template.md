# context-flow-template

```mermaid
flowchart TD
  User[Usuário / consumidor] --> Entry[API / Function / Worker]
  Entry --> App[Application use case]
  App --> Domain[Domain rules]
  App --> Port[Port / interface]
  Port --> Infra[Infrastructure adapter]
  Infra --> Data[(Banco / serviço externo)]
  Entry --> Obs[Logs / metrics / traces]
```
