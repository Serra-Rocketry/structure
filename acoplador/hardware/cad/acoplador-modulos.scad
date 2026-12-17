// ============================================================================
// Acoplador de módulos — estrutura genérica Serra Rocketry (v0.15 — trava de rosca radial + guia externa de furação)
//
// Três peças que se acoplam (v0.14):
//   - MACHO DUPLO: duas espigas rosqueadas de 60 mm frente a frente (rosca
//                  para cima e para baixo) unidas por um LÁBIO CENTRAL de
//                  0,4 mm; os 3 tirantes M3 + bosses Ø16 correm o macho
//                  INTEIRO, de ponta a ponta. Rosqueia em duas fêmeas, não é
//                  colado em tubo. Cada espiga tem um furo radial Ø4,0×6,0
//                  para heatinsert M3 (atrás, um reforço Ø10 no furo Ø80).
//   - FÊMEA (x2): anel de 64 mm colado dentro de cada tubo, com lábio de
//                  0,4 mm na boca — uma fêmea na ponta de cada módulo.
//                  Cada fêmea tem um furo radial passante Ø3,4 (trava) e
//                  2 rasgos finos de 1 mm no lábio exposto (guia de furação).
//
// ⚠️ VALORES CHUTADOS — ajustar com as medidas reais.
// Falta: #10 (inserts de latão em geral) e reforço da região fina (#11);
// o insert/parafuso da trava (M3×10) é hipótese a confirmar com a equipe.
//
// HISTÓRICO de decisão técnica (2026-09-06):
//   - v0.1 usava threads.scad da equipe (altimeter-egg, Ryan Colyer CC0).
//     Com Ø94 + comprimento 54 o polyhedron helicoidal do lib se FRAGMENTA
//     (filetes soltos do núcleo; 23 volumes no macho sozinho) e o CGAL leva
//     10+ min. Testado: resolução 0.2→1.2 não resolve; tip cônica não é a
//     causa. Lib foi desenhado p/ parafusos pequenos (M3-M10).
//   - v0.3: rosca QUADRADA própria via linear_extrude(twist) — uma peça só,
//     resolução controlada, e perfil quadrado é melhor p/ FDM (flanco 90°
//     aguenta mais carga e delamina menos que V fino).
//   - v0.4: passo 8 → 16 mm (2×) — ângulo de hélice 3.1° (era 1.55°), filete
//     mais grosso e visível; 4 voltas × 16 = 64 mm de engate.
//   - v0.5: passo 16 → 30 mm c/ só 2 voltas (escolha do Angelo: ângulo >,
//     poucas voltas) — ângulo de hélice 5.8°, engate 60 mm, prof filete 2.5.
//   - v0.6: tirantes anti-delaminação SÓ no macho (Angelo: em FDM a adesão
//     entre camadas é o elo fraco — parafusos longitudinais costuram os
//     círculos das camadas XY, do corpo E da espiga). 3 bosses (protuberân-
//     cias suaves) na parede INTERNA a 120°, do corpo até quase o topo da
//     rosca. CABEÇA allen embutida no topo da espiga (margem_topo, fêmea
//     rosqueia por fora e não toca); PORCA travada em bolsão hex embutido na
//     coroa inferior (margem_fundo). Aperto pela chave allen no topo com a
//     fêmea desrosqueada. Tamanho é PARÂMETRO: parafuso_m = 3/4/5 (M3/M4/M5).
//     Furo interno 84→80 p/ dar parede (9.8mm) e reforçar a rosca.
//     Detalhes e motivação: ver acoplador-modulos.md
//   - v0.7: LÁBIO de batente de colagem (Angelo: "colocar um lábio bem fino,
//     p/ não entrar demais, na fêmea e no macho, p/ ajudar na hora de
//     colar"). Anel axial fino (labio_esp = 1mm; 0.4 possível) na borda
//     superior do corpo no ombro (macho) e na boca do recesso z=0 (fêmea).
//     OD do anel ≈ OD do tubo (103.6; tubo real ID 100/parede 2 = OD 104) →
//     flush por fora; o tubo encosta e trava a profundidade de colagem.
//   - v0.8: CHANFRO de guia 45° p/ facilitar o encontro/inserção (Angelo:
//     "um filete no topo da rosca, parte externa, e na parte de baixo da
//     fêmea, parte interna"). No MACHO: aresta externa do topo da espiga
//     (ponta entra afunilada); na FÊMEA: aresta interna da boca do recesso
//     (boca de sino). Tamanho paramétrico: chanfro_rosca = 2mm (45°).
//   - v0.9: PERFIL V 60° + ENCAIXE CORRIGIDO. (a) Angelo: perfil quadrado
//     (flanco 90°) é difícil de imprimir — flanco vira V 60° total (30° da
//     radial, rosca_ang_flank). (b) DESCOBERTA: desde o v0.3 o dente (55% do
//     passo) era MAIOR que o vão (45%) — par impossível de rosquear (renders
//     "montado" se intersectavam; nunca houve checagem de interferência).
//     Rebalanceado: vão 15.5 / dente 14.5 no raio médio (larg_groove 0.5167
//     do passo). (c) raio_raiz_f estava com SINAL ERRADO (−tol): fêmea com
//     dente alcançando DENTRO do raio do macho → agora +tol (folga radial
//     nos dois raios), e com o flanco V a folga radial vira folga axial de
//     flanco (~0.5mm). Validação nova: interferência/clearance entre o par.
//   - v0.9 (cont.): (d) malha do V inicial saiu FRAGMENTADA (7 comps) — slivers
//     de volume zero na junção flanco inclinado→núcleo. Fix: piso plano no
//     fundo do vão (rosca_fundo_flat, 0.3mm) — junção vira parede radial como
//     na v0.8, malha fecha limpa, e ainda evita ponta V na raiz (imprime
//     melhor). (e) folga axial no fundo do recesso (fundo_extra = 1mm de furo
//     liso Ø90): a fêmea assenta no ombro sem a ponta da espiga encostar no
//     fundo (recesso continua 2 voltas inteiras p/ o twist fechar). (f)
//     validação final por proximidade de malha na posição montada: sem
//     penetração; distância mínima 0.206mm = folga projetada da ponta do
//     dente da fêmea (r=45.0) ao início do flanco do macho (r=44.8).
//   - v0.10: BOSS Ø16 UNIFORME no corpo E na espiga (Angelo: "não tem lógica
//     uma parte mais fina"). A espiga era Ø9 p/ não invadir a raiz da rosca
//     (Ø89/2=44.5); com boss Ø16 centrado no tirante (r=40) o lado externo
//     iria a r=48, furando a rosca. Solução: mover tirante+boss p/ dentro —
//     boss_centro/tirante_r derivados da raiz (boss_centro = rosca_id/2 -
//     boss_d/2 - 0.5). M3: r=36 → boss outer 44 (0.5mm abaixo da raiz),
//     rosca intacta, furo central na altura dos bosses Ø56 (era Ø64/Ø71).
//     M4: r=35/Ø52, M5: r=34.25/Ø49. Removeu boss_esp_d (fim do Ø9).
//   - v0.11: FILETE CÔNCAVO na base do boss (Angelo: transição abrupta onde o
//     boss encontra a parede interna do furo). Como boss e furo são uniformes
//     ao longo do eixo, o filete é feito no perfil 2D e extrudado: arco de
//     raio boss_fil (3mm) tangente externamente ao círculo do boss e
//     internamente ao círculo do furo, preenchendo o canto côncavo da costura
//     (2 gussets por boss). Módulo boss_extrudado(); não toca a raiz da rosca
//     nem o furo do tirante.
//   - v0.12: ROSCA DUPLA (Angelo). O corpo liso do macho que era colado dentro
//     do tubo A virou o MIOLO central entre DUAS espigas rosqueadas (60 mm
//     cada): rosca para cima e para baixo. Cada tubo recebe uma FÊMEA. O
//     miolo (60 mm) mantém os 3 tirantes M3 + bosses Ø16 com filete R3
//     (v0.11) e permitia imprimir o macho em pé. (Na v0.13 o miolo saiu.)
//   - v0.13: (Angelo) ROSCA DUPLA SEM MIOLO e TIRANTES DE PONTA A PONTA. O
//     miolo de 60 mm e os lábios de 1 mm saíram: o macho são duas espigas de
//     60 mm encostadas (total 120,4 mm = 60 + lábio central 0,4 + 60). O
//     LÁBIO CENTRAL (0,4 mm, OD 103,6) é o único lábio do macho: marca o meio
//     das duas roscas e denuncia se alguma fêmea não rosqueou até o fim. O
//     lábio da fêmea (boca) caiu de 1 para 0,4 mm. Os 3 tirantes/bosses
//     voltam a atravessar o macho INTEIRO (como v0.11; haste ~115 mm, M3×115)
//     — com o miolo só seguravam o meio e a peça ficava frágil. Com os bosses
//     nas espigas, o furo livre montado volta a Ø56 (a fêmea sozinha é Ø90).
//     Montado: tubos afastados ~1,2 mm (lábio fêmea 0,4 + lábio central 0,4
//     + lábio fêmea 0,4).
//   - v0.14: TRAVA DE ROSCA RADIAL (Angelo). Depois de rosquear, o macho e a
//     fêmea não podem girar: um parafuso M3 radial por fêmea (2 por junta,
//     em lados opostos) entra de fora do tubo -> furo passante Ø3,4 na fêmea
//     -> heatinsert M3 no macho (furo Ø4,0×6,0; insert OD 4,6×5,7) a z=15 da
//     boca/base, azimute 90° (centro da crista do macho; fase 180° do twist).
//     Atrás do insert, reforço Ø10 dentro do furo Ø80 (não altera o furo
//     livre mínimo Ø56). O tubo é furado depois de colar a fêmea, com uma
//     guia externa que se alinha pelos 2 rasgos finos (1,0 mm de largura ×
//     1,0 mm radial × 0,4 axial) no lábio exposto da fêmea: um no azimute do
//     furo (90°) e outro a 90° dele (180°) — anti-virada da guia. O parafuso
//     é M3×10 (cabeça allen na superfície externa do tubo); ver doc.
//   - v0.15: GUIA EXTERNA DE FURAÇÃO (módulo `guia_furacao()`; ferramenta de
//     bancada, não voa). Anel ID 104,4 / OD 118 × 24 mm que abraça o tubo e
//     encosta na face do lábio da fêmea: flange ID 101 (z=-2..0) dá o axial
//     e 2 dentes (0,8×0,9×0,35) entram nos rasgos (90°/180°) — antirrotação.
//     Furo-guia Ø3,4 radial em z=15/90° (14,6 mm da face do tubo), parede
//     6,8 mm; imprime em pé, sem suporte. Furar o tubo pela guia depois de
//     colar a fêmea; o furo Ø3,4 da fêmea já está pronto.
// ============================================================================

