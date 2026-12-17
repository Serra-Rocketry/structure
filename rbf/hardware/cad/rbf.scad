// ============================================================================
// rbf.scad — Remove Before Flight (RBF) — estrutura genérica Serra Rocketry
//
// CONCEITO (v0.2):
//   • NADA preso por fora do tubo, exceto as cabeças cônicas Allen dos 2
//     parafusos M3 radiais (normais à superfície) e a própria vareta RBF.
//   • ESTRUTURA TODA POR DENTRO: guia reta Ø6/Ø2,5 de ponta a ponta da corda
//     secante (parede interna a parede interna) + cradle do microswitch +
//     duas sapatas internas com bolsão de porca M3, presas pelos 2 parafusos
//     radiais (um de cada lado).
//   • A vareta Ø2 × 200 mm ATRAVESSA o tubo inteiro: entra por um furo Ø2,8,
//     corre pela guia e SAI pelo furo da parede oposta.
//   • Microswitch KW11-3Z girado 90° em relação a Z: corpo/alavanca alinhados
//     à direção da vareta (eixo Y); alavanca pivota em Z e o rolete entra por
//     uma JANELA LATERAL na guia, sendo empurrado de lado pela vareta.
//     Com a vareta inserida o switch fica acionado; ao retirar, volta.
//   • Tubo do foguete renderizado transparente para ver o mecanismo dentro.
//
// MICROSWITCH: KW11-3Z genérico de impressora 3D
//   Referência de forma: GrabCAD "Microswitch" (microswitch-10) — KW11-3Z-B,
//   ~L19 × W6 × H17 mm (corpo 19,8 × 6,4 × 10,2 mm + alavanca/rolete).
//   Furos de montagem 2 × Ø2,35 mm, espaçamento 9,5 mm, para M2.
//
// ⚠️ MEDIDAS INICIAIS (hipóteses parametrizadas — conferir com as peças reais):
//   tubo ID 100 / parede 2; d_secante 38 mm; vareta Ø2 × 200 mm;
//   parafusos M3×10 Allen de cabeça cônica (90°), um radial de cada lado.
//
// MODOS:
//   montado | xray | corte | explodido | animacao | pecas
//   estrutura_interna | tubo | vareta | bandeira | endstop | guia_externa
// ============================================================================

modo = "montado";        // ver lista acima
avanco_estatico = 1;     // 0 = vareta fora (endstop livre) | 1 = inserida (acionado)
mostrar_parafusos = true;
mostrar_endstop = true;

// ---------- Tubo do foguete (referência visual, transparente no render) ----------
tubo_id      = 100;      // diâmetro interno [mm]
tubo_parede  = 2;        // parede [mm]
tubo_len     = 120;      // trecho modelado ao longo de Z [mm]
r_in  = tubo_id / 2;     // 50
r_out = r_in + tubo_parede; // 52
folga_tubo = 0.2;        // folga entre estrutura interna e o tubo [mm]
r_int1 = r_in - folga_tubo; // raio externo máximo da estrutura interna

// Guia externa de furacao (gabarito removivel, desliza no OD do tubo)
g_altura     = 20;       // altura axial do anel, centrada em z=0 [mm]
g_parede     = 4.5;      // espessura radial do anel sobre o OD do tubo [mm]
g_folga      = 0.2;      // folga radial de deslizamento no tubo [mm]
g_chanfro    = 1.0;      // chanfro externo das arestas [mm]
g_chanfro_in = 0.8;      // chanfro interno [mm]
g_marca_prof = 0.5;      // profundidade dos vincos de referencia [mm]

