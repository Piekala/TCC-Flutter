# Convenções de Código

Este documento define o padrão de manutenção do app para reduzir regressões e evitar que a arquitetura volte a misturar responsabilidades.

## Camadas

- `presentation`: páginas, widgets, controllers, navegação e feedback visual
- `application`: casos de uso, orquestração e funções puras de regra
- `domain`: contratos, entidades, prompts e regras conceituais
- `data` e `infrastructure`: Firebase, Gemini, persistência e integrações externas

## Regras de responsabilidade

- `controllers` não devem persistir dados diretamente quando existir um use case para o fluxo
- `services` não devem exibir `snackbar`, `dialog`, navegação ou qualquer efeito visual
- feedback visual deve passar por [ui_feedback.dart](/c:/Users/leona/OneDrive/Documentos/tcc/lib/app/features/shared/presentation/ui_feedback.dart)
- parsing e normalização devem ficar em funções puras sempre que possível
- compatibilidade legada deve ficar concentrada nos models, não espalhada pela UI

## Organização por feature

- novas telas devem nascer em `features/<feature>/presentation`
- lógica reutilizável deve ir para `features/<feature>/application`
- contratos e definições estáveis devem ir para `features/<feature>/domain`
- `features/...` é o caminho oficial do projeto
- não criar novos arquivos em `modules/`

## Comentários e documentação

- remover comentários de histórico como `erro 3`, `agora vai`, `novo`
- preferir comentários curtos de intenção, não descrições triviais linha a linha
- documentar invariantes e contratos quando houver risco de uso incorreto
- atualizar README e documentos de `docs/` junto com mudanças estruturais

## Testes

- toda função pura nova deve ganhar teste unitário
- controllers devem ter pelo menos testes de fluxo básico e tratamento de erro
- mudanças em schema precisam de teste de serialização e compatibilidade
- mudanças em parsing de IA precisam de teste com payload válido e inválido

## Fluxos críticos a proteger

- criação de jornada
- conclusão de missão
- criação de personagem
- reset de diárias
- equipamento e desequipamento

## Débito técnico ainda aberto

- validar schema da resposta da IA antes de persistir
- reduzir aliases legados depois de migrar os dados antigos
- apagar diretórios residuais de `modules/` quando o ambiente permitir essa limpeza final
