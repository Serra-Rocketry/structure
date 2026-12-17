# Structure - Serra Rocketry

![Status](https://img.shields.io/badge/status-em%20desenvolvimento-yellow)

## Sobre

<!-- Descreva brevemente o repositório -->

## Escopo

Este repositório cobre a **estrutura primária** dos foguetes: corpo, aletas, cone de nariz, acopladores, suportes de motor e demais componentes estruturais.

> **Módulo de recuperação não pertence a este repositório.** O sistema de recuperação é um módulo complexo com repositório próprio: [Serra-Rocketry/recovery](https://github.com/Serra-Rocketry/recovery).

## Missões

| Missão | Ano | Categoria | Altitude | Status | Link |
|--------|-----|-----------|----------|--------|------|
| Dédalo | LASC 2026 | 1 km - SRM | 1 km | | [→](./dedalo/) |
| Thonyan | LASC 2026 | 0.5 km - SRM | 0.5 km | | [→](./thonyan/) |
| Helike | LASC 2026 | PocketQube/CanSat | — | | [→](./helike/) |

## Módulos genéricos

| Módulo | Documentação | Descrição |
|--------|--------------|-----------|
| Remove Before Flight (RBF) | [→](./rbf/hardware/cad/rbf.md) | Trava de segurança com vareta Ø2 × 200 mm, microswitch interno e guia externa de furação (v0.2) |
| Acoplador | [→](./acoplador/hardware/cad/acoplador-modulos.md) | Acoplador entre módulos com rosca dupla sem miolo — macho duplo (tirantes de ponta a ponta) + fêmea em cada tubo (v0.15: trava de rosca radial M3 com heatinsert, rasgos no lábio e guia externa de furação; **não testado em impressão/bancada**) |

## Estrutura do Projeto

```
structure/
├── dedalo/          → Missão Dédalo (LASC 2026, 1 km SRM)
├── thonyan/         → Missão Thonyan (LASC 2026, 0.5 km SRM)
├── helike/          → Missão Helike (LASC 2026, CanSat)
├── acoplador/       → Módulo acoplador
└── rbf/             → Módulo Remove Before Flight (RBF)
```

Cada missão contém:
- `docs/` — Documentação técnica (design, cálculos, imagens)
- `hardware/` — Modelos CAD, STLs, especificações

## Pré-requisitos

<!-- Listar ferramentas necessárias (FreeCAD, etc) -->

## Contribuindo

Leia [Boas Práticas Serra Rocketry](https://github.com/Serra-Rocketry/best-practices)

**Workflow:**
1. Fork este repositório
2. Crie uma branch: `git checkout -b feature/sua-funcionalidade`
3. Commit: `git commit -m 'Adiciona funcionalidade X'`
4. Push: `git push origin feature/sua-funcionalidade`
5. Abra um Pull Request

## Autores

<!-- Listar membros da equipe de estruturas -->

## Licença

Este projeto está sob a licença MIT - veja [LICENSE](LICENSE) para detalhes.
