# Plano de melhoria e checklist de validacao do workflow

Status: planejado  
Escopo: auditoria das fases `docs/Fase01.md` a `docs/Fase11.md` contra `workflow/`  
Objetivo deste arquivo: orientar o proximo passo de ajustes, sem alterar ainda os arquivos operacionais do workflow.

## 1. Metodo de auditoria

- Foram considerados os documentos de fase em `docs/`, os requisitos em `docs/REQUIREMENTS.md`, o prompt-base em `docs/Prompt.md` e a estrutura real de `workflow/`.
- Os itens abaixo distinguem evidencia observada de sugestao. Quando a conclusao depende de execucao futura, ela esta marcada como validacao pendente.
- A segunda verificacao anti-alucinacao foi feita contra arquivos reais, especialmente `self-consistency-check.prompt.md`, `validation-history.md.template`, scripts de validacao, catalogo, handoff, exercicio piloto e templates BMAD/diagramas.
- As referencias externas do `awesome-copilot` foram usadas como lente de qualidade, nao como fonte para afirmar comportamento inexistente no repo. Itens consultados: `audit-integrity`, `agent-governance`, `create-implementation-plan`, `acquire-codebase-knowledge`, `breakdown-test`, `dotnet-architecture-good-practices.instructions.md`, `agent-safety.instructions.md`, `aspnet-rest-apis.instructions.md`, `code-review-generic.instructions.md` e `github-actions-ci-cd-best-practices.instructions.md`.
- A proposta de criar uma etapa de avaliacao de complexidade foi avaliada contra artefatos existentes: `decompose-atomic-tasks.prompt.md`, `self-consistency-check.prompt.md`, `08-blocker-and-escalation-policy.md`, `techlead-agent.md` e `execution-plan-template.md`.

## 2. Cobertura por fase

| Fase | Resultado da aplicacao em `workflow/` | Ajuste necessario |
|---|---|---|
| Fase 01 - Fundamento documental | As politicas `workflow/workflow/00` a `13` existem. | Verificar consistencia interna entre catalogo, gates, handoff e validacao automatizada. |
| Fase 02 - BMAD | Os cinco templates BMAD existem. | Enriquecer `architecture-plan-template.md` e `execution-plan-template.md` com criterios verificaveis, SOLID e Clean Architecture. |
| Fase 03 - Agentes core | Os agentes core existem. | Divergencia do exercicio piloto sobre handoff foi corrigida nesta rodada; manter alinhamento com `validation-history.md`. |
| Fase 04 - Anti-alucinacao | Politicas, prompts e templates existem. | Fortalecer scripts para validar evidence real, nao apenas existencia de pasta. |
| Fase 05 - Memoria persistente | Templates e scripts existem. | Unificar o contrato de `validation-history.md` entre prompt, template, scripts e metricas. |
| Fase 06 - Validacao e scripts | Scripts existem em `.sh` e `.ps1`. | `validate-solution` deve incluir memory/evidence ou ser renomeado para refletir escopo real; complexidade deve indicar quais validacoes sao obrigatorias. |
| Fase 07 - Handoff | Protocolo e prompt existem. | Formalizar fonte canonica do resultado de self-consistency, checar sempre o ultimo handoff e bloquear requisitos ambiguos. |
| Fase 08 - Prompts | Prompts esperados existem. | Separar validacoes manuais/agenticas de validacoes realmente automatizadas e adicionar verificacao de entendimento antes de decompor. |
| Fase 09 - Skills | 10 skills existem. | Padronizar profundidade, checklist, pre-condicoes e evidence esperada por skill. |
| Fase 10 - Instructions | 10 instructions existem. | Adicionar orientacao explicita para SOLID, Clean Architecture, CodeQL/CI e agent safety. |
| Fase 11 - Roadmap e qualidade | Experimentos, scripts e template de metricas existem. | Alinhar metricas aos mesmos formatos usados por memory, scripts e prompts. |

## 3. Problemas priorizados

### P0 - Contrato inconsistente de self-consistency

Evidencia:
- Antes da rodada de correção, `workflow/prompts/self-consistency-check.prompt.md` pedia bloco YAML com `consistency-check: pass | fail`.
- `workflow/templates/memory/validation-history.md.template` define tabela com `Tipo` e `Resultado`.
- Antes da rodada de correção, `workflow/scripts/check-memory-consistency.sh` procurava `consistency-check: pass`.
- `workflow/scripts/collect-workflow-metrics.sh` calcula taxa com linhas de tabela `| self-consistency | pass |`.

Justificativa tecnica: handoff, memory e metricas medem o mesmo gate com formatos diferentes. Isso permite falso negativo em `check-memory-consistency` ou metrica zerada mesmo quando o template foi seguido.

Sugestao de ajuste:
- Definir um unico formato canonico para `validation-history.md`.
- Atualizar `self-consistency-check.prompt.md`, `validation-history.md.template`, `check-memory-consistency.*`, `collect-workflow-metrics.*`, `03-handoff-protocol.md`, `00-agentic-workflow-overview.md` e exercicios.
- O script deve validar o ultimo evento de self-consistency, nao apenas qualquer ocorrencia historica de `pass`.

Checklist:
- [ ] Escolher formato canonico.
- [ ] Atualizar prompt.
- [ ] Atualizar template.
- [ ] Atualizar scripts `.sh` e `.ps1`.
- [ ] Atualizar metricas Fase 11.
- [ ] Atualizar exercicios e politicas que citam o campo.

### P0 - Validacao de evidence fraca