// ---------- CONFIG (editar aqui) ----------
tipo_encaixe = "rosca"; // opção de acoplamento: "rosca" (implementado) | "baioneta" (FUTURO)

od_peca      = 99.6; // OD do acoplador [mm] — hipótese: entra no tubo (ID do tubo = 100, folga p/ cola)
furo_interno = 80;   // furo interno contínuo [mm] — passagem; v0.6: 84→80 p/ dar parede
                     // (9.8mm) pros tirantes M3 e reforçar a rosca (raiz Ø89 → parede 4.5mm)
comp_femea   = 64;   // corpo da fêmea (região que fica colada no tubo) [mm] — 60 recesso + 4 parede

// ---------- Lábios (v0.7; v0.13: 0,4 mm) ----------
// Anel fino na boca da fêmea: na hora de colar, o tubo encosta no lábio e
// NÃO deixa a fêmea entrar demais (profundidade de colagem definida). Desde a
// v0.13 a espessura axial é 0,4 mm (Angelo) — mínimo de 1 parede FDM, o
// lábio serve só para marcar a face. OD vai até perto do OD do tubo (flush).
// O MACHO não tem lábio de colagem: tem SÓ o lábio central de 0,4 mm entre as
// duas roscas (marcador do meio; ver macho()).
labio_on      = true;   // false p/ omitir o lábio da fêmea
labio_esp     = 0.4;    // espessura AXIAL do lábio [mm] (0.4 = 1 parede)
tubo_id       = 100;    // ID do tubo [mm] (folga de cola vs OD da peça 99.6)
tubo_parede   = 2.0;    // parede do tubo [mm] — REAL (Angelo, 2026-09-06)
tubo_od       = tubo_id + 2 * tubo_parede;  // OD do tubo [mm] (= 104)
labio_od      = tubo_od - 0.4;  // OD do lábio [mm] (103.6) — flush com o tubo
                                // menos folga p/ nunca passar do OD real

