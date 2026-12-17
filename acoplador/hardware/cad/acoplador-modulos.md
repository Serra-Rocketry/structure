# Acoplador de módulos — estrutura genérica Serra Rocketry (v0.15)

Arquivo: `acoplador-modulos.scad` (OpenSCAD paramétrico)
Status: **v0.15 — trava de rosca + guia externa de furação**: rosca dupla sem miolo (v0.13) + 1 parafuso M3 radial por fêmea (2 por junta, lados opostos) que entra pelo tubo → furo passante na fêmea → heatinsert M3 no macho; no lábio exposto da fêmea, 2 rasgos finos de 1 mm alinham a **guia externa** (novo módulo `guia_furacao()`) que fura o tubo depois da colagem. **⚠️ NÃO TESTADO EM IMPRESSÃO/BANCADA:** a validação é só de malha/STL; falta imprimir, testar encaixe, furação, insert e aperto.

> ⚠️ **NÃO TESTADO:** a validação abaixo é apenas geométrica (STL/trimesh: watertight, encaixe e alinhamento). Ainda **não foi impresso nem testado na bancada** — encaixe no tubo real, dentes nos rasgos, furação do tubo, instalação do heatinsert e aperto do parafuso seguem pendentes.

![Seção x=0 — trava de rosca (v0.14)](media/acoplador-v14-secao-trava.png)

## Nomes das partes

![Nomes das partes — v0.13](media/acoplador-v13-nomes.png)

Legenda usada na conversa: **macho duplo**, **espiga rosqueada**, **chanfro de guia**, **cabeça allen**, **tirante M3×115**, **porca**, **fêmea**, **furo central**, **lábio central 0,4 mm**, **lábio da fêmea 0,4 mm**, **rosca engatada**, **boss Ø16**, **filete R3**, **furo do tirante Ø3,4**. Somam-se na v0.14: **parafuso de trava M3×10**, **insert de latão M3 (heat-set)**, **reforço do insert**, **rasgo da guia**. Na v0.15: **guia externa de furação**, **flange de encosto**, **dente de indexação**, **furo-guia Ø3,4**.

## Trava de rosca e rasgos da guia (v0.14)

**Pedido (Angelo):** depois de rosquear, o conjunto não pode girar — o parafuso de trava precisa **chegar ao macho**; um por lado (2 por junta). Depois de colar a fêmea no tubo, o furo do tubo é feito com uma guia externa; a fêmea precisa de **um ou dois rasgos finos na parte exposta fora do tubo** para alinhar essa guia. No macho, um local para **heatinsert** alinhado com o furo da fêmea e com o furo do tubo.

- **Macho (cada espiga):** furo radial cego **Ø4,0 × 6,0 mm** para **heatinsert de latão M3** (OD 4,6 × 5,7 mm), centro a **z = 15 mm** da base da espiga e **azimute 90°** — aí a superfície é o **centro da crista** da rosca (r ≈ 47,0; fase 180° do twist). Atrás do insert, **reforço local Ø10** dentro do furo Ø80 (r 42 → 36): o fundo do furo fica em r = 41,0 e sobram **5,0 mm de material** atrás dele.
- **Fêmea (cada uma):** **furo passante radial Ø3,4** a z = 15 mm da boca e azimute 90°. Conferido por raio: a fêmea fica livre de r 49,8 a 45,0 (lado oposto em 44,99/49,8) e o macho livre de r 47,0 a 41,0, fundo em 41,0, reforço até 36,0.
- **Rasgos no lábio exposto** (OD 103,6 × 0,4 mm axial): **2 rasgos de 1,0 mm de largura × 1,0 mm de profundidade radial (a partir do OD) × 0,4 mm axial** — um no azimute do furo (90°) e outro a 90° dele (180°), para a guia ter dois dentes e não virar 180°.
- **Parafuso:** **M3×10** (cabeça allen na superfície externa do tubo, r = 52): tubo (2 mm) → fêmea → insert (engate ~5 mm); o furo do tubo é **Ø3,4**, feito pela guia. **Hipótese a confirmar** (insert/parafuso reais).
- **Montagem:** os 2 parafusos ficam em **lados opostos** (frames espelhados em 180° X): superior em z = 75,4 / +Y; inferior em z = 45,0 / −Y. O eixo do furo fica a **14,6 mm da face do tubo** (z = 15 da boca − 0,4 do lábio).
- **Guia de furação (a desenhar):** abraça o OD 104 do tubo, encosta no lábio/face do tubo e usa os 2 rasgos para indexar; furo-guia Ø3,4 a 14,6 mm da face do tubo, no azimute do rasgo primário. O repo já tem uma **guia externa** no RBF (`rbf/hardware/cad/rbf.md`) como referência de construção.

