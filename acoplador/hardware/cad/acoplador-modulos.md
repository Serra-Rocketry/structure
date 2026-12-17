# Acoplador de módulos — estrutura genérica Serra Rocketry (v0.12)

Arquivo: `acoplador-modulos.scad` (OpenSCAD paramétrico)
Status: **v0.12 — rosca dupla**: macho com miolo central (tirantes) entre duas espigas rosqueadas + uma fêmea colada em cada tubo. Malha validada (watertight, zero penetração); pendente impressão e ensaio de carga.

![Prancha do estado atual (v0.12)](media/acoplador-v12-estado-atual.png)

## O que é (v0.12)

O acoplador é um conjunto de **três peças por junta**:

- **MACHO DUPLO**: miolo central de 60 mm (com os 3 tirantes M3 e bosses Ø16 + filete R3) + uma **espiga rosqueada de 60 mm para cada lado** — rosca para cima e para baixo. O macho **não é colado em tubo nenhum**: rosqueia nas duas fêmeas.
- **FÊMEA (×2)**: anel de 64 mm com recesso rosqueado de 60 mm (rosca interna) e lábio de batente na boca; colado dentro de cada tubo, com a boca e o lábio para fora. Cada ponta de módulo recebe uma fêmea.

### Por que mudou (v0.11 → v0.12)

No v0.11 o corpo liso do macho (60 mm, com bosses e tirantes) era **colado dentro do tubo A**; a passagem livre caía para Ø56 (altura dos bosses) e atrapalhava **inserir material dentro do tubo**. A fêmea ocupa menos espaço: o furo dela é Ø90 e a espiga (sem bosses) deixa furo livre Ø80 — por isso as duas pontas passaram a ser rosqueadas, com fêmea em cada tubo e o macho virando miolo central entre as duas.

### Consequências dimensionais (medido)

- Macho duplo: **180 mm** = 60 (rosca de baixo) + 60 (miolo) + 60 (rosca de cima). Montado com as 2 fêmeas: **188 mm** (z = −4..184).
- As pontas dos tubos ficam afastadas **62 mm** (2 lábios de 1 mm + miolo de 60 mm) — no v0.11 eram 2 mm (os dois lábios). Cada junta cresce 60 mm.
- Cada junta tem **2 engates de rosca** de 60 mm (2 voltas de passo 30 mm por lado).
- Massa do conjunto (1 macho + 2 fêmeas), 526,6 cm³: **ABS 548 g** (macho 392 + 2×78), **PETG 669 g**, **PLA 653 g**.
- `comp_miolo` é parâmetro (60 mm, herdado do corpo v0.11). Encurtar reduz comprimento e massa, e pede revisar o comprimento dos tirantes.

## Tirantes no miolo e a impressão 3D (v0.12)

Os 3 tirantes M3 ficam **só no miolo** (z = 60..120), no centro dos bosses Ø16 — as espigas não têm boss nem furo de tirante (é isso que mantém o furo livre Ø80 nelas). Explicação registrada com Angelo:

> Como a peça vai ser impressa em 3D (FDM, camadas empilhadas), os parafusos internos do miolo garantem que as camadas **não se soltem** (delaminação, o elo fraco da peça impressa) e permitem que a impressão seja feita numa **posição mais fácil** (macho em pé, eixo Z = eixo das roscas). Sem os tirantes seria preciso deitar a peça ou mudar a orientação para a carga não separar as camadas.

O que os tirantes fazem: atravessam o miolo inteiro (furo longitudinal Ø3,4 no centro de cada boss) e comprimem o empilhamento das camadas entre a **cabeça** (face de cima do miolo, allen embutida `margem_topo` = 2 mm abaixo da face) e a **porca** (face de baixo, bolsão hexagonal embutido `margem_fundo` = 1 mm acima da face). Aperto com a fêmea desrosqueada — a chave allen desce pelo furo Ø80 da espiga.

**Comprimento do tirante (M3)**: assento da cabeça em z = 115 (miolo 60..120); porca de z = 61,05 a 63,45 → haste de **54–55 mm** cobre a porca inteira sem sobressair: **M3×55 de rosca total** (ponta em z = 60, alinhada à face de baixo do miolo) ou barra roscada cortada em 55 mm. No v0.11 (corpo 60 + espiga 60) eram ~118 mm de haste.