Evidencia:
- `workflow/scripts/check-evidence-trail.sh` valida somente se `.github/evidence/` existe.
- `workflow/workflow/05-evidence-trail-policy.md` e `workflow/prompts/validate-evidence-trail.prompt.md` exigem comandos, fontes, resultados, confidence score e bloqueios quando aplicavel.

Justificativa tecnica: o script pode aprovar um projeto sem trilha de evidencia util. Isso enfraquece Fase 04, Fase 06 e o modelo anti-alucinacao.

Sugestao de ajuste:
- Implementar criterios objetivos minimos: existencia de arquivos preenchidos, command reports com comando/exit code, source-map quando houver analise, confidence score quando houver inferencia e blocker declaration quando houver impedimento.
- Documentar claramente o que e validado por script e o que ainda exige revisao agentica.

Checklist:
- [ ] Definir campos obrigatorios por tipo de evidence.
- [ ] Atualizar templates de evidence.
- [ ] Atualizar `check-evidence-trail.sh`.
- [ ] Atualizar `check-evidence-trail.ps1`.
- [ ] Atualizar `validate-evidence-trail.prompt.md`.
- [ ] Registrar limitacoes na `06-validation-policy.md`.

### P1 - `validate-solution` tem nome mais amplo que sua validacao real

Evidencia:
- `workflow/scripts/validate-solution.sh` executa apenas `check-stack-defined.sh` e `check-approval-gates.sh`.
- O script nao chama `check-memory-consistency.*`, `check-evidence-trail.*`, `run-tests.*` ou `check-format.*`.

Justificativa tecnica: o nome sugere validacao completa de solucao, mas o comportamento valida apenas stack e gates. Isso pode gerar relatorios Fase 11 enganosos.

Sugestao de ajuste:
- Ou renomear para `validate-gates-and-stack`, ou ampliar para validar stack, gates, memory, evidence, testes e formatacao conforme fase/stack.

Checklist:
- [ ] Decidir se o script sera renomeado ou ampliado.
- [ ] Ajustar referencias em `06-validation-policy.md`, `Fase06.md`, `Fase11.md`, exercicios e metricas.
- [ ] Manter paridade `.sh` e `.ps1`.

### P1 - Catalogo obrigatorio desalinhado com requisitos e fases

Evidencia:
- `workflow/workflow/10-document-catalog.md` marca como obrigatorios apenas `orchestrator`, `architect`, `techlead`, `bootstrap` e `self-consistency` no nucleo.
- `docs/REQUIREMENTS.md` e `docs/Fase03.md` tratam PO, backend developer e memory como parte do fluxo core.
- `docs/Fase08.md` trata todos os prompts como estrutura concluida.

Justificativa tecnica: um agente que siga apenas o catalogo pode considerar opcionais artefatos que as fases tratam como centrais.

Sugestao de ajuste:
- Separar categorias: nucleo minimo de bootstrap, nucleo BMAD, nucleo de implementacao, opcionais por especialidade.
- Corrigir mascara `prompts/*.md` para `prompts/*.prompt.md`.

Checklist:
- [ ] Reclassificar agentes core.
- [ ] Reclassificar prompts por etapa.
- [ ] Reclassificar skills/instructions obrigatorias por workload.
- [ ] Atualizar `workflow/README.md` e `AGENTS.md` se houver mudanca de orientacao.

### P1 - Exercicios e handoff divergem sobre o campo de consistencia

Evidencia:
- Antes da rodada de correção, `workflow/exercises/fase03-pilot-walkthrough.md` exigia `consistency-check: pass` em `workflow-state.md`.
- `workflow/templates/workflow-state.md.template` usa `consistency_check: pending`.
- `workflow/workflow/03-handoff-protocol.md` diz que o resultado vai para `validation-history.md`.

Justificativa tecnica: a trilha de treinamento ensina um campo e arquivo diferentes da politica principal.

Sugestao de ajuste:
- Tornar `validation-history.md` a fonte canonica e deixar `workflow-state.md` apenas com ponteiro/status resumido, ou documentar duplicacao com regra de precedencia.

Checklist:
- [ ] Corrigir criterio de sucesso do exercicio Fase 03.
- [ ] Atualizar template de `workflow-state.md` conforme decisao canonica.
- [ ] Atualizar `03-handoff-protocol.md` e `13-workflow-diagram.md`.

### P1 - SOLID e Clean Architecture nao estao explicitamente codificados

Evidencia:
- Busca em `workflow/` por `SOLID`, `Clean Architecture`, `CleanArchitecture`, `DDD`, `Onion`, `CQRS`, `MediatR` nao encontrou ocorrencias.
- `workflow/templates/bmad/architecture-plan-template.md` contem somente secoes vazias.

Justificativa tecnica: o workflow pede boa arquitetura, mas nao guia explicitamente camadas, direcao de dependencia, boundaries, SRP/DIP, testes por camada, DTOs, dominio e infraestrutura.

Sugestao de ajuste:
- Adicionar criterios a `architecture-plan-template.md`, `backend-api.instructions.md`, `dependency-injection.instructions.md`, `testing.instructions.md`, `review-pr.prompt.md`, `architect-agent.md`, `techlead-agent.md` e `backend-developer-agent.md`.
- Criar ou enriquecer uma instruction de arquitetura .NET baseada nos principios verificados em `dotnet-architecture-good-practices.instructions.md`.