// ---------- Vareta / bandeira RBF ----------
d_secante      = 38;     // distância do eixo do tubo à linha da vareta (corda) [mm]
vareta_d       = 2;      // diâmetro da vareta [mm]
vareta_len     = 200;    // comprimento total da vareta [mm]
folga_guia     = 0.25;   // folga radial vareta/guia [mm]
guia_id        = vareta_d + 2*folga_guia; // furo da guia (2,5 mm)
guia_od        = 6.0;    // OD da guia impressa [mm]
furo_vareta_d  = 2.8;    // furo de passagem na parede do tubo (os dois lados) [mm]
saida_vareta   = 10.0;   // quanto a ponta sai além do OD na parede oposta [mm]
folga_fora     = 5.0;    // vareta "fora": ponta afastada da parede de entrada [mm]

bandeira_l     = 50;     // comprimento da bandeira [mm]
bandeira_h     = 25;     // altura da bandeira [mm]
bandeira_esp   = 1.0;    // espessura [mm]
bandeira_raio  = 3.0;    // raio dos cantos [mm]
bandeira_luva_r = 3.2;   // raio externo da luva no fim da vareta [mm]
bandeira_luva_l = 14;    // comprimento da luva [mm]

// ---------- Estrutura interna / parafusos M3 radiais ----------
m3_d            = 3.4;   // furo de passagem M3 [mm]
m3_len          = 10;    // comprimento do parafuso M3 (sob a cabeça) [mm]
m3_cab_d        = 6.0;   // diâmetro da cabeça cônica M3 (Allen escareado) [mm]
m3_cone_prof    = 0.8;   // profundidade do assento cônico na parede [mm]
m3_boss_comp    = 8.0;   // boss interno radial (comprimento) [mm]
r_boss0         = r_in - m3_boss_comp; // 42 mm (face interna do boss)
porca_m3_r      = 3.35;  // raio circunscrito do bolsão hexagonal da porca M3 [mm]
porca_m3_alt    = 2.8;   // profundidade do bolsão da porca M3 [mm]
screw_ang_off   = 12;    // deslocamento angular do parafuso em relação à corda [°]

// ---------- Microswitch genérico KW11-3Z ----------
sw_l            = 19.8;  // comprimento do corpo (local x → Y) [mm]
sw_h            = 10.2;  // altura do corpo (local z → X) [mm]
sw_t            = 6.4;   // espessura do corpo (local y → Z) [mm]
sw_furo_esp     = 9.5;   // espaçamento dos 2 furos de montagem [mm]
sw_furo_d       = 2.35;  // diâmetro dos furos de montagem [mm]
sw_furo_zoff    = 0.0;   // deslocamento dos furos na altura local [mm]
sw_lev_compr    = 14.5;  // distância do furo 1 ao centro do rolete [mm]
sw_lev_alt      = 1.5;   // altura do plano da alavanca acima do topo do corpo [mm]
sw_lev_esp      = 0.5;   // espessura da tira da alavanca [mm]
sw_lev_larg     = 4.0;   // largura da tira da alavanca [mm]
sw_roller_r     = 2.5;   // raio do rolete [mm]
sw_roller_larg  = 3.0;   // largura do rolete [mm]
curso_lever     = 1.2;   // deslocamento lateral do rolete quando acionado [mm]
m2_d            = 2.0;   // parafuso M2 (haste) [mm]
m2_len          = 10.0;  // comprimento do parafuso M2 [mm]
m2_cab_d        = 3.8;   // diâmetro da cabeça M2 [mm]
m2_cab_alt      = 1.3;   // altura da cabeça M2 [mm]
m2_piloto_d     = 1.7;   // furo piloto (autoatarraxante) na plataforma [mm]

y_switch        = 18.0;  // posição Y do centro do rolete (junto à saída) [mm]

// ---------- Derivados da geometria ----------
y_out_meia = sqrt(r_out*r_out - d_secante*d_secante); // 35,496 (parede externa)
y_in_meia  = sqrt(r_in*r_in   - d_secante*d_secante); // 32,496 (parede interna)
alpha_corda = atan2(y_out_meia, d_secante);           // ~43,05°