**Ponto de atenção**: as duas espigas (60 mm cada) não são atravessadas pelos tirantes; a resistência à delaminação delas fica na adesão entre camadas. Se o ensaio de carga reprovar as espigas, as saídas são levar os tirantes até as espigas (exige boss nas espigas → furo volta a Ø56) ou mudar a orientação de impressão.

## Lábio de batente de colagem (v0.7; nos dois lados desde v0.12)

Cada peça tem um anel fino na borda que fica na boca do tubo quando colada — serve de batente: na hora de colar, o tubo encosta no lábio e **não deixa a peça entrar demais** (a profundidade de colagem fica definida e igual nas duas pontas).

- **Macho**: anel nas **duas faces do miolo** (z_miolo0 = 60 e z_miolo1 = 120), no ombro onde cada espiga nasce. O tubo encosta aí quando a fêmea está rosqueada.
- **Fêmea**: anel na boca do recesso (face z = 0). O tubo encosta aí com a boca alinhada à face que recebe o macho.
- **Geometria**: anel de espessura axial `labio_esp` = 1 mm (paramétrico; 0,4 mm é o mínimo de 1 parede FDM) e OD `labio_od` = 103,6 mm — OD do tubo (ID 100 + parede 2 mm) menos 0,4 de folga, para ficar **flush por fora** (nunca passar do OD do tubo). Na montagem o lábio do miolo e o lábio da fêmea se encontram: colar contínuo de ~2 mm com o OD do tubo em **cada** junta.
- Parâmetros: `labio_on` (liga/desliga), `labio_esp`, `tubo_id`, `tubo_parede` (= 2, real), `labio_od`.

## Chanfro de guia na rosca (v0.8; nas duas pontas desde v0.12)

Para **facilitar o encontro e a inserção** na hora de encaixar:

- **Macho**: chanfro de 45° na aresta externa da **ponta de cada espiga** (z = 0 e z = 180) — a crista chega afunilada (Ø94 → Ø90 na face da ponta), então o começo da rosca não "pega" torto na entrada.
- **Fêmea**: chanfro de 45° na aresta interna da **boca do recesso** (z = 0) — alarga a entrada (boca de sino, Ø94,8 → Ø98,8 na face) e guia a espiga para o centro.
- Parâmetros: `chanfro_on` (liga/desliga) e `chanfro_rosca` = 2 mm (45°).
- ⚠️ Na fêmea o chanfro não pode passar da parede da boca (2,4 mm sem lábio; com lábio o aro continua com ~2,4 mm).

## Perfil V 60° e encaixe do par (v0.9; inalterado na v0.12)

### Por que mudou da quadrada (v0.8)

Pedido do Angelo: o perfil quadrado (flancos a 90°) é difícil de imprimir — canto vivo de 90° que o FDM não reproduz bem (o bico não limpa o canto interno e a aresta externa arredonda/empasta). O flanco virou **V 60° total = 30° da radial** (`rosca_ang_flank = 30`; 0 volta à quadrada), que imprime limpo.

### A descoberta: o par nunca rosqueava (v0.9)

Revisando o perfil no v0.9, encontramos um bug que existia **desde o v0.3**: o dente ocupava 55% do passo (16,5 mm) e o vão 45% (13,5 mm). Para um par rosquear, o dente precisa ser **menor que o vão** — com dente 16,5 > vão 13,5 o encaixe é impossível em qualquer fase de rotação. Os renders "montado" das versões anteriores mostravam as duas peças se intersectando (a fêmea é o negativo do cutter e na mesma fase os dentes dela ocupam os vãos do macho — o render parecia montado justamente porque as malhas se atravessavam com transparência); nunca houve checagem de interferência entre as peças.

Correção: `larg_groove` (vão no raio médio) passou de 13,5 para **15,5 mm** → dente 14,5 mm no raio médio, com ~0,5 mm de folga axial por flanco (típico de rosca FDM). A 30° de flanco, o dente afina na crista (13,1 mm) e engrossa na raiz (15,9 mm).

### Outras correções do encaixe (v0.9)