// Trava de rosca (v0.14) — Angelo: depois de rosquear o macho, um parafuso
// radial TRAVA a rosca (não é só prender a fêmea no tubo): entra de fora do
// tubo -> furo passante na fêmea -> heatinsert no macho. Um parafuso por
// fêmea (2 por junta, em lados opostos no conjunto montado). O tubo é furado
// DEPOIS de colar a fêmea, com uma guia externa que se alinha por 2 rasgos
// finos no lábio da fêmea (única parte dela exposta fora do tubo).
trava_on      = true;   // false p/ gerar como v0.13 (sem trava/rasgos)
trava_m       = 3;      // parafuso da trava: M3 (ver trava_furo_d/paraf_compr)
trava_furo_d  = 3.4;    // furo passante na fêmea (e no tubo, feito pela guia) [mm]
trava_ang     = 90;     // azimute do furo/insert no frame local de cada peça [°]
                        // (90° em z=15 cai no centro da crista do macho)
trava_z       = 15;     // distância axial da boca da fêmea / base da espiga [mm]
insert_od     = 4.6;    // insert de latão M3 (heat-set): OD do insert [mm]
insert_furo_d = 4.0;    // furo impresso p/ heat-set M3 (OD 4.6) [mm]
insert_prof   = 6.0;    // profundidade do furo do insert [mm] (insert 5.7)
insert_pad_d  = 10.0;   // Ø do reforço local atrás do insert (entra no furo) [mm]
trava_paraf_comp = 10;  // comprimento do parafuso M3 sob a cabeça [mm] — M3×10
rasgo_larg    = 1.0;    // largura circunferencial do rasgo no lábio [mm]
rasgo_prof    = 1.0;    // profundidade radial do rasgo (a partir do OD) [mm]
rasgo_ang     = [0, 90];// rasgos (relativos ao furo): um no furo + um a 90°

// Guia externa de furação (v0.15) — FERRAMENTA DE BANCADA (não voa).
// Abraça o tubo OD 104 e encosta na face do lábio da fêmea; 2 dentes entram
// nos 2 rasgos do lábio (indexação angular) e um furo-guia Ø3,4 no azimute do
// furo da fêmea, a z=15 da boca (=14,6 mm da face do tubo), guia a broca no
// tubo já colado. Segue o estilo da guia externa do RBF (ID 104,4; desliza no
// tubo; imprimir em pé, sem suporte; ream com a broca se fechar).
guia_folga       = 0.2;   // folga radial no OD do tubo (ID = 104,4) [mm]
guia_parede      = 7.0;   // parede do anel (OD = 118) — 6,8 mm de furo-guia
guia_comp        = 24.0;  // comprimento do anel a partir da face do lábio [mm]
guia_flange_esp  = 2.0;   // espessura do flange de encosto (z<0) [mm]
guia_flange_id   = 101.0; // ID do flange (encosta no lábio: r 50,5..51,8) [mm]
guia_furo_d      = trava_furo_d; // furo-guia da broca = Ø3,4 do tubo/fêmea
guia_dente_larg  = 0.8;   // largura circ. do dente (rasgo 1,0; folga 0,1/lado)
guia_dente_alt   = 0.35;  // altura axial do dente (rasgo 0,4; folga 0,05)
guia_dente_prof  = 0.9;   // prof. radial do dente (rasgo 1,0; folga 0,1 total)

// Tirantes anti-delaminação (SÓ no macho) — ver histórico v0.6 no topo
// 3 bosses (protuberâncias suaves) na parede INTERNA, a 120°, do corpo até
// quase o topo da ROSCA (costuram as camadas do corpo E da espiga). CABEÇA
// allen embutida no topo da espiga, N mm abaixo da face (margem_topo —
// acabamento; fêmea rosqueia por fora e não toca); PORCA travada em bolsão
// hexagonal embutido na coroa inferior (margem_fundo). Aperto: chave allen
// pelo topo da espiga com a fêmea desrosqueada. Parafuso rosca total longo
// (barra roscada + porca ou DIN912 rosca total).
parafuso_m    = 3;    // tirante: 3 = M3, 4 = M4, 5 = M5 (parâmetro!)
margem_topo   = 2.0;  // cabeça fica N mm abaixo da face do topo da espiga [mm]
margem_fundo  = 1.0;  // porca fica N mm acima da coroa inferior [mm]

// Tabela por tamanho — índice [parafuso_m - 3]:
//   M3          M4          M5
pf_furo     = [ 3.4,       4.5,       5.5    ][parafuso_m - 3]; // furo passante (broca)
pf_cabeca_d = [ 5.5,       7.0,       8.5    ][parafuso_m - 3]; // Ø cabeça allen DIN912
pf_cabeca_h = [ 3.0,       4.0,       5.0    ][parafuso_m - 3]; // altura da cabeça
pf_porca_s  = [ 5.5,       7.0,       8.0    ][parafuso_m - 3]; // porca across flats
pf_porca_h  = [ 2.4,       3.2,       4.0    ][parafuso_m - 3]; // altura da porca
// boss do CORPO e da ESPIGA: MESMO diâmetro (v0.10 — Angelo: "não tem lógica
// uma parte mais fina"). Antes a espiga era Ø9 p/ não invadir a raiz da rosca
// (Ø89/2=44.5); com boss Ø16 centrado no tirante ele invadiria a rosca.
// Solução (v0.10): mover tirante+boss p/ dentro — boss_centro/tirante_r são
// DERIVADOS da raiz da rosca (ver bloco "rosca" abaixo). Aqui só o Ø do boss
// e a contagem.
boss_d      = [16.0,      18.0,      19.5   ][parafuso_m - 3]; // Ø boss [mm] (corpo = espiga)
parafuso_n  = 3;     // nº de tirantes (120° entre si)
boss_fil    = 3.0;   // filete côncavo na BASE do boss (onde ele encontra a
                     // parede interna do furo Ø80) — arco tangente ao círculo
                     // do boss e ao círculo do furo, extrudado (v0.11). 0 desliga.