Checklist:
- [ ] Definir camadas permitidas: Domain, Application, Infrastructure, API/Functions/Worker.
- [ ] Definir regra de dependencia: outer layers dependem de abstractions/application/domain; dominio nao depende de infraestrutura.
- [ ] Definir checklist SOLID por gate architect/techlead/reviewer.
- [ ] Definir testes por camada e naming esperado.
- [ ] Atualizar templates BMAD para capturar decisoes de arquitetura.

### P1 - Falta uma etapa explicita de avaliacao de complexidade e verificacao de entendimento

Evidencia:
- `workflow/prompts/decompose-atomic-tasks.prompt.md` ja exige tarefa atomica, criterio testavel e negative validation, mas nao classifica complexidade nem define quando aprofundar raciocinio.
- `workflow/prompts/self-consistency-check.prompt.md` valida coerencia entre stack, gates, memory, evidence e task-memory, mas nao verifica explicitamente se requisitos, ambiguidades e premissas foram compreendidos antes da decomposicao.
- `workflow/workflow/08-blocker-and-escalation-policy.md` ja permite blocker por ambiguidade e falta de evidence, mas nao declara requisitos mal refinados como bloqueio obrigatorio antes da implementacao.
- `workflow/agents/techlead-agent.md` e `workflow/templates/bmad/execution-plan-template.md` tratam decomposicao e plano, mas nao possuem campo de nota de complexidade, justificativa, tecnica de verificacao ou criterio de escalacao.

Avaliacao da proposta:
- Nota de complexidade de 1 a 10 e tecnicamente util para calibrar esforco, desde que exista rubrica objetiva. Sem rubrica, vira opiniao subjetiva e pode criar falsa precisao.
- Reduzir profundidade em tarefas simples e valido para throughput, mas nao deve pular hard stops existentes: stack definida, gates aplicaveis, evidence minima e self-consistency.
- Tree of Thought deve ser adaptado como "analise de alternativas" visivel e limitada, nao como cadeia longa irrestrita. Para complexidade alta, comparar opcoes, riscos e criterios de escolha e registrar a decisao no BMAD/ADR.
- Self-consistency por etapa da decomposicao e coerente com o fluxo atual, mas precisa ser conectado ao formato canonico de `validation-history.md` para nao ampliar a divergencia ja identificada.
- Chain of Verification (CoVe) e aplicavel como checklist de verificacao de entendimento: fatos conhecidos, premissas, perguntas abertas, evidence, criterios de aceite, testes e bloqueios.
- Requisitos mal refinados devem ser bloqueantes quando impedirem criterio de aceite testavel, decisao arquitetural, modelagem de dados, seguranca, integracao externa ou DoD.
- A rubrica proposta e adequada para backend C#/.NET porque usa sinais observaveis: tipo de alteracao, impacto, negocio, integracao, dados, arquitetura, seguranca, testes, operacao e incerteza.
- Critica construtiva: notas 2 e 3 podem se sobrepor. A distincao deve ser: nota 2 para correcao local sem investigacao; nota 3 para bug funcional com causa conhecida e regressao simples.
- Critica construtiva: os pisos minimos sao uteis, mas devem ser aplicados depois da evidencia. Exemplo: `CRUD simples: minimo 5` so deve valer quando houver persistencia/contrato real; um ajuste em CRUD existente pode ficar abaixo.
- Critica construtiva: `Clean Architecture`, `Repository`, `Service`, `DTO` e `DI` nao devem aumentar nota por presenca nominal. Aumentam apenas quando exigem decisao, refatoracao, boundary ou mudanca estrutural.
- Critica construtiva: `Confidence: Low` nao deve coexistir com `Blockers: Nenhum` sem justificativa; baixa confianca normalmente exige pergunta aberta, spike ou blocker.

Sugestao de ajuste:
- Criar uma etapa "complexity assessment" no fluxo do techlead antes de `decompose-atomic-tasks.prompt.md`.
- Registrar no `execution-plan-template.md`: `complexity_score`, justificativa, fatores de risco, tecnica aplicada (`simple`, `alternatives-review`, `CoVe`, `spike/blocker`) e resultado da verificacao.
- Definir faixas: 1-3 fluxo simples; 4-6 decomposicao normal com CoVe leve; 7-8 alternativas + self-consistency por marco; 9-10 bloquear para refinamento, spike tecnico ou decisao arquitetural antes de implementar.
- Atualizar blocker policy para tornar requisito mal refinado bloqueante quando nao houver criterio de pronto testavel ou evidence suficiente.
- Transformar a rubrica em `workflow/skills/complexity-classification-skill.md` no proximo passo. Tecnicamente e melhor como skill do que como agente, porque e uma capacidade reutilizavel pelo `orchestrator-agent`, `architect-agent` e `techlead-agent`, sem dono exclusivo de fluxo.

Rubrica refinada a aplicar:

| Nota | Uso recomendado | Sinais obrigatorios ou predominantes |
|---|---|---|
| 1 | Alteracao trivial | Texto, comentario, log, constante ou nome; sem regra, fluxo, contrato, banco ou integracao. |
| 2 | Correcao localizada | Um metodo/classe, regra existente, causa clara, sem contrato publico, teste unitario simples. |
| 3 | Bug simples com causa conhecida | Poucos arquivos, regressao simples, fluxo claro, sem arquitetura ou integracao critica. |
| 4 | Alteracao funcional pequena | Nova regra limitada, endpoint/DTO/validator/service existente, contrato pequeno, testes unitarios. |
| 5 | Funcionalidade backend moderada | Novo endpoint/CRUD/DTO/entidade simples, persistencia basica, arquitetura existente seguida. |
| 6 | Funcionalidade multi-camada | API/Function/Worker + service + repository, dominio nao trivial, banco/contrato e testes amplos. |
| 7 | Integracao externa ou assincrona | REST/gRPC/Service Bus/Event Hub/storage externo, retry, timeout, idempotencia, mocks/stubs. |
| 8 | Seguranca ou consistencia distribuida | OAuth2/JWT/HMAC/mTLS, roles/scopes/claims, dados sensiveis, auditoria, compensacao simples. |
| 9 | Mudanca arquitetural complexa | ADR, boundary de dominio, Outbox/SAGA/Process Manager, refatoracao relevante, alto risco. |
| 10 | Mudanca critica/transversal/plataforma | Multiplos sistemas/repos, seguranca critica, escala/performance critica, migracao/rollback, multiplas aprovacoes. |

Eixos obrigatorios da avaliacao:

- Tipo de alteracao.
- Escopo de impacto.
- Regra de negocio.
- Integracoes.
- Dados e persistencia.
- Arquitetura e padroes.
- Seguranca.
- Testes necessarios.
- Observabilidade e operacao.
- Incerteza.

Regras de ajuste:

- Incerteza alta aumenta de 1 a 2 pontos quando houver requisito incompleto, bug sem causa conhecida, contrato externo desconhecido, regra ambigua, falta de testes, documentacao contraditoria ou dependencia de validacao humana.
- Pisos minimos: CRUD simples com persistencia ou contrato novo = 5; nova API com persistencia = 5; Azure Function com integracao = 7; worker com mensageria = 7; OAuth2/JWT/HMAC = 8; SAGA/Outbox/Process Manager = 9; mudanca multi-servico = 9; mudanca critica de plataforma = 10.
- Nao escalar por termos tecnicos isolados. Padroes so elevam nota quando forem necessarios para resolver a demanda ou mudarem estrutura, boundary ou risco.
- `Confidence: Low` exige ao menos uma pergunta aberta, premissa critica, spike ou blocker. `Blockers: Nenhum` deve ser escrito como `Nenhum identificado com as evidencias atuais`.
- A saida da classificacao deve ser gravada no plano de execucao ou evidence com: nota, faixa (`trivial`, `baixa`, `media`, `alta`, `critica`), justificativa por eixo, evidencias, fatores que aumentaram/reduziram, riscos, confidence e blockers.

Checklist:
- [ ] Definir rubrica objetiva para nota 1-10.
- [ ] Criar `workflow/skills/complexity-classification-skill.md` com a rubrica refinada, gatilhos de uso e formato de saida.
- [ ] Adicionar campo de complexidade em `execution-plan-template.md`.
- [ ] Atualizar `techlead-agent.md` para calcular complexidade antes de aprovar desenvolvimento.
- [ ] Atualizar `orchestrator-agent.md` para usar a classificacao como triagem inicial quando a demanda chegar ambigua ou ampla.
- [ ] Atualizar `architect-agent.md` para revisar complexidade 7-10 antes de ADR/gate.
- [ ] Atualizar `decompose-atomic-tasks.prompt.md` para variar rigor conforme complexidade.
- [ ] Atualizar `self-consistency-check.prompt.md` para verificar entendimento, premissas e bloqueios antes do handoff.
- [ ] Atualizar `08-blocker-and-escalation-policy.md` para bloquear requisitos mal refinados.
- [ ] Atualizar `09-approval-gates-policy.md` para impedir `APPROVED` quando complexidade alta nao tiver validacao suficiente.
- [ ] Registrar evidence da tecnica usada em `validation-history.md` ou evidence correspondente.
- [ ] Atualizar `AGENTS.md` apos criar a skill, com patch minimo e referencia ao novo arquivo.

### P2 - Scripts de teste e formatacao podem passar sem validar

Evidencia:
- `workflow/scripts/run-tests.sh` retorna sucesso mesmo quando `dotnet` nao existe.
- `workflow/scripts/check-format.sh` retorna sucesso com `SKIP` quando `dotnet format` nao esta disponivel.

Justificativa tecnica: gates automatizados podem ficar verdes sem executar validacao real.

Sugestao de ajuste:
- Falhar por padrao quando a toolchain definida no `stack.md` nao estiver disponivel.
- Permitir skip apenas com flag explicita e evidence do motivo.

Checklist:
- [ ] Atualizar scripts `.sh`.
- [ ] Verificar comportamento equivalente nos scripts `.ps1`.
- [ ] Atualizar `06-validation-policy.md`.
- [ ] Atualizar evidence esperada em `command-execution-report-template.md`.

### P2 - Diagramas template ainda sao placeholders

Evidencia:
- `workflow/templates/diagrams/context-flow-template.md` e `backend-request-flow-template.md` usam apenas `A[TODO]`.

Justificativa tecnica: Fase 10 e Fase 11 tratam diagramas como apoio operacional, mas os templates nao guiam arquitetura nem fluxo de entrega.

Sugestao de ajuste:
- Substituir placeholders por esqueletos minimos: request flow API, boundary de contexto, Azure Function trigger, handoff entre agentes.

Checklist:
- [ ] Atualizar diagramas com nos obrigatorios e pontos de extensao.
- [ ] Validar Mermaid.
- [ ] Referenciar nos prompts de arquitetura e handoff.

### P2 - Skills e agentes opcionais variam em profundidade