- **Raiz da fêmea com sinal errado** (`raio_raiz_f` era `−tol`): o dente da fêmea alcançava DENTRO do raio do macho. Agora `+tol` nos dois raios — folga radial real, e com o flanco V a folga radial vira **folga de flanco ~0,5 mm** (V 60° converte deslocamento radial em folga no flanco).
- **Piso plano no fundo do vão** (`rosca_fundo_flat = 0,3 mm`): o V inicial saiu com a malha fragmentada; o piso deixa a junção radial, a malha fecha limpa, e evita a ponta V na raiz.
- **Folga axial no fundo do recesso** (`fundo_extra = 1 mm`): prolongamento de furo liso Ø90 além da rosca — a fêmea assenta no ombro sem a ponta da espiga encostar no fundo.

### Validação do encaixe (v0.12)

Medido no STL exportado (OpenSCAD 2021.01 → trimesh):

- Macho, fêmea e conjunto **watertight**, 1 componente cada; zero penetração nos dois pares (distância com sinal máx ≈ 7×10⁻¹⁵ mm; o contato coplanar é só o encosto dos lábios em z = 60 e z = 120, esperado).
- **Folga mínima superfície-superfície na zona rosqueada: 0,077 mm** (6 mil pontos por direção em cada par; mediana ~0,48 mm). É a mesma do v0.11 — a folga nominal no canto é 0,20 mm (ponta do dente da fêmea r = 45,0 × início do flanco do macho r = 44,8); a malha facetada consome ~0,12 mm. Dobrar a discretização da hélice (72 fatias/volta) sobe a medida só para 0,091 mm — não é suficiente para recuperar o nominal.
- **Furo livre**: seções em z = 10..59 e z = 121..175 dão r mínimo 39,98 mm → **Ø80 nas espigas** (sem bosses); no miolo (z = 61..119) r mínimo 28,00 mm → **Ø56 na altura dos 3 bosses**. A fêmea tem furo livre **Ø90** (ponta do dente r = 45).
- Filete v0.11: tangência exata aos círculos do boss (Ø16) e do furo (Ø80), 2 gussets de 4,19 mm² por boss; fatia z = 90 mostra os 3 bosses a 120° com filete e furo Ø3,4.

## Imagens (v0.12)

Prancha do estado atual (corte do conjunto montado + detalhe do miolo + fatia da planta):

![Prancha do estado atual](media/acoplador-v12-estado-atual.png)

Corte axial do conjunto montado (macho laranja, duas fêmeas azuis, tirantes cinza):

![Corte axial do conjunto montado](media/acoplador-v12-corte-conjunto.png)

Explodido (macho duplo entre as duas fêmeas):

![Explodido](media/acoplador-v12-explodido.png)

Detalhe do miolo em corte (bosses, tirante, cabeça/porca, espigas com furo livre):

![Detalhe do miolo](media/acoplador-v12-detalhe-miolo.png)

Fatia z = 90 mm (planta) com um boss Ø16 + filete R3 + furo Ø3,4 (os três bosses ficam a 120°):

![Fatia do miolo](media/acoplador-v12-fatia-miolo.png)

Macho duplo e fêmea isolados (geometria v0.12):

![Macho duplo](media/acoplador-v12-macho.png)
![Fêmea](media/acoplador-v12-femea.png)
![Corte da fêmea](media/acoplador-v12-femea-corte.png)

## Estado das issues abertas

### #10 — rosca impressa se degrada na montagem (inserts de latão)

- **Aberta**; o v0.12 não muda o conceito da rosca estrutural — são **duas** roscas V 60° impressas por junta (60 mm de engate cada). O que mudou foi onde fica o volume: as fêmeas ficam nos tubos e o macho entre eles.
- Dados para a decisão: rosca V 60° (30° da radial), passo 30 mm, 2 voltas (60 mm) por lado; folga radial 0,5 mm; folga mínima medida na malha 0,077 mm.
- Alternativas em aberto: (a) manter a rosca impressa e validar em PETG/ABS com ciclos de montagem; (b) trocar a união por flanges com parafusos passantes + inserts de latão (muda o CAD e o conceito de centragem/vedação); (c) híbrido (inserts na fixação de módulos, rosca central mantida). Decisão do Angelo.

### #11 — parede fina acima dos parafusos (anel de reforço)

