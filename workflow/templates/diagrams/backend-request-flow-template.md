# backend-request-flow-template

```mermaid
flowchart TD
  Client[Client] --> Api[Endpoint / Controller]
  Api --> Auth[AuthN/AuthZ]
  Auth --> Validation[Input validation]
  Validation --> UseCase[Application use case]
  UseCase --> Domain[Domain invariants]
  UseCase --> Repo[Repository interface]
  Repo --> Db[(Database)]
  UseCase --> Result[Result / error mapping]
  Result --> Problem[ProblemDetails or response DTO]
  Problem --> Client
  Api --> Telemetry[Structured logs + correlation]
```