Evidencia:
- Algumas skills possuem apenas referencias curtas, enquanto `backend-api-skill.md` e instructions sao mais praticas.
- Agentes `reviewer`, `security`, `database`, `test` e `devops` nao possuem o mesmo nivel de pre-condicoes, saidas verificaveis e evidence esperada que agentes core.

Justificativa tecnica: a Fase 09 espera skills alinhadas a prompts/instructions; sem estrutura minima, agentes podem produzir saidas inconsistentes.

Sugestao de ajuste:
- Padronizar cada skill e agente com: quando usar, entradas, saidas, checklist, evidence, scripts relacionados, criterio de parada e handoff.

Checklist:
- [ ] Criar template interno para skills.
- [ ] Criar template interno para agentes.
- [ ] Atualizar agentes opcionais.
- [ ] Atualizar `02-agent-routing-policy.md` com disparadores dos agentes opcionais.

### P2 - Lacunas de agent safety, CodeQL e CI/CD

Evidencia:
- `workflow/` ja possui gates, security instruction e devops agent, mas nao ha politica dedicada de agent safety, CodeQL ou GitHub Actions best practices.
- A referencia externa `agent-safety.instructions.md` enfatiza fail-closed, least privilege, allowlist, audit trail e governanca por politica.

Justificativa tecnica: o motor e agentic e usa varias funcoes de validacao; a seguranca do proprio fluxo de agentes deve ser explicita, nao apenas implicita.

Sugestao de ajuste:
- Adicionar controles de agent safety em `07-anti-hallucination-policy.md`, `08-blocker-and-escalation-policy.md`, `security.instructions.md`, `devops-agent.md` e `11-quality-criteria.md`.
- Se CodeQL/GitHub Actions forem padrao do alvo, incluir checklist em devops/security/CI.

Checklist:
- [ ] Definir fail-closed para validacoes ambiguas.
- [ ] Definir allowlist de operacoes por agente quando aplicavel.
- [ ] Definir registro append-only de audit/evidence.
- [ ] Adicionar CodeQL/SAST como item condicional de stack.
- [ ] Adicionar CI/CD minimo: build, test, format, security scan, artifacts/evidence.

## 4. Checklist de execucao por arquivo

Use este checklist no proximo passo. Cada arquivo deve ser revisado para confirmar: responsabilidade unica, entradas, saidas, pre-condicoes, criterios verificaveis, SOLID/Clean Architecture quando aplicavel, evidence e ausencia de ambiguidades.

### Politicas `workflow/workflow/`

- [ ] `workflow/workflow/00-agentic-workflow-overview.md` - alinhar gates e fonte canonica de self-consistency.
- [ ] `workflow/workflow/01-bmad-lifecycle.md` - garantir BMAD como obrigatorio condicional com criterios por etapa.
- [ ] `workflow/workflow/02-agent-routing-policy.md` - adicionar disparadores dos agentes opcionais.
- [ ] `workflow/workflow/03-handoff-protocol.md` - unificar formato e local de self-consistency.
- [ ] `workflow/workflow/04-memory-policy.md` - alinhar templates/scripts de memory.
- [ ] `workflow/workflow/05-evidence-trail-policy.md` - tornar evidence verificavel por script.
- [ ] `workflow/workflow/06-validation-policy.md` - documentar exatamente o que cada script valida.
- [ ] `workflow/workflow/07-anti-hallucination-policy.md` - adicionar audit integrity e agent safety.
- [ ] `workflow/workflow/08-blocker-and-escalation-policy.md` - aplicar fail-closed quando houver ambiguidade e tornar requisitos mal refinados bloqueantes.
- [ ] `workflow/workflow/09-approval-gates-policy.md` - incluir criterios SOLID/Clean Architecture/testabilidade e complexidade validada.
- [ ] `workflow/workflow/10-document-catalog.md` - recategorizar obrigatorios/opcionais e corrigir mascaras.
- [ ] `workflow/workflow/11-quality-criteria.md` - incluir metricas de arquitetura, testes, CI, seguranca e complexidade.
- [ ] `workflow/workflow/12-risks-tradeoffs.md` - registrar riscos de scripts fracos, metricas divergentes e agent safety.
- [ ] `workflow/workflow/13-workflow-diagram.md` - refletir handoff canonico e validacoes reais.

### Agentes

- [ ] `workflow/agents/README.md` - atualizar mapa de agentes e obrigatoriedade por fase.
- [ ] `workflow/agents/orchestrator-agent.md` - reforcar bootstrap, classificacao de complexidade inicial e hard stops.
- [ ] `workflow/agents/po-agent.md` - garantir linguagem ubiqua, requisitos testaveis e bloqueio de ambiguidade critica.
- [ ] `workflow/agents/architect-agent.md` - inserir SOLID, Clean Architecture, boundaries, ADRs e revisar complexidade arquitetural 7-10.
- [ ] `workflow/agents/techlead-agent.md` - exigir plano executavel, nota de complexidade, CoVe quando necessario, testes, observabilidade e evidence.
- [ ] `workflow/agents/backend-developer-agent.md` - exigir implementacao por camadas e dependencia invertida.
- [ ] `workflow/agents/memory-agent.md` - alinhar contrato unico de memory.
- [ ] `workflow/agents/reviewer-agent.md` - usar prioridades de code review e arquitetura.
- [ ] `workflow/agents/security-agent.md` - incluir OWASP/API, secrets, CodeQL/SAST condicional.
- [ ] `workflow/agents/database-agent.md` - definir evidence SQL e criterios de performance.
- [ ] `workflow/agents/test-agent.md` - exigir estrategia, cobertura, tipos de teste e quality gates.
- [ ] `workflow/agents/devops-agent.md` - detalhar CI/CD minimo e coleta de evidence.