// 2 parafusos radiais (normais à superfície), um de cada lado, deslocados
// na circunferência em relação aos furos da vareta
alpha_m3 = [-alpha_corda - screw_ang_off, alpha_corda + screw_ang_off];

// Microswitch (local: x=comprimento, y=espessura, z=altura/alavanca)
sw_piv_x    = -sw_l/2;                  // pino da alavanca
sw_hole1_x  = -sw_furo_esp/2;           // furo 1 (lado do pino)
sw_roller_x = sw_hole1_x + sw_lev_compr;// centro do rolete: +9,75 mm
sw_arm      = sw_roller_x - sw_piv_x;   // braço da alavanca: 19,65 mm
sw_lev_z    = sw_h/2 + sw_lev_alt;      // plano da tira da alavanca
theta_max   = asin(min(curso_lever, sw_arm*0.95)/sw_arm);
// centro do rolete (local z) após deflexão máxima
roller_dz_def = -sw_arm*sin(theta_max) + sw_roller_r*cos(theta_max);
// posição global: local x→+Y, local y→+Z, local z→+X
X_roller_def = d_secante - vareta_d/2 - sw_roller_r; // tangente à vareta inserida
sw_xc = X_roller_def - sw_lev_z - roller_dz_def;     // centro do corpo em X
sw_yc = y_switch - sw_roller_x;                      // centro do corpo em Y

// Plataforma / prateleira do switch (parte da estrutura interna)
shelf_x0 = sw_xc - sw_h/2 - 2.0;
shelf_x1 = d_secante + 3.5;
shelf_y0 = sw_yc - sw_l/2 - 2.0;
shelf_y1 = sw_yc + sw_l/2 + 2.0;
shelf_z1 = -sw_t/2;                     // topo = base do corpo do switch (-3,2)
shelf_z0 = shelf_z1 - 4.0;              // base da prateleira (-7,2)
shelf_esp = shelf_z1 - shelf_z0;

// Vareta: posição Y da ponta em função do avanço (0..1)
Y_tip_ins = y_out_meia + saida_vareta;  // ponta sai na parede oposta
Y_tip_out = -y_out_meia - folga_fora;   // vareta totalmente fora
curso_insercao = Y_tip_ins - Y_tip_out;
function Y_tip_de(av) = Y_tip_out + av*curso_insercao;

// Kinemática do rolete: primeiro contato com a ponta da vareta
X_roller_open = sw_xc + sw_lev_z + sw_roller_r;
dx_rolete = d_secante - X_roller_open;
soma_raios = sw_roller_r + vareta_d/2;
dy_contato = sqrt(max(0, soma_raios*soma_raios - dx_rolete*dx_rolete));
Y_contato_tip = y_switch - dy_contato;

function clamp01(x) = x < 0 ? 0 : x > 1 ? 1 : x;
function suave(x) = x <= 0 ? 0 : x >= 1 ? 1 : x*x*(3 - 2*x);
function desloc_de(av) =
    curso_lever * suave(clamp01((Y_tip_de(av) - Y_contato_tip) /
                                (y_switch - Y_contato_tip)));

// animação ($t): pausa fora → inserção → pausa acionado → recolhe
function avanco_anim(t) =
    t < 0.12 ? 0 :
    t < 0.54 ? suave((t - 0.12)/0.42) :
    t < 0.86 ? 1 :
    t < 0.98 ? 1 - suave((t - 0.86)/0.12) : 0;

avanco = (modo == "animacao") ? avanco_anim($t) : avanco_estatico;

$fn = 96;