// Rosca — QUADRADA, grossa e robusta (impressão FDM)
// ⚠️ OpenSCAD: linear_extrude com twist só fecha a malha com NÚMERO INTEIRO
//    de voltas (bug: volta fracionária deixa mesh aberta). Por isso o
//    comprimento da rosca é derivado de voltas × passo, não livre.
// v0.4: passo 16 (2× o v0.3) p/ ângulo de hélice mais visível e filete
//       mais grosso; 4 voltas × 16 = 64 mm de engate (v0.3: 7 × 8 = 56).
// v0.5: passo 30 com 2 voltas (poucas, decidido c/ Angelo) — ângulo de
//       hélice 5.8° (visível); engate 2 × 30 = 60 mm; prof do filete 2.5.
passo_rosca  = 30;    // passo [mm] — grosso, ângulo de hélice visível
voltas_rosca = 2;     // voltas da rosca (inteiro!) — 2 × 30 = 60 mm
espiga_comp  = voltas_rosca * passo_rosca;  // comprimento rosqueado de CADA ponta [mm]
z_lab0       = espiga_comp;                  // face de baixo do lábio central (= base da espiga de baixo)
z_lab1       = z_lab0 + labio_esp;           // face de cima do lábio central (= base da espiga de cima)
alt_macho    = 2 * espiga_comp + labio_esp;  // comprimento total do macho duplo (120.4)
rosca_od     = 94;    // diâmetro de crista da rosca macho [mm]
rosca_prof   = 2.5;   // profundidade radial do filete [mm]
rosca_id     = rosca_od - 2 * rosca_prof;  // diâmetro de raiz (derivado) [mm]

// Centro do boss / furo do tirante — derivado da raiz da rosca (v0.10):
// o boss Øboss_d centrado no tirante não pode invadir a raiz da rosca
// (rosca_id/2 = 44.5). boss_centro = rosca_id/2 - boss_d/2 - 0.5 → o lado
// externo do boss fica 0.5mm ABAIXO da raiz e não toca a rosca.
//   M3: 44.5 - 8.0  - 0.5 = 36.0  → boss outer 44.0, furo central Ø56
//   M4: 44.5 - 9.0  - 0.5 = 35.0  → furo central Ø52
//   M5: 44.5 - 9.75 - 0.5 = 34.25 → furo central Ø49
boss_centro = rosca_id / 2 - boss_d / 2 - 0.5;
tirante_r   = boss_centro;
// v0.9: VÃO (largura axial do groove no RAIO MÉDIO) = 15.5 → DENTE 14.5.
// Antes era 0.45×passo = 13.5 (dente 16.5 > vão 13.5 = IMPOSSÍVEL de rosquear).
larg_groove  = passo_rosca * 0.5167;  // vão no raio médio [mm] (=15.5)
rosca_ang_flank = 30;  // flanco [graus] da radial: 0 = quadrada (v0.8),
                       // 30 = V 60° total (v0.9). V dá folga de flanco com a
                       // folga radial e imprime melhor que parede a 90°.
rosca_tol    = 0.5;   // folga radial do par [mm] (era 0.4). Com flanco V 30°,
                       // vira ~0.5mm de folga axial por flanco (folga FDM típica).
rosca_fundo_flat = 0.3; // piso plano no fundo do vão [mm] — evita ponta V na
                        // raiz (imprime melhor) e mantém a junção flanco→piso
                        // radial, que fecha malha sem slivers. 0.3 (era 0.5):
                        // 0.5 fazia o flanco começar em r=45.0 = raio da ponta
                        // do dente da fêmea (contato linha a linha)
recesso_prof = espiga_comp;  // profundidade ROSQUEADA da fêmea [mm]
                             // (= 60 = 2 voltas inteiras — twist fecha). A
                             // FOLGA AXIAL de 1mm fica num prolongamento de
                             // furo liso Ø90 no fundo (fundo_extra abaixo),
                             // p/ a ponta da espiga não encostar no fundo.
fundo_extra  = 1;     // folga axial no fundo do recesso [mm]: prolongamento
                      // de furo liso Ø90 além da rosca — a espiga (2 voltas =
                      // 60mm) assenta sem a ponta encostar no fundo

// Chanfro de guia (v0.8) — 45° nas duas pontas, p/ facilitar encontro/inserção
chanfro_on    = true;  // false p/ desligar (v0.7)
chanfro_rosca = 2.0;   // chanfro 45° [mm]: topo da rosca do macho (aresta
                       // externa da ponta) + boca do recesso da fêmea (aresta
                       // interna, z=0). ⚠️ na fêmea não passar da parede da
                       // boca (2.4mm sem lábio; com lábio vira 2.4 no aro).

// Visualização
exploded      = true;  // true: peças separadas no eixo Z
sep           = 100;   // distância de separação [mm] (2 fêmeas + macho de 180)
somente_macho = false; // DEBUG: true exporta só o macho (isolar problema de malha)

$fn_res = 96;  // resolução das superfícies curvas

// ============================================================================
// BAIONETA — ACOPLAMENTO ALTERNATIVO (FUTURO, NÃO IMPLEMENTADO)
// ============================================================================
// Ideia: em vez de rosca helicoidal, encaixe de baioneta (puxa-e-gira):
//   - macho: espiga com PINOS radiais (2 ou 3)
//   - fêmea: boca com RANHURAS em L (entrada axial + giro de ~90° que trava)
// Vantagem: montagem mais rápida em campo, sem rosquear N voltas; menos
// desgaste por fricção do filete (relacionado à #10).
// Parâmetros a definir quando implementar (esqueleto):
//   // qtd_pinos      = 3;         // pinos na espiga (120° entre si)
//   // pino_d         = 6;         // diâmetro do pino [mm]
//   // ranhura_larg   = pino_d + 0.6;  // largura da ranhura [mm]
//   // ranhura_axial  = 20;        // trecho axial de entrada [mm]
//   // ranhura_giro   = 90;        // arco de giro até travar [graus]
//   // trava_alt      = 2;         // relevo/ressalto no fim do giro (clique)
// Nota: pino pode ser impresso junto (risco de cisalhamento) ou insert
// metálico passante (#10 já prevê inserts de latão — avaliar pino metálico).
// Módulos a criar (quando implementar):
//   module macho_baioneta()  { ... }   // espiga + pinos
//   module femea_baioneta()  { ... }   // boca + ranhuras em L (rotate_extrude p/ arco)
// ============================================================================

// ---------- Módulos ----------
module anel(od, id, h) {
    difference() {
        cylinder(d = od, h = h, $fn = $fn_res);
        translate([0, 0, -0.1])
            cylinder(d = id, h = h + 0.2, $fn = $fn_res);
    }
}