**Medido no STL (v0.14):** macho **239,945 cm³** / 44 104 faces; fêmea **74,593 cm³** / 20 624 faces; 1 corpo, watertight. Zero penetração no conjunto (signed max 7,3×10⁻¹⁵; n > 1e-6 = 0); folga mínima na rosca mantida (**0,079–0,098 mm**, mediana ≈ 0,49). Seção z = 15: rmin 28,00 (bosses), rmax 47,00. O furo livre mínimo do conjunto continua **Ø56** (o reforço Ø10 fica em r ≥ 36, dentro dos bosses que vão a r 28).

![Seção x=0 — trava de rosca (v0.14)](media/acoplador-v14-secao-trava.png)

![Detalhe da trava superior](media/acoplador-v14-detalhe-trava.png)

![Boca da fêmea — 2 rasgos no lábio (vista de baixo)](media/acoplador-v14-femea-boca.png)

## Guia externa de furação (v0.15)

Módulo `guia_furacao()` no mesmo `.scad` (exporta com `use <...>; guia_furacao();`). É **ferramenta de bancada** — não voa — na mesma frame da fêmea: **z = 0 na boca**; z > 0 ao longo do tubo. Encaixa pela **ponta do tubo (lado da fêmea)** e é empurrada até o flange encostar no lábio; os dentes entram nos rasgos.

- **Anel:** ID **104,4** (folga 0,2 mm no tubo OD 104), OD **118**, altura **24 mm** a partir da face do lábio; parede 6,8 mm. Imprime **em pé, sem suporte** — o furo-guia horizontal é uma ponte curta de 3,4 mm, como na guia externa do RBF.
- **Encaixe axial/angular:** **flange de encosto** ID 101, z = −2..0, apoia na face do lábio (r 50,5..51,8) e dá o axial; **2 dentes** de 0,8 × 0,9 × 0,35 mm (z = 0..0,35) entram nos **2 rasgos** da fêmea (azimutes 90° e 180°), com folga de 0,1 mm na largura e 0,05 mm no axial — travam o ângulo e impedem virar 180°.
- **Furo-guia:** **Ø3,4** radial em **z = 15** da boca (= **14,6 mm da face do tubo**), azimute 90°, atravessando 6,8 mm de parede; alinhado ao furo Ø3,4 da fêmea. Ream os furos-guia com a própria broca se a impressão fechar.
- **Uso:** colar a fêmea no tubo; encaixar a guia na ponta do tubo com os dentes nos rasgos até o flange encostar no lábio; conferir o alinhamento do furo-guia com o furo da fêmea; furar o tubo Ø3,4 através da guia (a broca só atravessa a parede de 2 mm do tubo — o furo da fêmea já existe); retirar a guia; instalar o insert no macho e montar.
- **Medido no STL:** guia watertight, 1 corpo, **62,755 cm³** / 1 380 faces, bounds 118 × 118 × 26 mm (z = −2..24). Teste de encaixe com a fêmea v0.14: **sem penetração** (signed max 0,0000; n > 1e-4 = 0); dentes dentro dos rasgos nos dois azimutes (ponto no dente 90°/180°: guia = dentro, fêmea = fora); folga radial no tubo 0,2 mm; raio no eixo do furo-guia só encontra a parede oposta (y = −52,2/−59,0) → furo passante e livre.

![Guia externa de furação — seção x = 0 anotada](media/acoplador-v15-guia-secao.png)

