# Remove Before Flight (RBF) — estrutura genérica Serra Rocketry (v0.2)

[← Voltar ao índice](../../../README.md)

Arquivo: `rbf.scad` (OpenSCAD paramétrico)
Status: **rascunho (v0.2)** — geometria validada por malha em 16/12/2026 (ver seção *Validação*); medidas de tubo e do microswitch ainda são hipóteses a confirmar com paquímetro.

## O que é

Trava de segurança *Remove Before Flight* (RBF) genérica para qualquer missão: vareta Ø2 × 200 mm com bandeira que, quando inserida, aciona o endstop (microswitch) e impede o computador de bordo de ligar.

Nesta revisão (pedido do Angelo):

- **Nada preso por fora do tubo**, exceto as cabeças cônicas Allen dos 2 parafusos M3 radiais e a própria vareta/bandeira.
- **Estrutura toda por dentro do tubo**: guia reta de ponta a ponta da corda secante + cradle do microswitch + duas sapatas internas com porca M3.
- A **vareta atravessa o tubo inteiro**: entra por um furo Ø2,8 numa parede, corre pela guia interna e sai pelo furo Ø2,8 da parede oposta.
- **Microswitch girado 90° em relação a Z**: corpo e alavanca alinhados à direção da vareta (Y); a alavanca pivota em Z e o rolete entra por uma **janela lateral na guia**, sendo empurrado de lado pela vareta.
- **2 parafusos M3 Allen de cabeça cônica (90°)**, normais à superfície do tubo, **um de cada lado**, fixando a estrutura interna pelas paredes (porca em bolsão hexagonal no boss interno).
- O trecho do tubo do foguete é renderizado **transparente** para ver o mecanismo dentro.

## Peças / componentes

