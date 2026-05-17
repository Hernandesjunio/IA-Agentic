# azure-function-flow-template

```mermaid
flowchart TD
  Trigger[Trigger HTTP / timer / queue] --> Function[Azure Function handler]
  Function --> Config[Options + secrets provider]
  Function --> Idempotency[Idempotency / dedupe check]
  Idempotency --> UseCase[Application use case]
  UseCase --> Domain[Domain rules]
  UseCase --> Adapter[Infrastructure adapter]
  Adapter --> External[(Storage / DB / service bus / API)]
  UseCase --> Retry[Retry / timeout policy]
  Function --> Obs[Logs / metrics / traces]
  Function --> DLQ[Poison message / dead-letter path]
```
