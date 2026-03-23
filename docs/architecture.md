# Arquitetura

## Objetivo

O projeto está em migração para uma arquitetura modular por feature, com separação explícita entre apresentação, aplicação, domínio e infraestrutura.

## Estrutura alvo

```text
lib/app/
  core/
  data/
    models/
    services/
  features/
    <feature>/
      presentation/
      application/
      domain/
      infrastructure/   # quando a feature precisar de implementações próprias
```

## Responsabilidades

### `presentation`

- páginas
- widgets
- bindings
- controllers ou viewmodels
- navegação
- feedback visual

### `application`

- use cases
- orquestração de fluxo
- coordenação entre gateways
- funções puras que encapsulam regra de negócio

### `domain`

- contratos
- entidades
- validações de negócio
- prompts e definições estáveis da feature

### `infrastructure`

- Firebase
- Gemini
- analytics
- parsers
- adaptadores externos

## Situação atual

- `journeys` e `missions` já possuem `application` e `domain`
- a maior parte da apresentação principal já está em `features/.../presentation`
- `ranking` e `forgot_password` já foram migrados para `features`
- `modules/` já não participa mais dos caminhos oficiais do app
- `FirestoreService` e `GeminiService` continuam centrais, mas já foram reduzidos em responsabilidades

## Direção de curto prazo

1. remover diretórios residuais da estrutura antiga
2. validar payloads da IA antes de persistir dados
3. mover entidades centrais de `data/models` para `features/.../domain`
4. quebrar mais responsabilidades de infraestrutura em componentes menores
5. ampliar a suíte de testes dos fluxos críticos