// ============================================================================
// GEOMETRIA — TUBO DO FOGUETE (transparente; 2 furos da vareta + 2 M3 radiais)
// ============================================================================
module tubo_foguete() {
    difference() {
        difference() {
            cylinder(r=r_out, h=tubo_len, center=true);
            cylinder(r=r_in, h=tubo_len+2, center=true);
        }
        // Furo da vareta atravessando os DOIS lados da parede (corda secante)
        translate([d_secante, 0, 0]) rotate([90,0,0])
            cylinder(d=furo_vareta_d, h=2*r_out + 10, center=true);
        // 2 furos radiais M3 + assento cônico 90° na face externa
        for (a = alpha_m3)
            rotate([0,0,a]) {
                translate([r_in - 1, 0, 0]) rotate([0,90,0])
                    cylinder(d=m3_d, h=tubo_parede + 2);
                translate([r_out - m3_cone_prof, 0, 0]) rotate([0,90,0])
                    cylinder(h=m3_cone_prof + 0.2,
                             r1=m3_d/2,
                             r2=m3_d/2 + m3_cone_prof + 0.2);
            }
    }
}


// ============================================================================
// GEOMETRIA — GUIA EXTERNA DE FURACAO (gabarito removivel, fora do tubo)
// ============================================================================
// Anel que desliza no OD do tubo com os furos-guia coaxiais aos furos do
// tubo: 2 radiais M3 (alpha_m3) e 2 Ø2,8 ao longo de Y em x=d_secante.
// Centrado em z=0 (plano dos furos). Na duvida, conferir folga com o tubo
// real: g_folga = 0,2 mm igual a folga da estrutura interna.
module guia_externa() {
    Rin  = r_out + g_folga;
    Rout = r_out + g_parede;
    H    = g_altura;

    difference() {
        // anel com chanfros externo e interno
        rotate_extrude(convexity=10, $fn=180)
            polygon([
                [Rin + g_chanfro_in, -H/2],
                [Rout - g_chanfro,  -H/2],
                [Rout, -H/2 + g_chanfro],
                [Rout,  H/2 - g_chanfro],
                [Rout - g_chanfro,  H/2],
                [Rin + g_chanfro_in, H/2],
                [Rin,  H/2 - g_chanfro_in],
                [Rin, -H/2 + g_chanfro_in]
            ]);

        // 2 furos-guia radiais M3
        for (a = alpha_m3)
            rotate([0,0,a])
                translate([r_in - 2, 0, 0]) rotate([0,90,0])
                    cylinder(d=m3_d, h=g_parede + 6);

        // 2 furos-guia coaxiais da vareta (eixos Y, x=d_secante, z=0)
        translate([d_secante, 0, 0]) rotate([90,0,0])
            cylinder(d=furo_vareta_d, h=2*Rout + 10, center=true);

        // vinco de orientacao em +X (apontar para o lado +X do tubo)
        linear_extrude(height=H + 2, center=true)
            polygon([[Rout + 0.2, -1.0], [Rout + 0.2, 1.0], [Rout - g_marca_prof, 0]]);

        // vinco da linha de centro (plano z=0) na circunferencia externa
        rotate_extrude(convexity=10)
            translate([Rout - g_marca_prof, -0.5])
                square([g_marca_prof + 0.2, 1.0]);
    }
}

// ============================================================================
// GEOMETRIA — MICROSWITCH KW11-3Z (local; alavanca articulada)
// ============================================================================
module microswitch(desloc=0) {
    theta = (sw_arm > 0) ? asin(min(desloc, sw_arm*0.95)/sw_arm) : 0;

    // corpo
    color("#1e1e1e")
    difference() {
        cube([sw_l, sw_t, sw_h], center=true);
        for (sx = [-1, 1])
            translate([sx*sw_furo_esp/2, 0, sw_furo_zoff])
                rotate([90,0,0])
                    cylinder(d=sw_furo_d, h=sw_t + 2, center=true);
    }

    // 3 terminais (solda)
    color("#c8c8c8")
    for (tx = [-6.5, 0, 6.5])
        translate([tx, 0, -sw_h/2 - 2.1])
            cube([2.4, 0.6, 4.6], center=true);