![Guia externa de furação — vista 3D](media/acoplador-v15-guia.png)

## O que é (v0.13)

O acoplador é um conjunto de **três peças por junta**:

- **MACHO DUPLO**: duas espigas rosqueadas de 60 mm frente a frente (rosca para cima e para baixo) unidas por um **lábio central de 0,4 mm** — total **120,4 mm** (60 + 0,4 + 60). Os 3 tirantes M3 + bosses Ø16 (filete R3) atravessam o macho **inteiro**. O macho **não é colado em tubo nenhum**: rosqueia nas duas fêmeas.
- **FÊMEA (×2)**: anel de 64 mm com recesso rosqueado de 60 mm (rosca interna) e lábio de boca de **0,4 mm**; colado dentro de cada tubo, com a boca e o lábio para fora. Cada ponta de módulo recebe uma fêmea.

### Por que mudou (v0.12 → v0.13)

Na v0.12 o macho tinha um **miolo central de 60 mm** entre as duas roscas, e os tirantes só seguravam esse miolo. Angelo: o **espaço entre os tubos deve ser zero** e o **espaço entre as duas roscas não deve existir** — só um **pequeno lábio** para identificar qual rosca, porventura, não rosqueou até o final (pode ser 0,4 mm). E o **parafuso deve ir do início até o final do acoplador**, como na v0.11, para segurar **todas** as camadas: só no miolo fica frágil.

### Consequências dimensionais (medido)

- Macho duplo: **120,4 mm** (60 espiga de baixo + 0,4 lábio central + 60 espiga de cima); montado com as 2 fêmeas: **128,4 mm** (z = −4..124,4).
- As pontas dos **tubos** ficam afastadas **1,2 mm** = lábio da fêmea 0,4 + lábio central 0,4 + lábio da fêmea 0,4 (antes 62 mm com o miolo). Os tubos ficam praticamente encostados — só o colar de 1,2 mm.
- Cada junta tem **2 engates de rosca** de 60 mm (2 voltas de passo 30 mm por lado).
- Volume/massa do conjunto (1 macho + 2 fêmeas), **388,7 cm³**: **ABS 404 g** (macho 249 + 2×78), **PETG 494 g** (304 + 2×95), **PLA 482 g** (297 + 2×93).
- **Furo montado**: com os bosses de ponta a ponta (v0.13), o furo livre mínimo é **Ø56** na altura dos 3 bosses, do início ao fim do macho (como a v0.11); fora dos bosses o furo é Ø80. A fêmea sozinha tem **Ø90** — o ganho de espaço é o do tubo com o macho fora (a fêmea é um anel liso de 64 mm).

### Retiradas registradas (v0.12 → v0.13) — tarefas

- [x] Retirar o **miolo central de 60 mm** do macho (e o parâmetro `comp_miolo`).
- [x] Retirar os **lábios de 1 mm** das faces do miolo; o macho fica só com o **lábio central de 0,4 mm** entre as duas roscas.
- [x] Reduzir o **lábio da fêmea** de 1 mm para **0,4 mm** (`labio_esp`).
- [x] Retirar os **bosses/tirantes só do miolo**: voltam a atravessar o macho inteiro (120,4 mm), como na v0.11.
- [x] Retirar `fn_rosca` (parâmetro morto, nunca usado).
- [x] Retirar renders e doc v0.12 (substituídos por v0.13).
- [ ] Revisar se sobra alguma referência a miolo/lábio de 1 mm nas issues #10/#11 e no PR.

## Tirantes de ponta a ponta e a impressão 3D (v0.13)

Os 3 tirantes M3 + bosses Ø16 atravessam o **macho inteiro** (120,4 mm: as duas espigas + o lábio central), no centro de cada boss. Explicação registrada com Angelo:

> Como a peça vai ser impressa em 3D (FDM, camadas empilhadas), os parafusos internos garantem que as camadas **não se soltem** (delaminação, o elo fraco da peça impressa) e permitem que a impressão seja feita numa **posição mais fácil** (macho em pé, eixo Z = eixo das roscas). Sem os tirantes seria preciso deitar a peça ou mudar a orientação para a carga não separar as camadas. Só no miolo (v0.12) o parafuso segurava o meio e a peça ficava frágil.

