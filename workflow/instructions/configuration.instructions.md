---
description: 'Configuração tipada, hierarquia appsettings e feature flags documentadas.'
applyTo: '**/*.cs, **/appsettings*.json, **/*.json'
---

# configuration instructions

- Hierarquia: appsettings → ambiente → variáveis → Key Vault.
- Strongly typed options com validação na startup.
- Feature flags documentados em `project-facts` se afetarem comportamento.
- Não commitar `appsettings.Production.json` com secrets.
- Segredos de CI/CD devem viver em secrets do provedor, Key Vault ou mecanismo equivalente.
- Configuração obrigatória sem valor válido deve falhar no startup, não degradar silenciosamente.
