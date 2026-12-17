# Changelog

Todas as mudanças notáveis neste projeto serão documentadas neste arquivo.

O formato é baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.0.0/),
e este projeto segue [Semantic Versioning](https://semver.org/lang/pt-BR/).

## [0.5.0] - 2026-12-17

### ⚠️ Não testado em impressão/bancada

- A v0.15 (trava de rosca + guia de furação) foi validada **somente em malha/STL** (watertight, encaixe geométrico e alinhamento). **Não foi impressa nem testada na bancada**: encaixe no tubo real, dentes nos rasgos, furação do tubo, instalação do heatinsert e aperto do parafuso continuam pendentes.

### Adicionado

- Acoplador de módulos **v0.15**: módulo **`guia_furacao()`** (ferramenta de bancada, não voa) — guia externa de furação do tubo depois de colada a fêmea. Anel ID 104,4 / OD 118 × 24 mm, flange de encosto ID 101 (z = −2..0) apoiando na face do lábio, 2 dentes de 0,8 × 0,9 × 0,35 mm nos rasgos da fêmea (90° e 180°) e furo-guia Ø3,4 radial em z = 15 / 90° (14,6 mm da face do tubo), parede 6,8 mm. Imprime em pé, sem suporte.
- Renders v0.15: `acoplador-v15-guia-secao.png` (seção x = 0 anotada) e `acoplador-v15-guia.png` (3D).
- Documentação v0.15: encaixe axial/angular, furo-guia, modo de usar e medições.

### Validado

- Guia: watertight, 1 corpo, **62,755 cm³** / 1 380 faces, bounds 118 × 118 × 26 mm (z = −2..24).
- Encaixe com a fêmea v0.14: sem penetração (signed max 0,0000; n > 1e-4 = 0); dentes dentro dos rasgos nos dois azimutes; folga radial no tubo 0,2 mm; furo-guia passante e livre (raio no eixo só encontra a parede oposta em y = −52,2/−59,0).

## [0.4.0] - 2026-12-17

### Adicionado

- Acoplador de módulos **v0.14** em `acoplador/hardware/cad/acoplador-modulos.scad`: **trava de rosca radial** — 1 parafuso M3×10 por fêmea (2 por junta, em lados opostos) para a rosca não girar. No macho, cada espiga tem furo radial Ø4,0 × 6,0 mm para **heatinsert M3** (a z = 15 mm da base/90°, centro da crista) com reforço local Ø10 atrás do insert; na fêmea, furo passante Ø3,4 na mesma altura/azimute. No lábio exposto da fêmea (OD 103,6 × 0,4 mm), **2 rasgos de 1,0 × 1,0 × 0,4 mm** (90° e 180°) para alinhar a guia externa que fura o tubo depois de colada a fêmea; o eixo do furo fica a 14,6 mm da face do tubo.
- Renders v0.14: seção x = 0 da trava (`acoplador-v14-secao-trava.png`), detalhe da trava superior (`acoplador-v14-detalhe-trava.png`) e vista da boca da fêmea com os 2 rasgos (`acoplador-v14-femea-boca.png`).
- Documentação v0.14: pedido do Angelo, geometria, hipóteses (insert M3 OD 4,6×5,7 e parafuso M3×10), medições e pendências (guia de furação, ensaio).

### Validado

- Macho: watertight, 1 corpo, **239,945 cm³** / 44 104 faces; fêmea: watertight, 1 corpo, **74,593 cm³** / 20 624 faces.
- Montado: zero penetração (signed max 7,3×10⁻¹⁵; n > 1e-6 = 0); folga mínima da rosca **0,079–0,098 mm** (mediana ≈ 0,49) — inalterada da v0.13.
- Furo alinhado: raio em z = 15 (azimute 90°) livre na fêmea de r 49,8 a 45,0 e no macho de r 47,0 a 41,0 (fundo do insert), com reforço até r 36,0; furo livre mínimo do conjunto continua Ø56.

## [0.3.0] - 2026-12-17

### Adicionado

- Acoplador de módulos **v0.13** em `acoplador/hardware/cad/acoplador-modulos.scad`: **rosca dupla sem miolo** — macho com duas espigas rosqueadas de 60 mm frente a frente (rosca para cima e para baixo) unidas por um **lábio central de 0,4 mm** (total 120,4 mm) + **duas fêmeas** por junta (uma colada em cada tubo, fêmea com furo Ø90 e lábio de boca 0,4 mm). Os 3 tirantes M3 + bosses Ø16/filete R3 atravessam o macho **de ponta a ponta** (haste M3×115).
- Chanfro de guia 45° nas duas pontas das espigas.
- Renders v0.13 em `acoplador/hardware/cad/media/` (prancha do estado atual, corte do conjunto montado, explodido, detalhe do lábio central, fatia do boss, macho, fêmea e corte da fêmea).
- Prancha de nomenclatura `acoplador-v13-nomes.png` (setas): corte montado, detalhe da junta e planta do boss — nomes usados na conversa.
- Documentação v0.13: o que mudou e por quê, retiradas registradas, explicação dos tirantes de ponta a ponta para impressão 3D e estado das issues #10/#11.

### Validado

- Macho duplo: watertight, 1 corpo, 239,48 cm³ (43 088 faces, 103,6 × 103,6 × 120,4 mm). Fêmea: 74,62 cm³ (20 296 faces, 103,6 × 103,6 × 64 mm); conjunto macho + 2 fêmeas = 388,7 cm³ (ABS 404 g: macho 249 + 2×78).
- Montado: zero penetração nos dois pares; folga mínima na zona rosqueada 0,077 mm (nominal 0,20 mm; limitada pela malha facetada, igual à v0.11). Furo montado Ø56 na altura dos 3 bosses (eles correm o macho inteiro); fêmea Ø90.
- Comprimento do tirante M3: 114,4–115,4 mm (M3×115). Lábio central Ø103,6 × 0,4 mm; lábios das fêmeas 0,4 mm; tubos afastados 1,2 mm.
- Retiradas da v0.12: miolo de 60 mm, lábios de 1 mm, bosses/tirantes só no miolo, `fn_rosca`.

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