    // suportes laterais + eixo da alavanca (fixos no corpo)
    color("#1e1e1e")
    for (sy = [-1, 1]) {
        translate([sw_piv_x + 0.5, sy*(sw_lev_larg/2 + 0.7),
                   (sw_h/2 + sw_lev_z)/2 - 0.1])
            cube([1.6, 1.0, sw_lev_z - sw_h/2 + 1.2], center=true);
    }
    color("#8a8a8a")
    translate([sw_piv_x, 0, sw_lev_z]) rotate([90,0,0])
        cylinder(r=0.8, h=sw_lev_larg + 2.4, center=true);

    // alavanca + rolete (gira em torno do pino local y)
    translate([sw_piv_x, 0, sw_lev_z]) rotate([0, theta, 0]) {
        color("#b0b0b0")
            translate([sw_arm/2 + 0.3, 0, 0])
                cube([sw_arm + 0.6, sw_lev_larg, sw_lev_esp], center=true);
        color("#c0392b")
            translate([sw_arm, 0, sw_roller_r]) rotate([90,0,0])
                cylinder(r=sw_roller_r, h=sw_roller_larg, center=true);
        color("#8a8a8a")
            translate([sw_arm, 0, sw_roller_r]) rotate([90,0,0])
                cylinder(r=0.8, h=sw_roller_larg + 0.6, center=true);
    }
}

// Posição de montagem v0.2: girado 90° em relação a Z
// local x→+Y, local y→+Z, local z→+X (topo/alavanca aponta para a guia)
module microswitch_global(desloc=0) {
    translate([sw_xc, sw_yc, 0])
        rotate([0,0,90])
            rotate([90,0,0])
                microswitch(desloc);
}

// ============================================================================
// GEOMETRIA — ESTRUTURA INTERNA (guia ponta a ponta + cradle + sapatas M3)
// ============================================================================
module estrutura_interna() {
    difference() {
        intersection() {
            union() {
                // guia reta Ø6 / Ø2,5 ao longo da corda (será clipada na parede
                // interna; pontas acompanham a curvatura com folga_tubo)
                difference() {
                    translate([d_secante, 0, 0]) rotate([90,0,0])
                        cylinder(d=guia_od, h=2*y_in_meia + 4, center=true);
                    translate([d_secante, 0, 0]) rotate([90,0,0])
                        cylinder(d=guia_id, h=2*y_in_meia + 8, center=true);
                }

                // prateleira do microswitch
                translate([(shelf_x0+shelf_x1)/2,
                           (shelf_y0+shelf_y1)/2,
                           (shelf_z0+shelf_z1)/2])
                    cube([shelf_x1-shelf_x0,
                          shelf_y1-shelf_y0,
                          shelf_esp], center=true);

                // nervura sob a guia (une a prateleira à guia)
                translate([(d_secante - 3.6 + shelf_x1)/2,
                           (shelf_y0+shelf_y1)/2,
                           (shelf_z0 + (-2.7))/2])
                    cube([shelf_x1 - (d_secante - 3.6),
                          shelf_y1-shelf_y0,
                          (-2.7) - shelf_z0], center=true);

                // 2 bosses radiais + braços até as pontas da guia
                for (i = [0, 1]) {
                    a  = alpha_m3[i];
                    ys = i == 0 ? -y_in_meia : y_in_meia;
                    // boss cilíndrico radial
                    rotate([0,0,a])
                        translate([(r_boss0 + r_int1)/2, 0, 0])
                            rotate([0,90,0])
                                cylinder(r=5.5, h=r_int1 - r_boss0,
                                         center=true);
                    // braço/sapata ligando o boss à ponta da guia
                    hull() {
                        rotate([0,0,a])
                            translate([r_boss0 + 2.0, 0, 0])
                                cylinder(r=4.5, h=6, center=true);
                        translate([d_secante, ys, 0])
                            cylinder(r=3.0, h=6, center=true);
                    }
                }
            }
            // clipa toda a estrutura para dentro do tubo (folga_tubo)
            cylinder(r=r_int1, h=tubo_len*2, center=true);
        }

        // furo da guia (garante passagem livre após a união com os braços)
        translate([d_secante, 0, 0]) rotate([90,0,0])
            cylinder(d=guia_id, h=2*y_in_meia + 12, center=true);

        // JANELA LATERAL na guia para o rolete do switch (lado -X)
        // 4,6 mm em X (33,8..38,4): o rolete em repouso (centro x 35,7, r 2,5)
        // avança até x 38,2; com 3,2 de janela ele batia na parede da guia.
        translate([d_secante - 4.2, y_switch - 4.5, -2.2])
            cube([4.6, 9.0, 4.4]);

        // furos radiais M3 + bolsões hexagonais de porca nos bosses
        for (a = alpha_m3)
            rotate([0,0,a]) {
                translate([r_boss0 - 1, 0, 0]) rotate([0,90,0])
                    cylinder(d=m3_d, h=(r_int1 - r_boss0) + 4);
                translate([r_boss0 - 0.2, 0, 0]) rotate([0,90,0])
                    cylinder(r=porca_m3_r, h=porca_m3_alt + 0.2, $fn=6);
            }

        // furos piloto M2 na prateleira (fixação do microswitch)
        for (sy = [-1, 1])
            translate([sw_xc, sw_yc + sy*sw_furo_esp/2, shelf_z0 - 0.5])
                cylinder(d=m2_piloto_d, h=shelf_esp + 0.8);
    }
}

