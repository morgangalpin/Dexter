// #430-002 External Inner Pulley — parametric source.
// The inner channel's stage-1 driven pulley at the elbow: 90T in "previous",
// 108T in "revised" (DC-12). It turns on the stainless tube on an MR128 in its
// B1 (revised; 008.7) and takes the Internal Inner Pulley's three C-503
// strakes in its slots, which carry its drive across the elbow (specs/004.1 row
// 15). The shared definition, and what each configuration builds, is in
// external_pulley.scad.
//
// FRAME. The axis is +Z through the origin, the rim's lower face at z 19.0 and
// the hub's top at z 35.5, the frame the End Arm group's J3-axis parts share.
// The windows and the slots are on 90, 210 and 330 deg. The reference mesh is
// already in this frame.
//
// CONSTRUCTION. As #430-001's: one revolved profile (the mesh-to-scad
// ladder's rung 3) holding the hub's bore, cone and counterbore, the web, the
// rim and flanges and the band's core, with external_pulley.scad's 90T band
// (rung 7); the windows are external_pulley.scad's window outline (rung 1,
// corners by openings, rung 5) cut through the web; the slots are primitive
// cutters (rung 2), patterned.
//
// "revised" keeps everything inside R_CUT — the hub, the spokes and the inner
// 1.4 mm of the rim — and adds the 108T rim outside it.
//
// Measured from the reference with scadmesh planes/slice/arcs/profile/teeth.
// The feature IDs are those of 430-002_ExternalInnerPulley.view.json, which
// labels each one on the mesh:
//
//     ID  feature                     value
//     H1  hub                         R10.5, z 19.0 .. 35.5
//     B1  bore                        Ø11.974 z 19.0 .. 22.6, a 45 deg cone to
//                                     Ø9.0 at z 24.1, Ø9.0 to z 27.5
//     B2  counterbore                 Ø17.0, z 27.5 .. 35.5
//     W1  web and rim                 z 19.0 .. 28.5; rim inner R25.072
//     F1  flanges                     R29.5 z 19.0 .. 19.4, chamfered to R28.397
//                                     at z 20.5; from R28.397 at z 27.0 chamfered
//                                     to R29.5 at z 28.1, R29.5 to z 28.5
//     T1  90T GT2 band                z 20.5 .. 27.0, as #430-001's
//     O1  windows, 3 on 90 deg        the annulus r 10.5 .. 25.072 between spokes
//         + 120 deg k                 4.0 wide on 30 deg + 120 deg k; every
//                                     corner R4.0; through the web
//     S1  strake slots, 3 on the      5.0 tangential x 2.0 radial about r 7.091,
//         windows' angles             from the lower face up into B2 (revised:
//                                     THE BLIND SLOTS); each mouth
//                                     chamfered 0.25 x 45 deg into B2's floor,
//                                     the chamfer's outer corners clipped at
//                                     r 8.6 (measured; unclipped, they cut 0.29
//                                     into B2's wall); the 210 deg slot's mouth
//                                     is plain on its side toward 300 deg
//
// FITS (../print_fit.scad), revised only:
//
//     B2, on the Internal Inner Pulley's Ø17 journal end      slip (two printed
//                                                             parts; the
//                                                             reference is line
//                                                             to line); its floor,
//                                                             which seats on the
//                                                             journal's end, at z
//                                                             28.85, B2_RAISE above
//                                                             the reference's, so
//                                                             the External pair
//                                                             stands that much
//                                                             further out along J3,
//                                                             each band on its Arm
//                                                             Body belt lane
//                                                             (endarm_assembly.scad
//                                                             § STACK). S1 runs up
//                                                             to the raised floor
//                                                             (THE BLIND SLOTS)
//     B1, on an MR128's Ø12 OD                                press: the
//                                                             reference's pocket
//                                                             is the seat, which
//                                                             no step filled; its
//                                                             cone becomes a flat
//                                                             floor under the
//                                                             outer race, relieved
//                                                             FIT_RUN deep inside
//                                                             FIT_SLIP past the
//                                                             outer race's land,
//                                                             as the Cap's B2; the
//                                                             floor at z 23.0, so
//                                                             the bearing's face
//                                                             stands FIT_RUN inside
//                                                             H1's face, which the
//                                                             Pulley Spacer bears on
//     S1, on the C-503 strake (1.45 x 4.50)                   press, both ways
//                                                             (the reference's
//                                                             slot stood 0.25 a
//                                                             side, +-2 deg of
//                                                             play with no epoxy);
//                                                             blind (THE BLIND
//                                                             SLOTS)
//
// Below B1, the Ø9.0 bore stands 0.5 a side off the Ø8 stainless tube, the
// running clearance, and keeps its size.
//
// THE BLIND SLOTS, revised only. S1 stands on the strakes' radius, which
// #421-002 owns (int_inner_strake_r(), 421-002 § THE BLIND SLOTS): r 6.293, so
// r 5.518 .. 7.068 at press. That is inside B1's Ø12.1 seat, so S1 no longer
// runs down past the MR128 (where, on r 7.091, it stood 0.27 off the seat): it
// rises from SLOT_FOOT, JOINT_MIN_WALL or more over the seat's relief, into
// B2's floor, where the strakes come in from #421-002's journal end. Its foot
// is the strakes' end stop on this side, so the strakes are trapped between the
// two pulleys' blind ends, not between the Pulley Spacers. Each mouth's chamfer
// is kept off the slot's inner face, which would otherwise stand 0.77 off the
// bore at the floor. Revised S1 runs z 24.6 .. 28.85 (4.25 deep, against 9.85
// through); its walls are 1.018 to the bore, 1.101 over the relief and 3.07 to
// O1 at its corners. Each wall is asserted.