// Cilindro RADIAL (eixo no plano XY, apontando para o azimute ang):
// diâmetro d, de r0 a r1 a partir do eixo Z, na altura z.
// Usado nos furos/insert da trava e no reforço do macho (v0.14).
module radial_cil(d, r0, r1, z, ang) {
    translate([0, 0, z])
        rotate([0, 0, ang])
            translate([r0, 0, 0])
                rotate([0, 90, 0])
                    cylinder(d = d, h = r1 - r0, $fn = 48);
}

// ---------------------------------------------------------------------------
// ROSCA QUADRADA (uma partida) — módulo próprio (ver histórico no topo).
//
// Gera um CILINDRO rosqueado: disco de raio_crista com RANHURA helicoidal
// quadrada (setor anular removido com arcos de verdade, do raio_raiz até a
// crista, girado por linear_extrude com twist). A secção NÃO tem furo
// interno nem usa circle() com T-junctions: o contorno é um polígono único
// (arco externo + arco interno + 2 raios) — malha fecha. O furo central é
// removido depois com difference() de um cilindro concêntrico simples.
//
// raio_crista  : raio externo do filete (topo)
// raio_raiz    : raio do fundo da ranhura (a partir daqui o material é cheio)
// alt          : comprimento do trecho rosqueado (Nº INTEIRO de voltas)
// passo        : avanço axial por volta completa [mm]
// groove_ax    : largura axial da ranhura helicoidal [mm] (< passo)
// ---------------------------------------------------------------------------

// Amostra um arco de raio r entre a0..a1 (graus) em n segmentos — devolve
// n pontos SEM o ponto final (o próximo trecho começa onde este terminou).
function pts_arco(r, a0, a1, n) = [
    for (i = [0:n - 1])
        let(a = a0 + (a1 - a0) * i / n)
            [r * cos(a), r * sin(a)]
];

// Amostra a parede do FLANCO de (r0,a0) até (r1,a1) com θ linear em r:
// o flanco 3D (depois do twist) fica com inclinação constante (perfil V reto).
// Devolve n pontos SEM o ponto final (junção sem duplicata).
function pts_flank(r0, a0, r1, a1, n) = [
    for (i = [0:n - 1])
        let(t = i / n,
            r = r0 + (r1 - r0) * t,
            a = a0 + (a1 - a0) * t)
            [r * cos(a), r * sin(a)]
];

module cilindro_roscado(raio_crista, raio_raiz, alt, passo, groove_ax) {
    // Perfil do filete (v0.9): flanco inclinado `rosca_ang_flank`° da radial
    // (0 = quadrado; 30 = V 60° total). O vão tem `groove_ax` de largura
    // AXIAL no RAIO MÉDIO; com o flanco inclinado ele alarga na crista e
    // estreita na raiz (dente trapezoidal: mais fino em cima, mais grosso na
    // base — imprime sem parede a 90°). O vão tem PISO PLANO na raiz
    // (`rosca_fundo_flat`): evita ponta V no fundo (melhor p/ FDM e
    // resistência) e mantém a junção flanco→piso radial (malha sem slivers).
    ang_flank = rosca_ang_flank;
    d_r   = raio_crista - raio_raiz;              // profundidade radial
    raio_m = (raio_crista + raio_raiz) / 2;       // raio médio (largura = groove_ax)
    ang_m = 360 * groove_ax / passo;              // largura angular do vão no raio médio
    // variação angular de cada flanco da raiz → crista (largura do vão cresce 2×)
    d_ang = d_r * tan(ang_flank) * 360 / passo;
    // limites angulares do vão (centrado em ang_m/2), na crista e na raiz
    aC0 = ang_m / 2 - (ang_m + d_ang) / 2;   // crista: início do vão (pode ser <0)
    aC1 = ang_m / 2 + (ang_m + d_ang) / 2;   // crista: fim do vão
    flat  = rosca_fundo_flat;                // piso plano do vão (na raiz)
    rf    = raio_raiz + flat;                // raio onde o flanco termina (acima do piso)
    shift = d_ang * (1 - flat / d_r);        // deslocamento angular do flanco até o piso
    aLf   = aC0 + shift;                     // lado baixo do vão no fim do flanco
    aHf   = aC1 - shift;                     // lado alto do vão no fim do flanco
    voltas = alt / passo;
    slices = ceil(voltas) * 36;  // 36 fatias por volta (~10°) — fechamento ok

    // amostragem ~3° nos arcos do corpo (crista/piso) e ~0.4mm nas paredes
    n_ext   = max(8, ceil((aC0 + 360 - aC1) / 3));
    n_floor = max(8, ceil((aHf - aLf) / 3));
    n_w     = max(4, ceil((d_r - flat) / 0.4));

    // Laço único (CCW): corpo na crista → flanco inclinado desce → parede
    // radial até o piso → piso (arco na raiz) → parede radial sobe → flanco
    // inclinado sobe → fecha. As paredes radiais do piso seguem o padrão da
    // rosca quadrada (v0.8), que fecha malha sem slivers.
    secao_pts = concat(
        pts_arco(raio_crista, aC1, aC0 + 360, n_ext),
        pts_flank(raio_crista, aC0 + 360, rf, aLf + 360, n_w),
        [[rf * cos(aLf + 360), rf * sin(aLf + 360)],
         [raio_raiz * cos(aLf + 360), raio_raiz * sin(aLf + 360)]],
        pts_arco(raio_raiz, aLf + 360, aHf + 360, n_floor),
        [[raio_raiz * cos(aHf + 360), raio_raiz * sin(aHf + 360)],
         [rf * cos(aHf + 360), rf * sin(aHf + 360)]],
        pts_flank(rf, aHf + 360, raio_crista, aC1 + 360, n_w)
    );

    linear_extrude(height = alt, twist = voltas * 360, slices = slices,
                   convexity = 10)
        polygon(points = secao_pts);
}