O que os tirantes fazem: atravessam o macho todo (furo longitudinal Ø3,4 no centro de cada boss) e comprimem o empilhamento das camadas entre a **cabeça** (topo da espiga de cima, allen embutida `margem_topo` = 2 mm abaixo da face, z = 118,4) e a **porca** (coroa inferior, bolsão hexagonal embutido `margem_fundo` = 1 mm acima da face, z = 1..3,45). Aperto com a chave allen pelo topo com a fêmea desrosqueada.

**Comprimento do tirante (M3)**: assento da cabeça em z = 115,4 (topo em 120,4); porca de z = 1,05 a 3,45 → haste de **114,4–115,4 mm** cobre a porca inteira sem sobressair: **M3×115 de rosca total** (ponta em z = 0,4, acima da face inferior) ou barra roscada cortada em 115 mm. No v0.11 (total 120 mm) era o mesmo comprimento (~115 mm). Para M4/M5, usar a tabela (muda `margem_topo`, `pf_cabeca_h`, `pf_porca_h`) e conferir.

## Lábios (v0.13)

- **Lábio central do macho**: anel Ø103,6 (OD do tubo menos 0,4) × **0,4 mm** de espessura axial, em z = 60..60,4, entre as duas roscas. É o **marcador do meio**: com as duas fêmeas rosqueadas até o fim, ele fica entre as faces delas; se uma fêmea não rosqueou até o final, aparece um vão de um dos lados do lábio. Tem o furo Ø80 internamente (os bosses passam por ele).
- **Lábio da fêmea**: anel na boca do recesso (z = 0..0,4, OD 103,6) — batente de colagem: o tubo encosta nele e não deixa a fêmea entrar demais. Espessura axial `labio_esp` = **0,4 mm** (1 parede FDM; antes 1 mm).
- Montado: os três anéis de 0,4 mm (lábio fêmea de baixo + lábio central + lábio fêmea de cima) formam o colar de **1,2 mm** entre os tubos, OD 103,6 (flush com o tubo OD 104 menos 0,4).
- Parâmetros: `labio_on` (liga/desliga o lábio da fêmea), `labio_esp` (= 0,4), `tubo_id` = 100, `tubo_parede` = 2 (real), `tubo_od` = 104, `labio_od` = 103,6.

## Chanfro de guia na rosca (v0.8; nas duas pontas desde v0.12)

Para **facilitar o encontro e a inserção** na hora de encaixar:

- **Macho**: chanfro de 45° na aresta externa da **ponta de cada espiga** (z = 0 e z = 120,4) — a crista chega afunilada (Ø94 → Ø90 na face da ponta), então o começo da rosca não "pega" torto na entrada.
- **Fêmea**: chanfro de 45° na aresta interna da **boca do recesso** (z = 0) — alarga a entrada (boca de sino, Ø94,8 → Ø98,8 na face) e guia a espiga para o centro.
- Parâmetros: `chanfro_on` (liga/desliga) e `chanfro_rosca` = 2 mm (45°).
- ⚠️ Na fêmea o chanfro não pode passar da parede da boca (2,4 mm sem lábio; com lábio o aro continua com ~2,4 mm).

## Perfil V 60° e encaixe do par (v0.9; inalterado na v0.13)

### Por que mudou da quadrada (v0.8)

Pedido do Angelo: o perfil quadrado (flancos a 90°) é difícil de imprimir — canto vivo de 90° que o FDM não reproduz bem (o bico não limpa o canto interno e a aresta externa arredonda/empasta). O flanco virou **V 60° total = 30° da radial** (`rosca_ang_flank = 30`; 0 volta à quadrada), que imprime limpo.

### A descoberta: o par nunca rosqueava (v0.9)

