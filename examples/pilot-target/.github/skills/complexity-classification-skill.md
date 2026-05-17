---
name: complexity-classification
description: 'Classificar complexidade 1–10 com rubrica, técnica CoVe/spike e registro no plano.'
---

# complexity-classification skill

Domínio: classificação objetiva de complexidade para entregas backend C#/.NET.

## Entradas

- Demanda do usuário, BMAD parcial, `stack.md` e riscos conhecidos.

## Saídas

- Registro no execution plan ou evidence com nota, faixa, técnica e confidence.

## Quando usar

- Na triagem inicial do `orchestrator-agent` quando a demanda for ampla, ambígua ou multi-etapa.
- Antes do `techlead-agent` decompor tarefas no execution plan.
- Pelo `architect-agent` quando a complexidade estimada for `7-10` ou exigir ADR/gate.

## Saída obrigatória

Registrar no execution plan ou evidence correspondente:

| Campo | Valor |
|-------|-------|
| Nota | 1-10 |
| Faixa | trivial / baixa / media / alta / critica |
| Técnica | simple / alternatives-review / CoVe / spike-blocker |
| Justificativa | Por eixo observável |
| Evidências | Arquivos, gates, stack, BMAD, ADRs, comandos |
| Riscos | Principais riscos técnicos |
| Confidence | High / Medium / Low |
| Blockers | Nenhum identificado com as evidências atuais ou lista |

## Rubrica 1-10

| Nota | Uso recomendado | Sinais obrigatórios ou predominantes |
|------|-----------------|--------------------------------------|
| 1 | Alteração trivial | Texto, comentário, log, constante ou nome; sem regra, fluxo, contrato, banco ou integração. |
| 2 | Correção localizada | Um método/classe, regra existente, causa clara, sem contrato público, teste unitário simples. |
| 3 | Bug simples com causa conhecida | Poucos arquivos, regressão simples, fluxo claro, sem arquitetura ou integração crítica. |
| 4 | Alteração funcional pequena | Nova regra limitada, endpoint/DTO/validator/service existente, contrato pequeno, testes unitários. |
| 5 | Funcionalidade backend moderada | Novo endpoint/CRUD/DTO/entidade simples, persistência básica, arquitetura existente seguida. |
| 6 | Funcionalidade multi-camada | API/Function/Worker + service + repository, domínio não trivial, banco/contrato e testes amplos. |
| 7 | Integração externa ou assíncrona | REST/gRPC/Service Bus/Event Hub/storage externo, retry, timeout, idempotência, mocks/stubs. |
| 8 | Segurança ou consistência distribuída | OAuth2/JWT/HMAC/mTLS, roles/scopes/claims, dados sensíveis, auditoria, compensação simples. |
| 9 | Mudança arquitetural complexa | ADR, boundary de domínio, Outbox/SAGA/Process Manager, refatoração relevante, alto risco. |
| 10 | Mudança crítica/transversal/plataforma | Múltiplos sistemas/repos, segurança crítica, escala/performance crítica, migração/rollback, múltiplas aprovações. |

## Eixos obrigatórios

- Tipo de alteração.
- Escopo de impacto.
- Regra de negócio.
- Integrações.
- Dados e persistência.
- Arquitetura e padrões.
- Segurança.
- Testes necessários.
- Observabilidade e operação.
- Incerteza.

## Regras de ajuste

- Incerteza alta aumenta de 1 a 2 pontos quando houver requisito incompleto, bug sem causa conhecida, contrato externo desconhecido, regra ambígua, falta de testes, documentação contraditória ou dependência de validação humana.
- Pisos mínimos: CRUD simples com persistência ou contrato novo = 5; nova API com persistência = 5; Azure Function com integração = 7; worker com mensageria = 7; OAuth2/JWT/HMAC = 8; SAGA/Outbox/Process Manager = 9; mudança multi-serviço = 9; mudança crítica de plataforma = 10.
- Não escalar por termos técnicos isolados. Padrões só elevam nota quando forem necessários para resolver a demanda ou mudarem estrutura, boundary ou risco.
- `Confidence: Low` exige pergunta aberta, premissa crítica, spike ou blocker.
- `Blockers: Nenhum` deve ser escrito como `Nenhum identificado com as evidências atuais`.

## Técnica por faixa

- `1-3`: fluxo simples; registrar justificativa curta e validação básica.
- `4-6`: decomposição normal com CoVe leve: requisitos, premissas, aceite, testes e evidence.
- `7-8`: comparar alternativas, registrar decisão e fazer self-consistency por marco relevante.
- `9-10`: bloquear para refinamento, spike técnico ou decisão arquitetural antes de implementar.

## Evidence esperada

- Trecho do execution plan ou evidence com a tabela de classificação preenchida.

## Critério de parada

Não aprovar gate se a nota, técnica, evidence, confidence ou blockers estiverem ausentes para entregas com complexidade `4+`.