// ---------------------------------------------------------------------------
// FILETE NA BASE DO BOSS (v0.11) — suaviza a transição onde o boss Øboss_d
// encontra a parede interna do furo Øfuro_interno.
//
// Como boss e furo são ambos uniformes ao longo do eixo, o filete é feito no
// PERFIL 2D (seção transversal) e extrudado junto com o boss: um arco de
// circunferência (raio `boss_fil`) tangente ao círculo do boss (externamente)
// e ao círculo do furo (internamente), que preenche o canto côncavo da costura.
//
// Geometria (frame do eixo, furo centrado na origem, boss a +X):
//   boss:  círculo raio b = boss_d/2, centro (c,0), c = boss_centro
//   furo:  círculo raio R = furo_interno/2, centro (0,0)
//   filete: círculo raio f = boss_fil, centro (xf, ±yf)
//     xf = [c² - (b+f)² + (R-f)²] / (2c)   (tangente externa ao boss, interna ao furo)
//     yf = sqrt((R-f)² - xf²)
//   Cada "gusset" (material adicionado no canto) é o polígono limitado por:
//     arco do filete  (do ponto de tangência no furo ao ponto de tangência no boss)
//     arco do boss    (do ponto de tangência ao ombro = interseção boss×furo)
//     arco do furo    (do ombro ao ponto de tangência)
// ---------------------------------------------------------------------------
function pts_arc_center(cx, cy, r, a0, a1, n) = [
    for (i = [0:n])
        let(a = a0 + (a1 - a0) * i / n)
            [cx + r * cos(a), cy + r * sin(a)]
];

// Como pts_arc_center, mas pula o primeiro ponto (i=1..n) — p/ arcos que
// continuam a partir do ponto final do arco anterior (sem duplicar vértice).
function pts_arc_center_cont(cx, cy, r, a0, a1, n) = [
    for (i = [1:n])
        let(a = a0 + (a1 - a0) * i / n)
            [cx + r * cos(a), cy + r * sin(a)]
];

function gusset_pts(sign) = let(
    c = boss_centro, b = boss_d / 2, R = furo_interno / 2, f = boss_fil,
    xf = (c*c - (b+f)*(b+f) + (R-f)*(R-f)) / (2*c),
    yf = sign * sqrt(max(0, (R-f)*(R-f) - xf*xf)),
    Sx = (R*R + c*c - b*b) / (2*c),
    Sy = sign * sqrt(max(0, R*R - Sx*Sx)),
    n  = 20
) concat(
    // arco do filete: tangência no furo → tangência no boss (centro (xf,yf))
    pts_arc_center(xf, yf, f, atan2(yf, xf), atan2(-yf, c - xf), n),
    // arco do boss: tangência → ombro (centro (c,0))
    pts_arc_center_cont(c, 0, b, atan2(yf, xf - c), atan2(Sy, Sx - c), n),
    // arco do furo: ombro → tangência (centro (0,0))
    pts_arc_center_cont(0, 0, R, atan2(Sy, Sx), atan2(yf, xf), n)
);

// Boss com filete na base — secção (círculo + 2 gussets) extrudada em h.
module boss_extrudado(h) {
    linear_extrude(height = h, convexity = 10) {
        union() {
            translate([boss_centro, 0]) circle(d = boss_d, $fn = $fn_res);
            if (boss_fil > 0) {
                polygon(points = gusset_pts(1));
                polygon(points = gusset_pts(-1));
            }
        }
    }
}

// ---------------------------------------------------------------------------
// ESPIGA ROSQUEADA (uma ponta do macho) — módulo local, z 0..espiga_comp:
// base em z=0 (twist 0) → ponta em z=espiga_comp (twist 360*voltas).
// A ponta recebe o chanfro de guia 45° (chanfro_rosca). O furo central Ø80
// atravessa a espiga (SEM bosses: a passagem livre fica Ø80).
// A espiga de BAIXO é este mesmo módulo girado 180° em X (a fêmea
// correspondente também é virada, então o encaixe continua casando).
// ---------------------------------------------------------------------------
module chanfro_ponta_espiga() {
    s      = chanfro_rosca;
    R      = rosca_od / 2;               // crista da rosca macho
    z_topo = espiga_comp;                // ponta da espiga (local)
    translate([0, 0, z_topo - s])
        difference() {
            cylinder(d = 2 * R + 0.2, h = s + 0.2, $fn = $fn_res);
            cylinder(d1 = 2 * R, d2 = 2 * (R - s), h = s, $fn = $fn_res);
        }
}

module espiga_roscada() {
    difference() {
        difference() {
            cilindro_roscado(rosca_od / 2, rosca_id / 2,
                             espiga_comp, passo_rosca, larg_groove);
            translate([0, 0, -0.1])
                cylinder(d = furo_interno, h = espiga_comp + 0.3, $fn = $fn_res);
        }
        if (chanfro_on)
            chanfro_ponta_espiga();
    }
}

// ---------------------------------------------------------------------------
// TRAVA DE ROSCA (v0.14) — furo/insert radial no macho + reforço atrás dele.
// O furo do insert fica no mesmo z/azimute em que a fêmea tem o furo passante
// (trava_z=15, trava_ang=90): nesse ponto o macho está na CRISTA da rosca
// (fase 180° do twist), então o furo abre na superfície Ø94 e desce 6 mm.
// O reforço (insert_pad_d=10) entra no furo central Ø80 atrás do insert para
// dar parede ao heat-set; não toca a rosca nem os 3 bosses/tirantes.
// ---------------------------------------------------------------------------
module trava_pad_macho() {
    for (lado = [0:1]) {
        if (lado == 0)
            translate([0, 0, z_lab1 - 0.01])
                radial_cil(insert_pad_d, furo_interno/2 - 4,
                           furo_interno/2 + 2, trava_z, trava_ang);
        else
            translate([0, 0, z_lab0 + 0.01])
                rotate([180, 0, 0])
                    radial_cil(insert_pad_d, furo_interno/2 - 4,
                               furo_interno/2 + 2, trava_z, trava_ang);
    }
}

module trava_cut_macho() {
    r_bot  = rosca_od/2 - insert_prof;   // fundo do furo do insert (r=41)
    r_fora = rosca_od/2 + 2;             // sai da superfície (r=49)
    for (lado = [0:1]) {
        if (lado == 0)
            translate([0, 0, z_lab1 - 0.01])
                radial_cil(insert_furo_d, r_bot, r_fora,
                           trava_z, trava_ang);
        else
            translate([0, 0, z_lab0 + 0.01])
                rotate([180, 0, 0])
                    radial_cil(insert_furo_d, r_bot, r_fora,
                               trava_z, trava_ang);
    }
}