// ============================================================================
// GEOMETRIA — VARETA Ø2 × 200 mm + BANDEIRA
// ============================================================================
module vareta_geo(av=1) {
    yt = Y_tip_de(av);
    color("#b8bcc0")
    translate([d_secante, yt, 0]) rotate([90,0,0]) {
        // ponta levemente chanfrada
        cylinder(d1=0.8, d2=vareta_d, h=0.6);
        translate([0,0,0.6]) cylinder(d=vareta_d, h=vareta_len - 0.6);
    }
}

module bandeira_local() {
    difference() {
        union() {
            // luva que abraça a ponta da vareta (eixo Y, centrada na origem)
            rotate([90,0,0])
                cylinder(r=bandeira_luva_r, h=bandeira_luva_l, center=true);
            // placa arredondada no plano YZ (espessura em X)
            hull() {
                for (yy = [-bandeira_raio, -bandeira_l + bandeira_raio])
                    for (zz = [-bandeira_h/2 + bandeira_raio,
                               bandeira_h/2 - bandeira_raio])
                        translate([0, yy, zz]) rotate([0,90,0])
                            cylinder(r=bandeira_raio, h=bandeira_esp,
                                     center=true);
            }
        }
        // furo da vareta
        rotate([90,0,0])
            cylinder(d=vareta_d + 0.2, h=bandeira_luva_l + 2, center=true);
    }
}

module bandeira_geo(av=1) {
    y_end = Y_tip_de(av) - vareta_len;  // ponta externa da vareta
    y_s   = y_end + 8;                  // centro da luva (8 mm para dentro da ponta)
    color("#d62728")
    translate([d_secante, y_s, 0]) bandeira_local();
}