Revisando o perfil no v0.9, encontramos um bug que existia **desde o v0.3**: o dente ocupava 55% do passo (16,5 mm) e o vão 45% (13,5 mm). Para um par rosquear, o dente precisa ser **menor que o vão** — com dente 16,5 > vão 13,5 o encaixe é impossível em qualquer fase de rotação. Os renders "montado" das versões anteriores mostravam as duas peças se intersectando (a fêmea é o negativo do cutter e na mesma fase os dentes dela ocupam os vãos do macho — o render parecia montado justamente porque as malhas se atravessavam com transparência); nunca houve checagem de interferência entre as peças.

Correção: `larg_groove` (vão no raio médio) passou de 13,5 para **15,5 mm** → dente 14,5 mm no raio médio, com ~0,5 mm de folga axial por flanco (típico de rosca FDM). A 30° de flanco, o dente afina na crista (13,1 mm) e engrossa na raiz (15,9 mm).

### Outras correções do encaixe (v0.9)

- **Raiz da fêmea com sinal errado** (`raio_raiz_f` era `−tol`): o dente da fêmea alcançava DENTRO do raio do macho. Agora `+tol` nos dois raios — folga radial real, e com o flanco V a folga radial vira **folga de flanco ~0,5 mm** (V 60° converte deslocamento radial em folga no flanco).
- **Piso plano no fundo do vão** (`rosca_fundo_flat = 0,3 mm`): o V inicial saiu com a malha fragmentada; o piso deixa a junção radial, a malha fecha limpa, e evita a ponta V na raiz.
- **Folga axial no fundo do recesso** (`fundo_extra = 1 mm`): prolongamento de furo liso Ø90 além da rosca — a fêmea assenta no ombro sem a ponta da espiga encostar no fundo.

### Validação do encaixe (v0.13)

Medido no STL exportado (OpenSCAD 2021.01 → trimesh):

- Macho, fêmea e conjunto **watertight**, 1 componente cada; zero penetração nos dois pares (distância com sinal máx ≈ 7×10⁻¹⁵ mm; o contato coplanar é só o encosto das faces no lábio central em z = 60 e z = 60,4, esperado).
- **Folga mínima superfície-superfície na zona rosqueada: 0,077 mm** (6 mil pontos por direção em cada par; mediana ~0,49 mm). É a mesma do v0.11 — a folga nominal no canto é 0,20 mm (ponta do dente da fêmea r = 45,0 × início do flanco do macho r = 44,8); a malha facetada consome ~0,12 mm. Dobrar a discretização da hélice (72 fatias/volta) sobe a medida só para 0,091 mm — não é suficiente para recuperar o nominal.
- **Furo livre**: seções em z = 10..119 dão r mínimo 28,00 mm → **Ø56 na altura dos 3 bosses** (eles correm o macho inteiro; fora dos bosses Ø80). A fêmea tem furo livre **Ø90** (ponta do dente r = 45).
- Filete v0.11: tangência exata aos círculos do boss (Ø16) e do furo (Ø80), 2 gussets de 4,19 mm² por boss; fatia z = 30 mostra os 3 bosses a 120° com filete e furo Ø3,4.
- Lábio central: fatia em z = 60,2 dá r máximo 51,8 → **Ø103,6**, espessura 0,4 mm (z = 60..60,4).

## Imagens (v0.13)

Prancha do estado atual (corte do conjunto montado + detalhe do lábio central + fatia da planta):

![Prancha do estado atual](media/acoplador-v13-estado-atual.png)

Corte axial do conjunto montado (macho laranja, duas fêmeas azuis, tirantes cinza):

![Corte axial do conjunto montado](media/acoplador-v13-corte-conjunto.png)

Explodido (macho duplo entre as duas fêmeas):

![Explodido](media/acoplador-v13-explodido.png)

Detalhe da junção central em corte (lado +X ampliado): lábio central 0,4 mm do macho entre as faces das duas fêmeas, lábios das fêmeas 0,4 mm, rosca engatada dos dois lados:

![Detalhe da junção](media/acoplador-v13-detalhe-lip.png)

Fatia z = 30 mm (planta) com um boss Ø16 + filete R3 + furo Ø3,4 (os três bosses ficam a 120° e correm o macho inteiro):

![Fatia do boss](media/acoplador-v13-fatia-boss.png)

