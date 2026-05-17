# Business brief — piloto

## Problema

Equipe interna precisa cadastrar clientes B2B com validação de documento (CNPJ) sem planilhas manuais.

## Objetivo de negócio

API REST para CRUD de clientes com regras mínimas de consistência e auditoria de criação.

## Stakeholders

- Operações comercial
- Suporte (consulta)

## Critérios de aceite

- [x] Criar cliente com nome, documento, e-mail
- [x] Rejeitar documento duplicado
- [x] Listar e obter por id
- [x] Atualizar e desativar (soft delete)

## Fora de escopo

- Portal web
- Integração ERP
- Autenticação OAuth (fase posterior — UQ-001)

## Riscos de negócio

- Dados pessoais — exigir política de retenção (security-agent na fase posterior)
