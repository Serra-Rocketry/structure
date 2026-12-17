# Changelog

Todas as mudanças notáveis neste projeto serão documentadas neste arquivo.

O formato é baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.0.0/),
e este projeto segue [Semantic Versioning](https://semver.org/lang/pt-BR/).

## [0.3.0] - 2026-12-17

### Adicionado

- Acoplador de módulos **v0.12** em `acoplador/hardware/cad/acoplador-modulos.scad`: **rosca dupla** — macho duplo (miolo central de 60 mm com 3 tirantes M3/bosses Ø16 e filete R3, entre duas espigas rosqueadas de 60 mm, uma para cima e uma para baixo) + **duas fêmeas** por junta (uma colada em cada tubo; furo livre Ø90; espigas sem boss com furo livre Ø80).
- Lábio de batente nas duas faces do miolo; chanfro de guia 45° nas duas pontas das espigas.
- Renders v0.12 em `acoplador/hardware/cad/media/` (prancha do estado atual, corte do conjunto montado, explodido, detalhe do miolo, fatia do miolo, macho, fêmea e corte da fêmea).
- Documentação v0.12: o que mudou e por quê (fêmea ocupa menos espaço), explicação dos tirantes no miolo para impressão 3D e estado das issues #10/#11.

### Validado

- Macho duplo: watertight, 1 corpo, 376,58 cm³ (42 080 faces, ≈103,6 × 103,6 × 180 mm). Fêmea: 75,00 cm³ (20 296 faces, 103,6 × 103,6 × 64 mm); conjunto macho + 2 fêmeas = 526,6 cm³ (ABS 548 g).
- Montado: zero penetração nos dois pares; folga mínima na zona rosqueada 0,077 mm (nominal 0,20 mm; limitada pela malha facetada, igual à v0.11). Furo livre Ø80 nas espigas e Ø56 no miolo (altura dos bosses); fêmea Ø90.
- Comprimento do tirante M3: 54–55 mm (M3×55).

## [0.2.0] - 2026-12-16

### Adicionado

- Módulo **Remove Before Flight (RBF)** em `rbf/hardware/cad/rbf.scad` (OpenSCAD paramétrico, v0.2): estrutura interna com guia Ø6/Ø2,5 de ponta a ponta da corda secante, cradle do microswitch KW11-3Z, 2 bosses M3 radiais, vareta Ø2 × 200 mm, bandeira e tubo de referência ID 100 / parede 2.
- Modos OpenSCAD `montado`, `xray`, `corte`, `explodido`, `animacao`, `pecas`, `estrutura_interna`, `tubo`, `vareta`, `bandeira`, `endstop` e `guia_externa`.
- **Guia externa de furação** (gabarito removível) que desliza no OD do tubo: ID 104,4 / OD 113 × 20 mm, 2 furos-guia radiais M3 Ø3,4 mm em ±55,05° e 2 furos-guia coaxiais Ø2,8 mm da vareta em x = 38 mm, z = 0; vincos de orientação (+X) e da linha de centro.
- Documentação `rbf/hardware/cad/rbf.md`: conceito, peças, parâmetros, modos, validação de malha (trimesh/raycast), instruções de montagem e uso da guia externa.
- Renders em `rbf/hardware/cad/media/`: estrutura, topo/baixo, conjunto com microswitch, conjunto com tubo transparente, guia externa e animação da inserção/acionamento (`rbf-animacao.mp4`, 7 s, 20 fps, corte z = 0).
- Índice de módulos genéricos no `README.md`.

### Corrigido

- Janela lateral da guia do RBF alargada de 3,2 mm para 4,6 mm (x 33,8–38,4) para o rolete em repouso (centro x 35,7, r 2,5): sobreposição de 175/20 000 pontos (~2,4 mm³) → 0/20 000.

### Validado

- Malhas watertight de 1 componente: estrutura interna 5,348 cm³ / 4 888 faces; tubo 76,771 cm³; endstop 1,371 cm³; bandeira 1,592 cm³; guia externa 28,466 cm³ / 6 224 faces.
- Folga vareta↔guia 0,250 mm; haste↔switch 0,012 mm (inserida); raio máximo da estrutura 49,800 mm; ponta da vareta sai 10,0 mm além do OD; guia externa: folga ao tubo 0,192 mm (amostragem), furos-guia livres, ligamento furo M3 ↔ furo da vareta 3,65 mm.

## [0.1.0] - 2026-06-26

### Adicionado

- Estrutura inicial do repositório
- Pastas para missões LASC 2026: Dédalo, Thonyan, Helike
- Templates de documentação (DESIGN.md, CALCULOS.md, hardware/README.md)
- .gitignore, LICENSE (MIT), AGENTS.md