| Item | Material / observação |
|------|-----------------------|
| **Estrutura interna** | Impressa. Guia Ø6/Ø2,5 de ponta a ponta (~65 mm de corda interna, pontas acompanham a curvatura interna com folga de 0,2 mm) + prateleira do switch + nervura de união + 2 bosses radiais com bolsão de porca M3 + braços até as pontas da guia. Tem uma janela lateral na guia para o rolete do switch. |
| **Guia externa (gabarito)** | **Ferramenta de bancada, não vai no voo.** Impressa. Anel que desliza no OD do tubo (ID 104,4 / OD 113 × 20 mm) com 2 furos-guia radiais Ø3,4 (M3) em ±55,05° e 2 furos-guia coaxiais Ø2,8 ao longo de Y em x = 38 mm, z = 0; vincos de orientação (+X) e da linha de centro (z = 0). Ver *Guia externa de furação*. |
| **Microswitch (endstop)** | KW11-3Z genérico de impressora 3D (referência de forma: [GrabCAD "Microswitch" — microswitch-10](https://grabcad.com/library/microswitch-10), KW11-3Z-B ≈ L19 × W6 × H17 mm, corpo 19,8 × 6,4 × 10,2 mm). 3 terminais, alavanca com rolete Ø5, 2 furos Ø2,35 mm espaçados 9,5 mm. Modelado como referência. |
| **Vareta RBF** | Ø2 × 200 mm, ponta chanfrada; atravessa a guia e sai ~10 mm além do OD na parede oposta (`saida_vareta`). |
| **Bandeira RBF** | Impressa em vermelho: placa 50 × 25 × 1 mm com cantos arredondados + luva Ø6,4 × 14 mm (furo Ø2,2) na ponta externa da vareta. |
| **Parafusos** | 2 × M3×10 Allen de cabeça cônica 90° (um radial de cada lado, assento cônico raso de 0,8 mm na parede) + 2 porcas M3 hexagonais nos bosses internos; 2 × M2×10 autoatarraxantes fixando o microswitch na prateleira (furo piloto Ø1,7). |

## Geometria secante

Coordenadas: eixo do foguete em **Z**; a vareta corre ao longo de **Y**, com a linha da vareta a `d_secante = 38 mm` do eixo do tubo (parede interna em r = 50 mm → folga de ~11 mm entre a superfície da vareta e a parede mais próxima).

- A corda cruza a parede nos dois lados: entrada em `y ≈ −32,5/−35,5 mm` (interno/externo) e saída simétrica em `y ≈ +32,5/+35,5 mm`; dois furos Ø2,8 coaxiais.
- A guia interna vai de uma parede interna à outra (~65 mm); o furo Ø2,5 guia a vareta e tem uma janela lateral na altura do switch (`y_switch = 18 mm`, junto à saída): 4,6 × 9,0 mm na parede (x 33,8–38,4; z ±2,2), alargada para o rolete em repouso.
- O microswitch fica ao lado da guia no lado interno (-X), girado 90° em relação a Z: corpo ao longo de Y, alavanca pivotando em Z; o rolete invade parcialmente o furo da guia em repouso e é empurrado lateralmente ~1,2 mm quando a vareta passa, acionando o switch (e retorna ao retirar a vareta).
- Os 2 parafusos M3 são radiais (normais à superfície), um em cada lado, deslocados 12° na circunferência em relação aos furos da vareta (`alpha_m3 = ±(43,05° + 12°)`).
- Curso da vareta: de totalmente fora (`ponta = -40,5 mm`) até inserida com a ponta saindo 10 mm além do OD oposto (`ponta = +45,5 mm`).

## Parâmetros principais (`rbf.scad`)

| Parâmetro | Valor inicial | Descrição |
|-----------|---------------|-----------|
| `tubo_id`, `tubo_parede`, `tubo_len` | 100, 2, 120 mm | Tubo de referência (ID 100 / OD 104 / trecho axial) |
| `d_secante` | 38 mm | Distância do eixo do tubo à linha da vareta (corda) |
| `vareta_d`, `vareta_len` | 2, 200 mm | Vareta RBF |
| `guia_id`, `guia_od` | 2,5 / 6,0 mm | Guia interna de ponta a ponta |
| `furo_vareta_d` | 2,8 mm | Furos coaxiais nas duas paredes |
| `saida_vareta`, `folga_fora` | 10 / 5 mm | Quanto a ponta sai além da parede oposta; afastamento quando fora |
| `d_secante`, `y_switch` | 38, 18 mm | Linha da corda e posição Y do rolete do switch |
| `m3_len`, `m3_cab_d`, `m3_cone_prof` | 10 / 6,0 / 0,8 mm | Parafuso M3 Allen cabeça cônica e assento na parede |
| `m3_boss_comp` | 8 mm | Comprimento radial do boss interno (porca) |
| `screw_ang_off` | 12° | Deslocamento angular dos parafusos radiais em relação à corda |
| `bandeira_l`, `bandeira_h`, `bandeira_esp` | 50 / 25 / 1 mm | Bandeira genérica |
| `g_altura`, `g_parede`, `g_folga` | 20 / 4,5 / 0,2 mm | Guia externa: altura axial, espessura radial sobre o OD, folga de deslizamento no tubo |
| `g_chanfro`, `g_chanfro_in`, `g_marca_prof` | 1,0 / 0,8 / 0,5 mm | Chanfros das arestas e profundidade dos vincos de referência da guia |
| `sw_l`, `sw_t`, `sw_h` | 19,8 / 6,4 / 10,2 mm | Corpo do microswitch KW11-3Z |
| `sw_furo_esp`, `sw_furo_d`, `sw_furo_zoff` | 9,5 / 2,35 / 0 mm | Furos de montagem (confirmar altura real no switch comprado) |
| `sw_lev_compr`, `sw_roller_r`, `curso_lever` | 14,5 / 2,5 / 1,2 mm | Alavanca, rolete e curso lateral de acionamento |

> ⚠️ **Medidas iniciais**: tubo ID 100 / parede 2 (mesma hipótese do acoplador), dimensões do microswitch conforme referência KW11-3Z-B ilustrativa. Conferir com paquímetro o switch real e o OD real do tubo de cada missão antes de fabricar. O assento cônico é raso (0,8 mm) porque a parede de 2 mm é fina; a cabeça fica ~0,5 mm saliente — ajustar `m3_cone_prof`/tipo de parafuso conforme a parede real.

## Modos do OpenSCAD

| Modo | Saída |
|------|-------|
| `montado` | Conjunto montado com tubo transparente (padrão; `avanco_estatico = 1` = vareta inserida atravessando o tubo) |
| `xray` | Conjunto com tubo mais translúcido |
| `corte` | Meia-seção em z = 0 (mostra a corda secante, guia, vareta, alavanca e switch) |
| `explodido` | Vista explodida (vareta para fora, estrutura interna deslocada, parafusos radiais afastados) |
| `animacao` | Usa `$t` (0→1) para pausa fora → inserção → pausa acionado → recolhe |
| `pecas` | Peças imprimíveis lado a lado (estrutura interna + bandeira) |
| `guia_externa` | Guia externa de furação (gabarito removível que desliza no OD do tubo) |
| `estrutura_interna`, `tubo`, `vareta`, `bandeira`, `endstop` | Exportação individual (STL/3MF) |

Exemplo de exportação de peça:

```bash
openscad -o estrutura_interna.stl -D 'modo="estrutura_interna"' rbf.scad
```


## Guia externa de furação (gabarito)

Peça de bancada (não vai no voo): anel impresso que desliza no OD do tubo e guia a broca nos furos do tubo, já alinhado à estrutura interna.

- **Anel:** ID 104,4 mm (`r_out + g_folga`), OD 113 mm (`r_out + g_parede`), altura 20 mm centrada em z = 0; chanfros 1,0 mm (externo) e 0,8 mm (interno).
- **2 furos-guia radiais Ø3,4 mm** em `alpha_m3 = ±55,05°`, z = 0 (parafusos M3).
- **2 furos-guia coaxiais Ø2,8 mm** ao longo de Y em `x = d_secante = 38 mm`, z = 0 (entrada e saída da vareta) — a vareta passa pelos dois furos-guia do anel.
- **Referências:** vinco em V em +X (aponta para o lado +X do tubo) e vinco circunferencial no plano z = 0 (linha de centro).
- Ligamento mínimo entre o furo M3 e o furo da vareta no gabarito: **3,65 mm**.

**Como usar:**

1. Imprimir o modo `guia_externa` em pé (eixo Z vertical), sem suportes — os furos horizontais são pontes curtas (3,4 e 2,8 mm). Conferir o encaixe no tubo real; ream os furos-guia com as próprias brocas se a impressão fechar.
2. Marcar no tubo uma geratriz (+X) e o plano z = 0 onde a estrutura interna vai ficar; alinhar o vinco em V do gabarito com a geratriz e o vinco central com o plano.
3. Deslizar o gabarito pela extremidade aberta do tubo até o plano marcado e perfurar: 2 furos Ø3,4 radiais (M3) e os 2 furos Ø2,8 da vareta (coaxiais, um de cada lado), sempre pelos furos-guia.
4. Retirar o gabarito, rebarbar e montar a estrutura interna com os 2 M3.

![Guia externa de furação](media/rbf-guia.png)
![Guia no tubo transparente com o mecanismo](media/rbf-guia-montado.png)
![Guia no tubo — vista de topo (só tubo, guia e vareta)](media/rbf-guia-topo.png)
![Guia e vareta no tubo transparente, sem o mecanismo](media/rbf-guia-tubo.png)

## Validação de malha e encaixe (v0.2, 16/12/2026)

Exportação dos STLs pelo OpenSCAD (CGAL, `--render=true`) e conferência com trimesh, por peça:

| Peça | Volume | Faces | Watertight / componentes |
|------|--------|-------|--------------------------|
| `estrutura_interna` | 5,348 cm³ | 4 888 | sim / 1 |
| `tubo` | 76,771 cm³ | 3 136 | sim / 1 |
| `endstop` | 1,371 cm³ | 2 448 | sim / 1 |
| `bandeira` | 1,592 cm³ | 1 204 | sim / 1 |
| `vareta` (haste) | 0,627 cm³ | 572 | sim / 1 |
| `guia_externa` | 28,466 cm³ | 6 224 | sim / 1 |

> O modo `vareta` exporta a haste e a bandeira no mesmo STL (2 componentes; a bandeira tem 1,592 cm³ / 1 204 faces).

Conferências por raio e distância sobre os STLs:

- Furo da guia Ø2,5 livre de ponta a ponta (raio axial sem interseção); folga vareta↔estrutura = **0,250 mm**.
- Janela lateral presente: em y=18, z=0 o raio em X só encontra a parede +X da guia (x 39,25 e 41,0); o controle em y=10 encontra as quatro faces da parede (x 35,0 / 36,75 / 39,25 / 41,0).
- Furos M3 radiais (±55,05°) passam parede Ø3,4 e boss; M3×10 ocupa x 51,2→41,2 e a porca fica em 41,8–44,8. Controle a 61° bate na parede.
- Furos piloto M2 na prateleira em (26,60; 3,50) e (26,60; 13,00), batendo com o passo de 9,5 mm do switch.
- Furos da vareta Ø2,8 nas duas paredes do tubo; ponta inserida sai **10,0 mm** além do OD oposto (y 45,5 contra 35,5).
- Envelope da estrutura: raio máximo **49,800 mm** (ID 50 − 0,2); nenhum vértice dentro do tubo.
- Guia externa: ID **52,200 mm** (folga nominal 0,2 mm ao OD do tubo; módulo medido 0,192 mm por amostragem), OD **56,500 mm**, altura 20 mm; furos-guia M3 (Ø3,4) e da vareta (Ø2,8) livres ao longo dos eixos (raios sem interseção; controles deslocados batem na parede); ligamento mínimo entre furo M3 e furo da vareta **3,65 mm** (amostragem das superfícies dos cilindros).
- Com a vareta inserida: 0 de 20 000 pontos amostrados do switch dentro da estrutura; distância mínima haste↔switch **0,012 mm** (tangência).
- Com a vareta fora (switch em repouso): 0 de 20 000 pontos dentro da estrutura após a correção da janela.

**Correção da janela (esta revisão):** com a janela original de 3,2 mm (x 33,8–37,0), o rolete em repouso (centro x 35,70, r 2,5, espessura 3) batia na parede da guia — 175 de 20 000 pontos do switch dentro da estrutura, na região x 37,0–38,2 / y 15,9–20,1 / z ±1,5, volume de sobreposição ≈ 2,4 mm³ (grade 0,1 mm). A janela foi alargada para 4,6 mm (x 33,8–38,4); a parede +X da guia permanece intacta (2,6 mm até x 41,0).

## Imagens

Renders em z-buffer próprio (sem OpenGL). As vistas abaixo mostram as peças sem transparência; as vistas com o tubo transparente e a animação vêm em seguida.

![Estrutura interna](media/rbf-estrutura.png)
![Vista de topo da estrutura](media/rbf-vista-topo.png)
![Vista de baixo da estrutura](media/rbf-vista-baixo.png)
![Conjunto com a vareta inserida: estrutura, microswitch e vareta](media/rbf-conjunto.png)
![Conjunto (estrutura + microswitch + vareta) — vista de topo](media/rbf-conjunto-vista-topo.png)
![Conjunto (estrutura + microswitch + vareta) — vista de baixo](media/rbf-conjunto-vista-baixo.png)
![Switch em repouso na prateleira (vareta fora)](media/rbf-repouso.png)
![Bandeira RBF](media/rbf-bandeira.png)
![Tubo de referência com os furos](media/rbf-tubo.png)

**Com o tubo transparente (alfa 0,22 no z-buffer):** tubo, estrutura, microswitch (corpo + alavanca), parafusos M3/M2, vareta inserida e bandeira:

![Montado com o tubo transparente](media/rbf-tubo-montado.png)
![Montado, vista de cima com o tubo transparente](media/rbf-tubo-topo.png)
![Montado, vista lateral com o tubo transparente](media/rbf-tubo-lado.png)

**Animação (7 s, 20 fps, corte em z = 0, vista de cima):** a vareta entra pela guia, empurra o rolete 1,2 mm (alavanca gira 3,5°) quando a ponta passa y = 15,4 mm e recua:

[rbf-animacao.mp4](media/rbf-animacao.mp4)

## Observações de montagem

- **Fazer os furos do tubo com a guia externa** (seção acima) antes de instalar a estrutura interna; o gabarito é ferramenta de bancada e sai depois.

- A estrutura interna entra pela extremidade aberta do módulo do tubo antes de fechar; os furos radiais M3 da parede alinham com os bosses internos (ângulos `±55°` no plano z = 0).
- Os 2 parafusos M3 vêm de fora, normais à superfície, com cabeça cônica assentada no cone raso da parede; rosqueiam nas porcas M3 colocadas nos bolsões hexagonais dos bosses internos.
- O microswitch é fixado na prateleira interna com os 2 parafusos M2 (piloto Ø1,7; se usar inserto ou porca, ajustar `m2_piloto_d`/espessura).
- A vareta passa pelos furos Ø2,8 das duas paredes, pela guia Ø2,5 e sai do lado oposto; a bandeira é uma peça separada que desliza na ponta externa da vareta.

## Próximos passos

- [ ] Abrir no OpenSCAD e conferir visualmente montado/corte/explodido/animacao.
- [ ] Confirmar dimensões reais do microswitch (KW11-3Z comprado) e do tubo da missão; ajustar parâmetros.
- [x] Validar malha/encaixe (ver *Validação de malha e encaixe*).
- [x] Animação da inserção e do acionamento (`media/rbf-animacao.mp4`).
- [ ] Imprimir a guia externa e conferir o encaixe no tubo real (folga 0,2 mm) e a coaxialidade dos furos-guia.
- [ ] Confirmar em bancada o acionamento com o switch real (curso, folga e retorno do rolete).

## Licença

Modelo e documentação sob a licença do repositório (MIT).