// ---------------------------------------------------------------------------
// MACHO DUPLO (v0.13): duas espigas rosqueadas de 60 mm frente a frente, com
// um LÁBIO CENTRAL de 0,4 mm entre elas (marcador do meio: se uma fêmea não
// rosqueou até o fim, aparece o vão ao lado do lábio). O lábio tem OD 103,6
// (labio_od) e o furo Ø80, como uma arruela entre as duas roscas.
// Os 3 bosses/tirantes correm o macho INTEIRO (como v0.11): com o miolo só
// seguravam o meio e a peça ficava frágil.
// ---------------------------------------------------------------------------
module macho() {
    difference() {
        union() {
            // lábio central entre as duas roscas (0,4 mm)
            translate([0, 0, z_lab0])
                anel(labio_od, furo_interno, labio_esp);

            // 3 bosses (120°) + filete côncavo na base (v0.10/v0.11), do
            // início ao fim do macho: costuram as camadas das duas espigas.
            for (i = [0:parafuso_n - 1]) {
                ang = i * 360 / parafuso_n;
                rotate([0, 0, ang])
                    boss_extrudado(alt_macho);
            }

            if (tipo_encaixe == "rosca") {
                // espiga de cima: base em z_lab1, ponta em z_lab1+espiga_comp
                translate([0, 0, z_lab1 - 0.01])
                    espiga_roscada();
                // espiga de baixo: mesma peça girada 180° em X (base em z_lab0,
                // ponta em z=0); o twist gira junto → casa com a fêmea virada.
                translate([0, 0, z_lab0 + 0.01])
                    rotate([180, 0, 0])
                        espiga_roscada();
            }
            if (tipo_encaixe == "rosca" && trava_on)
                trava_pad_macho();

            // TODO(baioneta): if (tipo_encaixe == "baioneta") { macho_baioneta(); }
        }

        // Tirantes de ponta a ponta (ver tirantes_macho)
        tirantes_macho();

        // Trava de rosca (v0.14): furo radial do heatinsert nas duas espigas
        if (tipo_encaixe == "rosca" && trava_on)
            trava_cut_macho();
    }
}

// Tirantes anti-delaminação do MACHO (v0.13: de ponta a ponta, como v0.11):
// 3 parafusos longitudinais (M3/M4/M5, ver parafuso_m) atravessam o macho
// INTEIRO (120,4 mm: as duas espigas + o lábio central) no centro de cada
// boss. Motivo (impressão 3D): as camadas FDM empilhadas em Z são o elo
// fraco; os tirantes comprimem TODAS as camadas do macho contra a
// delaminação e permitem imprimir o macho em pé (eixo Z = eixo das roscas),
// a posição mais fácil. CABEÇA allen embutida no topo da espiga de cima
// (margem_topo abaixo da face; acesso pelo furo com a fêmea desrosqueada);
// PORCA travada em bolsão hexagonal embutido na coroa inferior (margem_fundo;
// acesso pelo furo da espiga de baixo). Parafuso de rosca total, broca
// pf_furo — haste de ~115 mm (M3×115, ver doc).
module tirantes_macho() {
    topo_furo = alt_macho - margem_topo;   // onde a haste termina (z=118,4)
    for (i = [0:parafuso_n - 1]) {
        ang = i * 360 / parafuso_n;
        translate([tirante_r * cos(ang), tirante_r * sin(ang), 0]) {
            // furo longitudinal de ponta a ponta (z=0..topo_furo)
            cylinder(d = pf_furo, h = topo_furo + 0.2, $fn = 32);
            // rebaixo da CABEÇA allen no topo da espiga de cima
            translate([0, 0, topo_furo - pf_cabeca_h])
                cylinder(d = pf_cabeca_d + 0.6,
                         h = pf_cabeca_h + margem_topo + 0.2, $fn = 32);
            // bolsão HEXAGONAL da porca na coroa inferior (abre na face z=0)
            translate([0, 0, -0.05])
                cylinder(d = (pf_porca_s + 0.4) / cos(30),
                         h = pf_porca_h + margem_fundo + 0.1, $fn = 6);
        }
    }
}

// Chanfro de guia 45° na BOCA do recesso da fêmea (z=0, aresta INTERNA) —
// alarga a entrada (boca de sino) p/ o macho encontrar o furo com folga.
// Cutter = cone (Ø alargado na face → Ø da crista interna em chanfro_rosca).
module chanfro_boca_femea() {
    s     = chanfro_rosca;
    R_int = rosca_od / 2 + rosca_tol;   // crista da rosca INTERNA (fêmea)
    translate([0, 0, -0.05])
        cylinder(d1 = 2 * (R_int + s), d2 = 2 * R_int,
                 h = s + 0.05, $fn = $fn_res);
}

module femea() {
    if (tipo_encaixe == "rosca") {
        // Boca (base, virada p/ baixo) com rosca interna:
        // subtrai o mesmo cilindro rosqueado, alargado pela folga radial.
        // (o cilindro cobre o centro — o anel já é vazado no furo_interno)
        raio_crista_f = rosca_od / 2 + rosca_tol;   // crista interna: crista do macho + folga
        raio_raiz_f   = rosca_id / 2 + rosca_tol;   // raiz interna: raiz do macho + folga
        // (v0.9) raio_raiz_f era −tol (dente da fêmea alcançava DENTRO do raiz
        // do macho → par não rosqueava). Com +tol nos DOIS raios + flanco V,
        // a folga radial vira folga axial de flanco de ~0.5mm.
        difference() {
            union() {
                anel(od_peca, furo_interno, comp_femea);
                // Lábio de batente na boca do recesso (z=0..labio_esp): o
                // tubo B encosta aqui e trava a profundidade de colagem.
                if (labio_on)
                    anel(labio_od, od_peca - 0.4, labio_esp);
            }
            translate([0, 0, -0.01])
                cilindro_roscado(raio_crista_f, raio_raiz_f,
                                 recesso_prof, passo_rosca, larg_groove);
            // Prolongamento liso do furo no fundo (folga axial p/ ponta da
            // espiga — v0.9): Ø90 contínuo com a rosca, +fundo_extra de fundo
            translate([0, 0, recesso_prof - 0.01])
                cylinder(d = rosca_id + 2 * rosca_tol,
                         h = fundo_extra + 0.02, $fn = $fn_res);
            // Chanfro de guia na boca do recesso (z=0, aresta interna)
            if (chanfro_on)
                chanfro_boca_femea();
            // Trava de rosca (v0.14): furo passante radial do parafuso +
            // 2 rasgos finos na parte exposta do lábio (indexação da guia)
            if (trava_on) {
                radial_cil(trava_furo_d, furo_interno/2, od_peca/2 + 2,
                           trava_z, trava_ang);
                if (labio_on) {
                    for (a = rasgo_ang)
                        rotate([0, 0, trava_ang + a])
                            translate([labio_od/2 - rasgo_prof,
                                       -rasgo_larg/2, -0.05])
                                cube([rasgo_prof + 0.35, rasgo_larg,
                                      labio_esp + 0.1]);
                }
            }
        }
    } else {
        // baioneta (futuro): boca com ranhuras em L, sem rosca
        anel(od_peca, furo_interno, comp_femea);
        // TODO(baioneta): if (tipo_encaixe == "baioneta") { femea_baioneta(); }
    }
}