### Prompts

- [ ] `workflow/prompts/bootstrap-target-project.prompt.md` - confirmar copia de templates, scripts, prompts e instructions.
- [ ] `workflow/prompts/self-consistency-check.prompt.md` - alinhar formato canonico e verificar entendimento, premissas e bloqueios.
- [ ] `workflow/prompts/create-bmad-plan.prompt.md` - adicionar analise de camadas, SOLID, Clean Architecture e perguntas abertas bloqueantes.
- [ ] `workflow/prompts/decompose-atomic-tasks.prompt.md` - exigir tarefas atomicas com arquivo, validacao, dependencias, complexidade e negative validation.
- [ ] `workflow/prompts/implement-backend-api.prompt.md` - exigir boundaries, testes e OpenAPI quando stack pedir.
- [ ] `workflow/prompts/implement-azure-function.prompt.md` - exigir idempotencia, DI, config e observabilidade.
- [ ] `workflow/prompts/implement-worker.prompt.md` - exigir resiliencia, cancellation, health e retries.
- [ ] `workflow/prompts/review-pr.prompt.md` - incluir prioridades, SOLID, arquitetura e seguranca.
- [ ] `workflow/prompts/review-sql.prompt.md` - exigir plano de execucao, indices e riscos de lock.
- [ ] `workflow/prompts/generate-tests.prompt.md` - incluir estrategia por camada e naming.
- [ ] `workflow/prompts/update-memory.prompt.md` - alinhar formato de `validation-history.md`.
- [ ] `workflow/prompts/validate-evidence-trail.prompt.md` - separar checks automatizados e agenticos.

### Skills

- [ ] `workflow/skills/agents-skill.md` - manter como skill de manutencao e documentar excecao de formato.
- [ ] `workflow/skills/complexity-classification-skill.md` - criar skill de classificacao de complexidade backend C#/.NET com rubrica 1-10, pisos minimos, incerteza, confidence e blockers.
- [ ] `workflow/skills/backend-api-skill.md` - incluir Clean Architecture/API boundaries.
- [ ] `workflow/skills/azure-function-skill.md` - incluir idempotencia, config e observabilidade.
- [ ] `workflow/skills/worker-skill.md` - incluir resiliencia e shutdown graceful.
- [ ] `workflow/skills/sql-review-skill.md` - expandir checklist de performance e seguranca.
- [ ] `workflow/skills/test-generation-skill.md` - expandir com strategy/coverage/quality gates.
- [ ] `workflow/skills/observability-skill.md` - exigir correlation, traces e metrics.
- [ ] `workflow/skills/error-handling-skill.md` - corrigir referencia `instructions/resiliency`.
- [ ] `workflow/skills/resiliency-skill.md` - definir politica de retry/circuit breaker/timeouts.
- [ ] `workflow/skills/security-skill.md` - incluir OWASP API, secrets, SAST/CodeQL condicional.

### Instructions

- [ ] `workflow/instructions/backend-api.instructions.md` - reforcar REST, OpenAPI, versionamento, ProblemDetails e camadas.
- [ ] `workflow/instructions/azure-functions.instructions.md` - reforcar isolated worker, DI, triggers e idempotencia.
- [ ] `workflow/instructions/workers.instructions.md` - reforcar cancellation, queues, health e backoff.
- [ ] `workflow/instructions/testing.instructions.md` - definir naming, piramide, cobertura por camada e criterios de skip.
- [ ] `workflow/instructions/security.instructions.md` - adicionar agent safety, CodeQL/SAST e OWASP API.
- [ ] `workflow/instructions/sql-performance.instructions.md` - exigir evidence de plano e indices.
- [ ] `workflow/instructions/logging-observability.instructions.md` - exigir logs estruturados sem PII.
- [ ] `workflow/instructions/error-handling.instructions.md` - alinhar ProblemDetails, excecoes e fail-fast.
- [ ] `workflow/instructions/dependency-injection.instructions.md` - explicitar DIP e lifetimes.
- [ ] `workflow/instructions/configuration.instructions.md` - reforcar secrets, options validation e environments.

### Templates