Macho duplo e fêmea isolados (geometria v0.13):

![Macho duplo](media/acoplador-v13-macho.png)
![Fêmea](media/acoplador-v13-femea.png)
![Corte da fêmea](media/acoplador-v13-femea-corte.png)

## Estado das issues abertas

### #10 — rosca impressa se degrada na montagem (inserts de latão)

- **Aberta**; o v0.13 não muda o conceito da rosca estrutural — são **duas** roscas V 60° impressas por junta (60 mm de engate cada). O que mudou foi onde fica o volume: as fêmeas ficam nos tubos e o macho (120,4 mm) entre eles, rosqueado nas duas.
- **v0.14:** a trava de rosca usa **1 heatinsert M3 por espiga** (2 por junta), mas **só para o parafuso de trava**; a rosca estrutural V 60° continua impressa. A decisão da #10 (rosca impressa × inserts de latão para a união estrutural) segue aberta; os insertos da trava são um teste prático do heat-set no material do acoplador.
- Dados para a decisão: rosca V 60° (30° da radial), passo 30 mm, 2 voltas (60 mm) por lado; folga radial 0,5 mm; folga mínima medida na malha 0,077 mm.
- Alternativas em aberto: (a) manter a rosca impressa e validar em PETG/ABS com ciclos de montagem; (b) trocar a união por flanges com parafusos passantes + inserts de latão (muda o CAD e o conceito de centragem/vedação); (c) híbrido (inserts na fixação de módulos, rosca central mantida). Decisão do Angelo.

### #11 — parede fina acima dos parafusos (anel de reforço)

- **Aberta**; os parafusos voltaram a atravessar o macho **de ponta a ponta** (v0.13), como na v0.11. Parede do boss em volta do furo M3: **6,3 mm** radial (furo Ø3,4: borda r = 37,7; boss r = 44,0). Acima da cabeça (z = 115,4..120,4) a região é o rebaixo Ø6,1 aberto até a face; o material em volta do rebaixo no boss dá (16 − 6,1)/2 = **4,95 mm** de parede radial. As espigas têm **4,5 mm** de parede na raiz (Ø80 → Ø89) e 2,5 mm de dente; o lábio central tem 0,4 mm de espessura axial.
- O anel de reforço colado da #11 (para a parede fina do arranjo antigo) precisa ser redefinido para a geometria v0.13; a "parede acima dos parafusos" agora é o topo da espiga de cima (2 mm de margem acima da cabeça, rebaixo aberto). Decidir se a #11 é considerada resolvida pelo layout com tirantes de ponta a ponta ou se ainda pede anel.

## Histórico das versões (resumo)

- **v0.1**: tentativa com `threads.scad`; com Ø94 o polyhedron helicoidal se fragmenta. Abandonado.
- **v0.3**: rosca quadrada própria (linear_extrude + twist). Passo 8 mm, 7 voltas.
- **v0.4**: passo 16 mm, 4 voltas.
- **v0.5**: passo 30 mm com 2 voltas (decisão do Angelo).
- **v0.6**: tirantes anti-delaminação no macho; furo interno 84→80.
- **v0.7**: lábio de batente de colagem no macho e na fêmea; parede do tubo 2 mm.
- **v0.8**: chanfro de guia 45° (2 mm) no topo da rosca do macho e na boca do recesso da fêmea.
- **v0.9**: perfil **V 60°** + **encaixe corrigido** (dente 14,5 / vão 15,5; raiz da fêmea com +tol; piso plano; folga axial no fundo; validação de interferência).
- **v0.10**: boss **Ø16 uniforme** no corpo e na espiga; tirante+boss movidos para dentro (`boss_centro`/`tirante_r` derivados da raiz).
- **v0.11**: filete **côncavo na base do boss** (R3; 2 gussets por boss) — suaviza a costura, reduz concentração de tensão e melhora a impressão FDM.
- **v0.12**: **rosca dupla** — o corpo colado no tubo virou **miolo central** de 60 mm entre duas espigas rosqueadas (total 180 mm); cada tubo recebe uma fêmea; tirantes só no miolo (furo livre Ø80 nas espigas, Ø56 no miolo). Lábios de 1 mm; chanfro nas duas pontas.
- **v0.13**: **rosca dupla sem miolo e tirantes de ponta a ponta** — o miolo e os lábios de 1 mm saíram; o macho são duas espigas de 60 mm com lábio central de 0,4 mm (120,4 mm); lábio da fêmea 0,4 mm; tubos afastados 1,2 mm; tirantes/bosses de ponta a ponta (haste M3×115); furo montado Ø56 (bosses em todo o comprimento).
- **v0.14**: **trava de rosca radial** — parafuso M3×10 por fêmea (2 por junta, lados opostos), furo passante Ø3,4 na fêmea, heatinsert M3 (furo Ø4,0×6,0) nas duas espigas do macho a z = 15 / 90° (centro da crista), reforço Ø10 atrás do insert; 2 rasgos finos de 1×1×0,4 mm no lábio exposto da fêmea (90° e 180°) para a guia externa de furação. Tubo furado depois da colagem, a 14,6 mm da face do tubo.
- **v0.15**: **guia externa de furação** (`guia_furacao()`, ferramenta de bancada) — anel ID 104,4 / OD 118 × 24 mm, flange de encosto ID 101 apoiando no lábio da fêmea, 2 dentes (0,8×0,9×0,35) nos rasgos (90°/180°) e furo-guia Ø3,4 em z = 15 / 90° (14,6 mm da face do tubo), parede 6,8 mm; imprimível em pé sem suporte.