// Parafusos de tirante representados (só visualização — hardware real)
module parafusos_tirante() {
    topo_furo  = alt_macho - margem_topo;   // topo da haste (z=118,4)
    z_base_has = topo_furo - pf_cabeca_h;   // base da cabeça (z=115,4)
    for (i = [0:parafuso_n - 1]) {
        ang = i * 360 / parafuso_n;
        translate([tirante_r * cos(ang), tirante_r * sin(ang), 0]) {
            // haste: da coroa inferior (z=0) até a base da cabeça (z=115,4)
            cylinder(d = pf_furo - 0.4, h = z_base_has + 0.05, $fn = 24);
            // cabeça allen embutida no topo da espiga de cima
            translate([0, 0, z_base_has])
                cylinder(d = pf_cabeca_d, h = pf_cabeca_h, $fn = 24);
            // porca no bolsão hexagonal da coroa inferior (embutida 1 mm)
            translate([0, 0, margem_fundo])
                cylinder(d = pf_porca_s, h = pf_porca_h, $fn = 6);
        }
    }
}

// Trava de rosca (v0.14): parafuso M3 (visualização, no frame da fêmea) e
// insert de latão (visualização, no frame da espiga do macho). O furo do
// insert e o furo passante da fêmea já são cortados nos módulos macho/femea.
module parafuso_trava_femea() {
    // haste M3×10: da superfície do tubo (r=52) até r=42 (dentro do insert);
    // cabeça allen na superfície externa do tubo.
    radial_cil(trava_m, tubo_od/2 - trava_paraf_comp, tubo_od/2,
               trava_z, trava_ang);
    radial_cil(pf_cabeca_d, tubo_od/2, tubo_od/2 + pf_cabeca_h,
               trava_z, trava_ang);
}

module inserts_trava_macho() {
    for (lado = [0:1]) {
        if (lado == 0)
            translate([0, 0, z_lab1 - 0.01])
                radial_cil(insert_od, rosca_od/2 - insert_prof + 0.3,
                           rosca_od/2 - 0.3, trava_z, trava_ang);
        else
            translate([0, 0, z_lab0 + 0.01])
                rotate([180, 0, 0])
                    radial_cil(insert_od, rosca_od/2 - insert_prof + 0.3,
                               rosca_od/2 - 0.3, trava_z, trava_ang);
    }
}

// Guia externa de furação (v0.15): ferramenta de bancada, mesma frame da
// fêmea (z=0 na boca; z>0 ao longo do tubo). Encaixa por cima do lábio:
// flange z=-2..0 encosta na face do lábio; 2 dentes z=0..0,35 entram nos
// rasgos (90° e 180°); anel ID 104,4 desliza no tubo (OD 104). Furo-guia
// Ø3,4 em z=15/90° atravessa 6,8 mm de parede (sem boss, imprimível em pé
// sem suporte — ponte curta do furo, como na guia do RBF).
module guia_furacao() {
    Rin  = tubo_od/2 + guia_folga;   // 52,2
    Rout = tubo_od/2 + guia_parede;  // 59,0
    difference() {
        union() {
            anel(2*Rout, 2*Rin, guia_comp);
            translate([0, 0, -guia_flange_esp])
                anel(2*Rout, guia_flange_id, guia_flange_esp);
            for (a = rasgo_ang)
                rotate([0, 0, trava_ang + a])
                    translate([labio_od/2 - rasgo_prof +
                               (rasgo_prof - guia_dente_prof)/2,
                               -guia_dente_larg/2, 0])
                        cube([guia_dente_prof, guia_dente_larg,
                              guia_dente_alt]);
        }
        radial_cil(guia_furo_d, Rin - 1.0, Rout + 2.0,
                   trava_z, trava_ang);
    }
}

// ---------- Montagem ----------
// v0.13: o macho duplo rosqueia em DUAS fêmeas — uma em cada tubo que se une.
// A fêmea de cima entra pela boca (face em z=z_lab1, corpo para cima); a de
// baixo é a mesma peça girada 180° em X (face em z=z_lab0, corpo para baixo).
// As faces das fêmeas encostam no lábio central (0,4 mm); os lábios das
// fêmeas (0,4 mm cada) ficam para fora — montado, os tubos ficam afastados
// ~1,2 mm (0,4 + 0,4 + 0,4).
// Cores: macho sólido laranja; fêmeas azul TRANSLÚCIDA; parafusos cinza.
if (somente_macho) {
    color("darkorange", 1.0) macho();
} else if (exploded) {
    color("darkorange", 1.0)  macho();
    if (trava_on) color("goldenrod", 1.0) inserts_trava_macho();
    color("deepskyblue", 0.45) translate([0, 0, z_lab1 + sep]) femea();
    color("deepskyblue", 0.45) translate([0, 0, z_lab0 - sep]) rotate([180, 0, 0]) femea();
    color("silver", 0.9) parafusos_tirante();
    if (trava_on) {
        color("silver", 0.9) translate([0, 0, z_lab1 + sep]) parafuso_trava_femea();
        color("silver", 0.9) translate([0, 0, z_lab0 - sep]) rotate([180, 0, 0]) parafuso_trava_femea();
    }
} else {
    color("darkorange", 1.0)  macho();
    if (trava_on) color("goldenrod", 1.0) inserts_trava_macho();
    color("deepskyblue", 0.45) translate([0, 0, z_lab1]) femea();
    color("deepskyblue", 0.45) translate([0, 0, z_lab0]) rotate([180, 0, 0]) femea();
    color("silver", 0.9) parafusos_tirante();
    if (trava_on) {
        color("silver", 0.9) translate([0, 0, z_lab1]) parafuso_trava_femea();
        color("silver", 0.9) translate([0, 0, z_lab0]) rotate([180, 0, 0]) parafuso_trava_femea();
    }
}