- [ ] `workflow/templates/stack.md.template` - incluir campos de arquitetura, CI/CD, SAST e test framework.
- [ ] `workflow/templates/workflow-state.md.template` - alinhar campo de self-consistency.
- [ ] `workflow/templates/bootstrap-manifest.md` - confirmar cobertura completa e remover redundancias.
- [ ] `workflow/templates/target-copilot-instructions.md.template` - apontar para instructions relevantes.
- [ ] `workflow/templates/gates/architect-approval.md.template` - adicionar criterios SOLID/Clean Architecture.
- [ ] `workflow/templates/gates/techlead-approval.md.template` - adicionar criterios de plano/testes/evidence.
- [ ] `workflow/templates/bmad/business-brief-template.md` - exigir requisitos verificaveis e linguagem ubiqua.
- [ ] `workflow/templates/bmad/model-analysis-template.md` - exigir entidades, invariantes e dados.
- [ ] `workflow/templates/bmad/architecture-plan-template.md` - preencher com camadas, boundaries e ADRs.
- [ ] `workflow/templates/bmad/decision-log-template.md` - exigir evidencia e consequencias.
- [ ] `workflow/templates/bmad/execution-plan-template.md` - adicionar tarefas, DoD, testes, riscos, comandos, nota de complexidade e verificacao CoVe.
- [ ] `workflow/templates/memory/memory.md.template` - garantir resumo operacional objetivo.
- [ ] `workflow/templates/memory/decision-memory.md.template` - exigir evidencia por decisao.
- [ ] `workflow/templates/memory/task-memory.md.template` - alinhar com tarefas atomicas e status.
- [ ] `workflow/templates/memory/project-facts.md.template` - exigir fonte verificavel.
- [ ] `workflow/templates/memory/unresolved-questions.md.template` - distinguir bloqueante vs nao bloqueante.
- [ ] `workflow/templates/memory/validation-history.md.template` - aplicar formato canonico.
- [ ] `workflow/templates/memory/contradiction-log.md.template` - alinhar com anti-alucinacao.
- [ ] `workflow/templates/evidence/evidence-trail-template.md` - definir campos obrigatorios.
- [ ] `workflow/templates/evidence/confidence-score-template.md` - definir quando usar.
- [ ] `workflow/templates/evidence/source-map-template.md` - exigir paths e conclusoes suportadas.
- [ ] `workflow/templates/evidence/validation-report-template.md` - registrar comando, resultado e ambiente.
- [ ] `workflow/templates/evidence/command-execution-report-template.md` - exigir exit code e output relevante.
- [ ] `workflow/templates/evidence/blocker-declaration-template.md` - alinhar com escalacao.
- [ ] `workflow/templates/adr/adr-template.md` - garantir contexto, decisao, consequencias e evidence.
- [ ] `workflow/templates/adr/adr-index.md` - garantir indexacao.
- [ ] `workflow/templates/diagrams/context-flow-template.md` - substituir `TODO` por esqueleto.
- [ ] `workflow/templates/diagrams/backend-request-flow-template.md` - substituir `TODO` por request flow.
- [ ] `workflow/templates/diagrams/azure-function-flow-template.md` - substituir `TODO` por flow de trigger.
- [ ] `workflow/templates/diagrams/agent-handoff-flow-template.md` - alinhar com protocolo canonico.
- [ ] `workflow/templates/metrics/workflow-metrics-report.md.template` - alinhar metricas com scripts.

### Scripts

- [ ] `workflow/scripts/check-stack-defined.sh` - manter paridade com `.ps1`.
- [ ] `workflow/scripts/check-stack-defined.ps1` - manter paridade com `.sh`.
- [ ] `workflow/scripts/check-approval-gates.sh` - validar ambos gates e mensagens.
- [ ] `workflow/scripts/check-approval-gates.ps1` - validar ambos gates e mensagens.
- [ ] `workflow/scripts/check-memory-consistency.sh` - validar ultimo self-consistency no formato canonico.
- [ ] `workflow/scripts/check-memory-consistency.ps1` - validar ultimo self-consistency no formato canonico.
- [ ] `workflow/scripts/check-evidence-trail.sh` - validar evidence preenchida.
- [ ] `workflow/scripts/check-evidence-trail.ps1` - validar evidence preenchida.
- [ ] `workflow/scripts/validate-solution.sh` - ampliar ou renomear.
- [ ] `workflow/scripts/validate-solution.ps1` - ampliar ou renomear.
- [ ] `workflow/scripts/run-tests.sh` - falhar quando toolchain obrigatoria nao existir.
- [ ] `workflow/scripts/run-tests.ps1` - falhar quando toolchain obrigatoria nao existir.
- [ ] `workflow/scripts/check-format.sh` - falhar ou exigir skip explicito.
- [ ] `workflow/scripts/check-format.ps1` - falhar ou exigir skip explicito.
- [ ] `workflow/scripts/collect-workflow-metrics.sh` - alinhar formato de memory/evidence.
- [ ] `workflow/scripts/collect-workflow-metrics.ps1` - alinhar formato de memory/evidence.

### Exercicios, experimentos e Copilot

- [ ] `workflow/exercises/fase03-pilot-walkthrough.md` - corrigir self-consistency e exercicio core.
- [ ] `workflow/exercises/fase04-pilot-anti-hallucination.md` - alinhar evidence verificavel.
- [ ] `workflow/exercises/fase05-pilot-implementation.md` - referenciar nas fases/documentacao.
- [ ] `workflow/exercises/fase11-metrics-experiment.md` - alinhar metricas aos scripts.
- [ ] `workflow/experiments/README.md` - alinhar Experimentos A-E ao checklist real.
- [ ] `workflow/experiments/experiment-a-gates.md` - alinhar gates e self-consistency.
- [ ] `workflow/experiments/experiment-b-anti-hallucination.md` - alinhar evidence e confidence.
- [ ] `workflow/experiments/experiment-c-delivery.md` - alinhar validate/test/format.
- [ ] `workflow/experiments/experiment-d-operational.md` - alinhar handoff e scripts.
- [ ] `workflow/experiments/experiment-e-definition-of-done.md` - alinhar DoD ao execution plan.
- [ ] `workflow/copilot/copilot-instructions.md` - refletir instructions atualizadas.
- [ ] `workflow/README.md` - corrigir links e refletir escopo real.

## 5. Rodada aplicada - handoff, memory e bloqueios

Status: aplicado parcialmente no motor em `workflow/` e no mapa `AGENTS.md`.

Arquivos ajustados nesta rodada:

- `workflow/prompts/self-consistency-check.prompt.md` - saída canônica em tabela `validation-history.md`, verificação de requisitos, premissas, blockers e próximo agente.
- `workflow/prompts/update-memory.prompt.md` - perguntas abertas agora exigem impacto e handoff depende do último `self-consistency | pass`.
- `workflow/templates/memory/validation-history.md.template` - histórico append-only e tipos esperados de validação.
- `workflow/templates/memory/unresolved-questions.md.template` - campos de impacto, ação necessária e evidence.
- `workflow/workflow/00-agentic-workflow-overview.md` - gate de handoff atualizado para último self-consistency `pass` e sem blocker crítico `open`.
- `workflow/workflow/03-handoff-protocol.md` - pacote de handoff, parada por dúvida de requisito e bloqueio crítico.
- `workflow/workflow/04-memory-policy.md` - regras de memory, validation-history e blockers.
- `workflow/workflow/06-validation-policy.md` - validação entre etapas e bloqueio por requisito mal refinado.
- `workflow/workflow/08-blocker-and-escalation-policy.md` - requisito ambíguo como blocker e regra de avanço.
- `workflow/workflow/09-approval-gates-policy.md` - gates não aprovam com dúvida bloqueante ou sem self-consistency final.
- `workflow/scripts/check-memory-consistency.sh` e `.ps1` - validam o último self-consistency e falham com blockers/contradições abertas.
- `workflow/scripts/collect-workflow-metrics.sh` - métrica de blockers ignora itens marcados como não bloqueantes.
- `workflow/exercises/fase03-pilot-walkthrough.md` - critério de sucesso passa a usar `validation-history.md` e blockers.
- `workflow/workflow/13-workflow-diagram.md` - fluxo inclui bloqueio por requisito/blocker antes de handoff.
- `workflow/templates/diagrams/agent-handoff-flow-template.md` - resumo do alvo reflete `validation-history pass`.
- `AGENTS.md` - critério de handoff atualizado sem duplicar a política.

Critérios atendidos nesta rodada:

- [x] Handoff possui fonte canônica em `validation-history.md`.
- [x] Próximo agente recebe pacote mínimo: estado, BMAD/gates, blockers, último self-consistency e evidence.
- [x] Memory persistente distingue perguntas bloqueantes e não bloqueantes.
- [x] Validação entre etapas falha quando o último self-consistency não é `pass`.
- [x] Requisito ambíguo sem critério de aceite testável bloqueia avanço.
- [x] Scripts `.sh` e `.ps1` de memory foram mantidos em paridade funcional.
- [x] Exercício e diagramas principais de handoff foram alinhados.

Pendências relacionadas:

- [ ] Atualizar cópias do piloto em `examples/pilot-target/.github/` se o piloto for usado como demonstração executável da nova regra.
- [ ] Avaliar se `check-approval-gates.*` deve também bloquear por memory, ou se essa responsabilidade permanece exclusiva de `check-memory-consistency.*`.

## 6. Criterios de aceite para o proximo passo

- [ ] Nenhum arquivo em `workflow/` mantem orientacao conflitante para self-consistency.
- [ ] Scripts `.sh` e `.ps1` possuem comportamento equivalente.
- [ ] `validate-solution` nao promete mais do que valida.
- [ ] Evidence trail possui checagem objetiva minima.
- [ ] Toda implementacao tem complexidade avaliada com rubrica objetiva antes da decomposicao.
- [ ] A classificacao de complexidade usa eixos observaveis, pisos minimos justificados e regra de ajuste por incerteza.
- [ ] A futura skill `complexity-classification-skill.md` e consumida por orchestrator, architect e techlead sem substituir gates.
- [ ] Requisitos sem criterio de aceite testavel, premissas criticas ou evidence suficiente bloqueiam `APPROVED`.
- [ ] Templates BMAD guiam SOLID, Clean Architecture, testes, seguranca, observabilidade e resiliência.
- [ ] Agentes e skills possuem responsabilidade, entradas, saidas, evidence e criterios de parada.
- [ ] Catalogo obrigatorio/opcional bate com `docs/REQUIREMENTS.md` e fases.
- [ ] Instructions cobrem .NET backend/API/Azure Functions/Workers/SQL com boas praticas de arquitetura.
- [ ] Experimentos Fase 11 usam os mesmos contratos dos scripts e templates.
- [ ] Toda alegacao nova fica suportada por arquivo, comando ou item explicitamente marcado como pendente.

## 7. Verificacao anti-alucinacao antes de executar ajustes

Antes de modificar arquivos, percorrer:

- [ ] Para cada ajuste, confirmar caminho do arquivo existe.
- [ ] Para cada problema, anexar pelo menos uma evidencia textual ou de script.
- [ ] Para cada nova regra, indicar se vem de fase, requisito, politica existente ou referencia externa.
- [ ] Para cada referencia externa `awesome-copilot`, registrar que ela e uma inspiracao de boas praticas, nao comportamento ja existente no repo.
- [ ] Para cada script alterado, atualizar o par `.sh`/`.ps1` ou registrar justificativa.
- [ ] Para cada mudanca de formato, atualizar prompt, template, script, policy e exercicio relacionado.
- [ ] Para cada nota de complexidade, validar se a justificativa aponta para fatos do escopo, stack, arquitetura, seguranca, dados, integracoes ou testes.
- [ ] Para cada piso minimo aplicado, confirmar que o contexto real satisfaz o gatilho do piso.
- [ ] Para cada `Confidence: Low`, confirmar que ha blocker, pergunta aberta ou spike planejado.
- [ ] Para cada uso de CoVe ou alternativas de solucao, registrar conclusao verificavel sem depender de raciocinio oculto.
- [ ] Rodar validacoes disponiveis apos os ajustes e registrar evidence.