// ============================================================================
// GEOMETRIA — PARAFUSOS (M3 Allen cabeça cônica radial + M2 do switch)
// ============================================================================
module parafuso_m3_radial() {
    // haste M3×10 (da face do assento cônico para dentro)
    color("#9aa0a6")
        translate([r_out - m3_cone_prof - m3_len, 0, 0]) rotate([0,90,0])
            cylinder(d=3.0, h=m3_len);
    // cabeça cônica 90° (Allen escareado), assentada no cone da parede
    color("#b0b5ba")
        translate([r_out - m3_cone_prof, 0, 0]) rotate([0,90,0])
            cylinder(h=m3_cab_d/2 - m3_d/2,
                     r1=m3_d/2, r2=m3_cab_d/2);
    // sextavado interno decorativo da cabeça
    color("#404040")
        translate([r_out - m3_cone_prof + (m3_cab_d - m3_d)/2 - 0.20, 0, 0])
            rotate([0,90,0]) cylinder(d=1.8, h=0.25, $fn=6);
    // porca M3 no bolsão do boss interno
    color("#7d8287")
        translate([r_boss0 + 0.2, 0, 0]) rotate([0,90,0])
            cylinder(r=3.0, h=porca_m3_alt - 0.4, $fn=6);
}

module parafusos_m3(expl=0) {
    for (a = alpha_m3)
        rotate([0,0,a]) translate([expl, 0, 0]) parafuso_m3_radial();
}

module parafusos_m2() {
    for (sy = [-1, 1])
        translate([sw_xc, sw_yc + sy*sw_furo_esp/2, 0]) {
            color("#9aa0a6")
                translate([0, 0, sw_t/2 - m2_len])
                    cylinder(d=m2_d, h=m2_len);
            color("#b0b5ba")
                translate([0, 0, sw_t/2])
                    cylinder(d=m2_cab_d, h=m2_cab_alt);
        }
}

// ============================================================================
// CONJUNTO MONTADO
// ============================================================================
module conjunto(av=1, tubo_alpha=0.28) {
    desloc = desloc_de(av);

    // tubo do foguete: TRANSPARENTE para ver o endstop dentro
    color("#9fd3e8", tubo_alpha) tubo_foguete();

    // estrutura toda por dentro (guia ponta a ponta + cradle + switch)
    color("#2f6fb3") estrutura_interna();

    if (mostrar_endstop)
        microswitch_global(desloc);

    if (mostrar_parafusos) {
        parafusos_m3();
        parafusos_m2();
    }

    vareta_geo(av);
    bandeira_geo(av);
}

module explodido() {
    color("#9fd3e8", 0.28) tubo_foguete();

    translate([0, -110, 0]) {
        vareta_geo(1);
        bandeira_geo(1);
    }

    translate([80, 0, 0]) {
        color("#2f6fb3") estrutura_interna();
        if (mostrar_endstop) microswitch_global(desloc_de(1));
        if (mostrar_parafusos) parafusos_m2();
    }

    if (mostrar_parafusos)
        parafusos_m3(expl=25);
}

// ============================================================================
// RENDER
// ============================================================================
if (modo == "montado") {
    conjunto(avanco, 0.28);
}
else if (modo == "xray") {
    conjunto(avanco, 0.10);
}
else if (modo == "corte") {
    // meia-seção: remove z > 0 (plano z = 0 passa pela vareta e pelo switch)
    intersection() {
        conjunto(avanco, 0.35);
        translate([-280, -450, -280]) cube([560, 900, 280]);
    }
}
else if (modo == "explodido") {
    explodido();
}
else if (modo == "animacao") {
    conjunto(av=avanco, tubo_alpha=0.28);
}
else if (modo == "pecas") {
    // peças imprimíveis (estrutura interna + bandeira)
    color("#2f6fb3") translate([-25, 0, 0]) estrutura_interna();
    color("#d62728") translate([45, 0, 0]) bandeira_local();
}
else if (modo == "estrutura_interna") {
    estrutura_interna();
}
else if (modo == "tubo") {
    color("#9fd3e8", 0.35) tubo_foguete();
}
else if (modo == "guia_externa") {
    color("#f29e4c") guia_externa();
}
else if (modo == "vareta") {
    vareta_geo(avanco_estatico);
    bandeira_geo(avanco_estatico);
}
else if (modo == "bandeira") {
    color("#d62728") bandeira_local();
}
else if (modo == "endstop") {
    microswitch_global(desloc_de(avanco_estatico));
}