include <external_pulley.scad>
use <421-002_InternalInnerPulley.scad>   // the strakes' radius (THE BLIND SLOTS)

/* [Hidden] */
R_CUT     = 26.5;
RIM_LOWER = [[1.103, 19.0], [1.103, 19.4], [0.000, 20.5]];
RIM_UPPER = [[0.000, 27.0], [1.103, 28.1], [1.103, 28.5]];
function ext_inner_band() = [RIM_LOWER[2][1], RIM_UPPER[0][1]];   // the teeth between the rims, for the robot's belts

HUB       = [10.500, 19.000, 35.500];          // H1: radius, z span
BORE      = [11.974, 22.600, 9.000, 24.100, 27.500];
                                               // B1: Ø, top of that Ø, Ø below the
                                               //     cone, its z, its top z
COUNTERBORE_D = 17.000;                        // B2
JOURNAL_D = 17.000;                            // #421-002's journal, nominal
B2_RAISE  = 1.350;                             // B2 revised: its floor this much nearer its mouth

function counterbore_d() = max(COUNTERBORE_D, fit_bore(JOURNAL_D, fit_clearances(config)[0]));
// B2 revised: its floor, z, which seats on #421-002's journal end, for the assembly (whatever
// `config` a user of this file sees); and the floor this configuration draws.
function ext_inner_journal_seat() = BORE[4] + B2_RAISE;
function b2_floor() = config == "previous" ? BORE[4] : ext_inner_journal_seat();
WEB_TOP   = 28.500;                            // W1
RIM_IN    = 25.072;                            // W1
FLANGES   = [29.500, 19.400, 20.500, 27.000, 28.100];
                                               // F1: r, the lower chamfer's top z,
                                               //     the band's span, the upper
                                               //     chamfer's top z
WINDOW    = [10.500, 25.072, 2.000, 4.000, 4.000];   // O1, as pulley_window_2d() takes it
WINDOW_AT = [90, 120];                         // O1, S1: first angle, pitch
SLOT      = [7.091, 5.000, 2.000, 0.250, 8.600];
                                               // S1: centre r, tangential, radial,
                                               //     mouth chamfer into B2's floor,
                                               //     the radius that clips its corners
SLOT_PLAIN = [0, -1, 0];                       // S1: each slot's unchamfered side, by k
SLOT_FOOT = 24.600;                            // S1 revised: its blind foot, z (THE BLIND SLOTS)
STRAKE    = [1.450, 4.500];                    // C-503: radial, tangential
MR128     = [12.000, 5.333, 3.500];            // its OD, its outer race's land (d + 2 (D - d) / 3), its width