- **Aberta**; no v0.12 os parafusos estão no **miolo** (não mais dentro do tubo). Parede do boss em volta do furo M3: 6,3 mm radial (furo Ø3,4: borda r = 37,7; boss r = 44,0). Acima da cabeça (z = 118,2..120) a região é o rebaixo Ø6,1 aberto até a face; o material em volta do rebaixo no boss dá (16 − 6,1)/2 = **4,95 mm** de parede radial. As espigas têm **4,5 mm** de parede na raiz (Ø80 → Ø89) e 2,5 mm de dente.
- O anel de reforço colado da #11 (para a parede fina do arranjo antigo) precisa ser redefinido para a geometria v0.12; a região "acima dos parafusos" do v0.11 não existe mais do mesmo jeito. Decidir se a #11 é considerada resolvida pelo novo layout (tirantes no miolo, que é maciço e mais espesso) ou se ainda pede anel.

## Histórico das versões (resumo)

- **v0.1**: tentativa com `threads.scad`; com Ø94 o polyhedron helicoidal se fragmenta. Abandonado.
- **v0.3**: rosca quadrada própria (linear_extrude + twist). Passo 8 mm, 7 voltas.
- **v0.4**: passo 16 mm, 4 voltas.
- **v0.5**: passo 30 mm com 2 voltas (decisão do Angelo).
- **v0.6**: tirantes anti-delaminação no macho; furo interno 84→80.
- **v0.7**: lábio de batente de colagem no macho (ombro) e na fêmea (boca do recesso); parede do tubo 2 mm.
- **v0.8**: chanfro de guia 45° (2 mm) no topo da rosca do macho e na boca do recesso da fêmea.
- **v0.9**: perfil **V 60°** + **encaixe corrigido** (dente 14,5 / vão 15,5; raiz da fêmea com +tol; piso plano; folga axial no fundo; validação de interferência).
- **v0.10**: boss **Ø16 uniforme** no corpo e na espiga; tirante+boss movidos para dentro (`boss_centro`/`tirante_r` derivados da raiz).
- **v0.11**: filete **côncavo na base do boss** (R3, paramétrico; 2 gussets por boss) — suaviza a costura, reduz concentração de tensão e melhora a impressão FDM.
- **v0.12**: **rosca dupla** — o corpo colado no tubo virou **miolo central** entre duas espigas rosqueadas (60 mm cada, total 180 mm); cada tubo recebe uma **fêmea** (furo livre Ø90; espigas sem boss = furo livre Ø80); os 3 tirantes M3 ficam só no miolo (impressão 3D: seguram as camadas contra delaminação e permitem imprimir em pé). Lábios de batente nas duas faces do miolo; chanfro nas duas pontas da rosca.

## Pendências

- [ ] **Imprimir o conjunto** (1 macho + 2 fêmeas) e testar rosqueamento: a folga mínima no STL é 0,077 mm (chute típico FDM); ajustar `rosca_tol`/`larg_groove` se preciso.
- [ ] Medir os tubos reais (ID/OD e espessura) e confirmar a profundidade de colagem das fêmeas em cada ponta.
- [ ] **Definir #10** (inserts de latão × rosca impressa) e **#11** (reforço) com o Angelo.
- [ ] Ensaio de carga da junta (axial e torque) e verificar delaminação das espigas sem tirantes.
- [ ] Decidir o comprimento do miolo (60 mm hoje): cada junta cresce 60 mm e o conjunto pesa 548 g em ABS.
- [ ] Decidir M3 vs M4/M5; para M4/M5 conferir o comprimento do tirante (a geometria do furo é paramétrica).

## Ferramentas / como validar

- Export STL: OpenSCAD 2021.01 (AppImage extraído em `/opt/data/workspace/.scratch/squashfs-root/AppRun`, com `LD_LIBRARY_PATH=/opt/data/.scratch/libgl/usr/lib/x86_64-linux-gnu`).
- Medição/validação: trimesh (venv `/opt/data/.venvs/cad`, `env -u PYTHONPATH`): `is_watertight`, `split`, `volume`, seções, `proximity.closest_point`/`signed_distance`.
- Renders: z-buffer próprio (sem OpenGL) do `ys-s100l-case/tools/render_pecas.py`; o STL cortado em y = 0 dá a meia-seção.
- ⚠️ Preview rápido do OpenSCAD NÃO mostra a rosca direito; o que vale é o STL exportado (CGAL) e a medição.