## Pendências

- [ ] **Imprimir o conjunto** (1 macho + 2 fêmeas) e testar rosqueamento: a folga mínima no STL é 0,077 mm (chute típico FDM); ajustar `rosca_tol`/`larg_groove` se preciso.
- [ ] Medir os tubos reais (ID/OD e espessura) e confirmar a profundidade de colagem das fêmeas em cada ponta.
- [ ] **Definir #10** (inserts de latão × rosca impressa) e **#11** (reforço) com o Angelo.
- [ ] Ensaio de carga da junta (axial e torque) e verificar delaminação com os tirantes de ponta a ponta.
- [ ] Conferir na peça impressa o lábio central de 0,4 mm e os lábios das fêmeas de 0,4 mm (0,4 = 1 camada com bico 0,4; se não sair definido, rever espessura/chanfro).
- [ ] Decidir M3 vs M4/M5; para M3 haste **115 mm** (M3×115); para M4/M5 conferir comprimento (furo/porca acompanham a tabela).
- [ ] **Imprimir e testar a guia v0.15**: encaixe no tubo real (folga 0,2 mm), dentes nos rasgos (folga 0,1), alinhamento do furo-guia com o furo da fêmea; ream o furo-guia com a broca Ø3,4 se a impressão fechar.
- [ ] Confirmar o **insert de latão M3** (OD 4,6 × 5,7 mm) e o **parafuso M3×10** reais; decidir se a cabeça allen fica externa no tubo ou se precisa de assento escariado/abaulado.
- [ ] **Imprimir e testar a trava**: furo da fêmea/tubo Ø3,4, instalar o heatinsert no reforço Ø10, aperto do M3×10 e ciclos de montagem — medir se o insert segura e se o lábio de 0,4 mm aguenta o rasgo.

## Ferramentas / como validar

- Export STL: OpenSCAD 2021.01 (AppImage extraído em `/opt/data/workspace/.scratch/squashfs-root/AppRun`, com `LD_LIBRARY_PATH=/opt/data/.scratch/libgl/usr/lib/x86_64-linux-gnu`).
- Medição/validação: trimesh (venv `/opt/data/.venvs/cad`, `env -u PYTHONPATH`): `is_watertight`, `split`, `volume`, seções, `proximity.closest_point`/`signed_distance`.
- Renders: z-buffer próprio (sem OpenGL) do `ys-s100l-case/tools/render_pecas.py`; o STL cortado em y = 0 dá a meia-seção.
- ⚠️ Preview rápido do OpenSCAD NÃO mostra a rosca direito; o que vale é o STL exportado (CGAL) e a medição.