FITS      = fit_clearances(config);
function slot() = config == "previous" ? [SLOT[2], SLOT[1]] : [fit_bore(STRAKE[0], FITS[1]), fit_bore(STRAKE[1], FITS[1])];
function slot_r() = config == "previous" ? SLOT[0] : int_inner_strake_r();
function slot_foot() = config == "previous" ? HUB[1] - 1 : SLOT_FOOT;
// S1 revised: its foot, z, the strakes' end stop on this side, for the assembly (whatever `config`
// a user of this file sees).
function ext_inner_slot_foot() = SLOT_FOOT;
function seat_r() = fit_bore(MR128[0], FITS[1]) / 2;   // B1 revised
// B1 revised: the MR128's seat, z, so the bearing's face stands FIT_RUN inside H1's face at z 19,
// which the second Pulley Spacer's flange bears on (it turns with the other channel).
function ext_inner_mr128_floor() = HUB[1] + MR128[2] + FIT_RUN;
// B1 revised, from its mouth in: the seat's wall to its floor, the floor in to the relief, the
// relief down to the bore.
function seat_profile() = let(b = BORE, f = ext_inner_mr128_floor(), rl = MR128[1] + FITS[0], zr = f + FITS[2])
    [[b[2] / 2, zr], [rl, zr], [rl, f], [seat_r(), f]];

// THE BLIND SLOTS' walls: S1's inner face to the bore, its foot to B1's floor and over the relief's
// corner, and its outer corners to O1.
function slot_walls() = let(ri = slot_r() - slot()[0] / 2, ro = slot_r() + slot()[0] / 2, w = slot()[1] / 2,
                            f = ext_inner_mr128_floor(), rl = MR128[1] + FITS[0], zr = f + FITS[2])
    [ri - BORE[2] / 2, slot_foot() - f, norm([max(0, ri - rl), slot_foot() - zr]), WINDOW[0] - norm([ro, w])];
if (config == "revised") let(w = slot_walls()) {
    assert(w[0] >= JOINT_MIN_WALL, str("S1's inner face stands ", w[0], " outside the bore"));
    assert(w[1] >= JOINT_MIN_WALL, str("S1's foot stands ", w[1], " over B1's floor"));
    assert(w[2] >= JOINT_MIN_WALL, str("S1's foot stands ", w[2], " off the relief"));
    assert(w[3] >= JOINT_MIN_WALL, str("S1's corners stand ", w[3], " inside O1"));
    echo(ext_inner_slot_walls = w);
}

function body_profile() =
    let (rc = REF_ROOT_R - ROOT_CLEAR, f = FLANGES, b = BORE)
    concat([[config == "previous" ? b[0] / 2 : seat_r(), HUB[1]], [f[0], HUB[1]], [f[0], f[1]], [REF_TIP_R, f[2]], [rc, f[2]],
     [rc, f[3]], [REF_TIP_R, f[3]], [f[0], f[4]], [f[0], WEB_TOP], [HUB[0], WEB_TOP],
     [HUB[0], HUB[2]], [counterbore_d() / 2, HUB[2]], [counterbore_d() / 2, b2_floor()],
     [b[2] / 2, b2_floor()]], config == "previous" ? [[b[2] / 2, b[3]], [b[0] / 2, b[1]]] : seat_profile());

// The 90T pulley.
module body() {
    difference() {
        union() {
            rotate_extrude() polygon(body_profile());
            ref_band(FLANGES[2], FLANGES[3]);
        }
        for (k = [0 : 2]) rotate(WINDOW_AT[0] + k * WINDOW_AT[1]) {
            translate([0, 0, HUB[1] - 1]) linear_extrude(WEB_TOP - HUB[1] + 2) pulley_window_2d(WINDOW);
            translate([slot_r(), 0, (slot_foot() + b2_floor() + 1) / 2])
                cube([slot()[0], slot()[1], b2_floor() + 1 - slot_foot()], center = true);
            mouth_chamfer(SLOT_PLAIN[k]);
        }
    }
}

// A slot's mouth chamfer into B2's floor, on +X: the hull of the slot's
// section at the chamfer's foot and its section grown by the chamfer at the
// floor, but not on a plain side (-1 for -Y), nor in revised on the inner
// face (THE BLIND SLOTS), its outer corners clipped.
module mouth_chamfer(plain) {
    c = SLOT[3] + epsilon;
    ci = config == "previous" ? c : 0;
    y0 = -slot()[1] / 2 - (plain == -1 ? 0 : c);
    y1 = slot()[1] / 2 + c;
    intersection() {
        cylinder(r = SLOT[4], h = 2 * b2_floor());
        translate([slot_r(), 0, b2_floor()]) hull() {
            translate([0, 0, -SLOT[3]]) cube([slot()[0], slot()[1], epsilon], center = true);
            translate([-slot()[0] / 2 - ci, y0, epsilon]) cube([slot()[0] + ci + c, y1 - y0, epsilon]);
        }
    }
}

module external_inner_pulley() {
    external_pulley(R_CUT, RIM_LOWER, RIM_UPPER) body();
}

external_inner_pulley();
