# Model analysis

## Entidades

- HealthStatus: representa o estado (ok/degraded/down).

## Relacionamentos

- HealthStatus não depende de infraestrutura.

## Regras de domínio

- `status` é um de: ok | degraded | down.

## Eventos

- Nenhum evento de domínio (apenas leitura).

## Questões em aberto

- Bloqueante? não. Timestamp deve ser UTC.
