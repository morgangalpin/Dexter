// #430-001 External Outer Pulley — parametric source.
// The outer channel's stage-1 driven pulley at the elbow: 90T in "previous",
// 108T in "revised" (DC-12). It is locked on the stainless tube by three M3 set
// screws, each running in an M3 nut held in a crush-rib slot (008.7; specs/004.1
// row 17). The shared definition, and what each configuration builds, is in
// external_pulley.scad.
//
// FRAME. The axis is +Z through the origin, the rim's lower edge at z 22.5 and
// the top face at z 32.0, the frame the End Arm group's J3-axis parts share.
// The windows and the slots are on 60, 180 and 300 deg. The reference mesh is
// already in this frame.
//
// CONSTRUCTION. The body is turned, so it is one revolved profile (the
// mesh-to-scad ladder's rung 3): bore, web, rim, flanges and the band's core,
// with external_pulley.scad's 90T band (rung 7). The windows are one 2D outline
// each (rung 1): the annulus between the hub and the rim, less the spokes,
// its inner corners rounded R3 and its outer R4 by two openings (rung 5), cut
// through the web, with its top edge's 45 deg chamfer as that outline summed
// with a cone. The nut slots and the set-screw holes are primitive cutters
// (rung 2), patterned. In "previous" each hole runs from the bore out through
// the rim and its teeth, as the reference's does; in "revised" it stops in its
// window, and the key reaches the set screw through the window (ACCESS below).
//
// "revised" keeps everything inside R_CUT, which is the whole web and the
// inner 2 mm of the rim, and adds the 108T rim, whole: no hole crosses it.
//
// Measured from the reference with scadmesh planes/slice/arcs/profile/teeth.
// The feature IDs are those of 430-001_ExternalOuterPulley.view.json, which
// labels each one on the mesh:
//
//     ID  feature                     value
//     B1  bore                        Ø8.000 (on the stainless tube), through the web
//     W1  web                         z 23.5 .. 32.0, bore to rim
//     R1  rim                         inner R24.0 above the web; below it R24.987
//                                     at z 22.5, chamfered to R24.0 at z 23.5
//     F1  flanges                     R29.487 z 22.5 .. 23.0, chamfered to R28.487
//                                     at z 24.0; R28.5 at z 30.5, chamfered to
//                                     R29.5 at z 31.5, R29.5 to z 32.0
//     T1  90T GT2 band                z 24.0 .. 30.5, tip R28.397, the rounded-tip
//                                     form
//     O1  windows, 3 on 60 deg        the annulus r 14.0 .. 24.0 between spokes
//         + 120 deg k                 4.0 wide on 0 deg + 120 deg k; inner
//                                     corners R3.0, outer R4.0; top edge chamfered
//                                     1.0 x 45 deg
//     N1  nut slots, 3 on the         2.5 radial (r 5.15 .. 7.65) x 5.5, open at
//         windows' angles             the web's underside; a flat roof at z 29.5,
//                                     its corners chamfered 1.5 x 45 deg
//     T1  (phase)                     a tooth on 0 deg
//     S1  set-screw holes             Ø3.000 at z 26.5 on each slot's radius,
//                                     from the bore out through the rim
//
// FITS (../print_fit.scad), revised only:
//
//     B1, on the Ø8 stainless tube                       press
//     N1, on the M3 nut (5.5 across flats, 2.4 thick)    slip, as joints.scad's
//                                                        side-slot nut_trap():
//                                                        the hex on S1's axis,
//                                                        its slot down through
//                                                        the web's underside, a
//                                                        pair of crush ribs the
//                                                        nut is pushed past; its
//                                                        inner face at NUT_IN
//                                                        (the reference's slot
//                                                        is line to line)
//     S1, on the M3 set screw                            slip; revised at SCREW_Z,
//                                                        1.15 higher, so the
//                                                        ribs stand inside the
//                                                        web (asserted), from
//                                                        the bore to the
//                                                        window only
//
// ACCESS, revised. Each S1 holds an M3 x SET_L cup-point set screw, turned by a
// 1.5 mm L-key through the window S1 opens into: the key's short leg runs down
// S1 to the socket, and its long arm stands in the window and leaves it past
// the web's underside (z 23.5), the End Arm's outer end, beyond which only the
// stainless tube's end stands, so every window is reachable. KEY's short leg, over the long arm's outer face, is the longest the ISO 2936
// and DIN 911 keys on sale have (14 to 16), engaged to ISO 4029's least socket
// depth. The arm's outer face then stands at key_arm_r(), inside the rim's
// r 24, and the key turns KEY_STROKE either side of axial, with the screw home
// and backed off BACKOFF, before the arm's corner comes FIT_SLIP off the rim
// at the web's underside (asserted; endarm_assembly.scad's key probes check the
// swept arm against the assembled group). Under the underside the rim's lower
// chamfer opens away from the arm. An M3 x 6 would put the arm at r 24.8,
// through the rim. No key on sale starts a screw from the window, which would
// take a short leg of 13.4, so the screw goes in from the bore, socket
// outward, and the key draws it out through its nut (008.7).

include <external_pulley.scad>

/* [Hidden] */
R_CUT      = 26.0;
RIM_LOWER  = [[1.090, 22.5], [1.090, 23.0], [0.090, 24.0]];
RIM_UPPER  = [[0.103, 30.5], [1.103, 31.5], [1.103, 32.0]];
function ext_outer_band() = [RIM_LOWER[2][1], RIM_UPPER[0][1]];   // the teeth between the rims, for the robot's belts
function ext_pulley_teeth() = EXT_TEETH;   // both External Pulleys'

BORE_D     = 8.000;                    // B1
TUBE_D     = 8.000;
WEB        = [23.500, 32.000];         // W1: z span
RIM        = [24.000, 24.987, 22.500]; // R1: inner r, r at the lower edge, lower edge z
FLANGES    = [29.487, 23.000, 28.487, 24.000, 28.500, 30.500, 29.500, 31.500];
                                       // F1: [r, z] pairs, bottom up
WINDOW     = [14.000, 24.000, 2.000, 3.000, 4.000, 1.000];
                                       // O1: inner r, outer r, spoke half-width,
                                       //     inner and outer corner R, chamfer
WINDOW_AT  = [60, 120];                // O1, N1, S1: first angle, pitch
SLOT       = [6.400, 2.500, 5.500, 29.500, 1.500];
                                       // N1: centre r, radial, tangential, roof z,
                                       //     roof's corner chamfer
SCREW      = [3.000, 26.500];          // S1: Ø, z
NUT        = [5.500, 2.400];           // M3 nut: across flats, thickness
M3_D       = 3.000;
NUT_IN     = 5.100;                    // N1 revised: the trap's inner face, r
SCREW_Z    = 27.650;                   // S1 revised: its z
SET_SCREW  = "M3";
SET_L      = 4;                        // S1 revised: the set screw's length (C-618, cup point)
KEY        = [1.500, 16.000, 46.000, 1.200];
                                       // S1 revised, its L-key: across flats, short leg over the
                                       //     long arm's outer face, long arm, engagement in the socket
KEY_STROKE = [50, 40];                 // the key's swing either side of axial, deg: screw home, backed off
BACKOFF    = 0.500;                    // the cup point's travel off the tube that frees the pulley

FITS = fit_clearances(config);
function screw_z() = config == "previous" ? SCREW[1] : SCREW_Z;
function nut_out() = NUT_IN + nut_trap_depth(SET_SCREW);   // N1 revised: the trap's outer face, r
// For the assembly, as revised draws them (whatever `config` a user of this file sees): each nut's
// bearing face on its trap's outer face, where the set screw's thrust seats it, on S1's axis, for
// the slot on +X; and the slots' first angle and pitch.
function ext_outer_set_nut()   = [NUT_IN + nut_trap_depth(SET_SCREW), 0, SCREW_Z];
function ext_outer_set_slots() = WINDOW_AT;
// The part's far face from its top face: the rim's lower edge, z.
function ext_outer_far_face() = RIM[2];
// The set screws' length; the key; and the key's poses, each [the screw's distance off home, its
// stroke either side of axial].
function ext_outer_set_screw_l() = SET_L;
function ext_outer_key()         = KEY;
function ext_outer_key_poses()   = [[0, KEY_STROKE[0]], [BACKOFF, KEY_STROKE[1]]];
// S1 revised: the key's long arm's outer face, r, with the screw b off home (its cup on the tube);
// and the r of the arm's outer corner where it passes the web's underside, turned a deg off axial.
function key_arm_r(b) = TUBE_D / 2 + SET_L + b - KEY[3] + KEY[1];
function key_corner_r(b, a) = let(h = SCREW_Z - WEB[0], c = KEY[0] / sqrt(3))
    norm([key_arm_r(b), h * tan(a) + c / cos(a)]);

let(hr = joint_hex_r(nut_trap_af(SET_SCREW))) if (config != "previous") {
    assert(NUT_IN - bore_d() / 2 >= JOINT_MIN_WALL, "N1's wall to the bore is under 1");
    assert(WINDOW[0] - nut_out() >= JOINT_MIN_WALL, "N1's wall to the window is under 1");
    assert(WEB[1] - screw_z() - hr >= JOINT_MIN_WALL - 1e-9, "N1's roof under the top face is under 1");
    assert(screw_z() - hr - JOINT_RIB_R >= WEB[0], "N1's ribs stand below the web");
    assert(TUBE_D / 2 + SET_L >= nut_out(), "S1's set screw, home, does not reach through its nut");
    for (p = ext_outer_key_poses()) assert(key_corner_r(p[0], p[1]) + FIT_SLIP <= WINDOW[1],
        str("S1's key comes within FIT_SLIP of the rim inside its stroke, ", p[1], " deg, ", p[0], " off home"));
}
function bore_d()  = max(BORE_D, fit_bore(TUBE_D, FITS[1]));
function slot()    = [max(SLOT[1], fit_bore(NUT[1], FITS[0])), max(SLOT[2], fit_bore(NUT[0], FITS[0]))];
function screw_d() = max(SCREW[0], fit_bore(M3_D, FITS[0]));

function body_profile() =
    let (rc = REF_ROOT_R - ROOT_CLEAR, f = FLANGES)
    [[bore_d() / 2, WEB[0]], [RIM[0], WEB[0]], [RIM[1], RIM[2]], [f[0], RIM[2]], [f[0], f[1]],
     [f[2], f[3]], [rc, f[3]], [rc, f[5]], [f[4], f[5]], [f[6], f[7]], [f[6], WEB[1]],
     [bore_d() / 2, WEB[1]]];

module window_round_2d() pulley_window_2d(WINDOW);

module at_windows() for (k = [0 : 2]) rotate(WINDOW_AT[0] + k * WINDOW_AT[1]) children();

// The windows' cutter: the outline through the web, and the top edge's
// chamfer as the outline at the chamfer's foot summed with a 45 deg cone.
module window_cutter() {
    c = WINDOW[5];
    translate([0, 0, WEB[0] - 1]) linear_extrude(WEB[1] - WEB[0] + 2) window_round_2d();
    minkowski() {
        translate([0, 0, WEB[1] - c]) linear_extrude(epsilon) window_round_2d();
        cylinder(r1 = 0, r2 = 2 * c, h = 2 * c, $fn = 48);
    }
}

// One nut slot's outline in its tangential plane [y, z]: straight sides from
// below the web up to the flat roof, its two top corners chamfered 45 deg.
function slot_outline(w) =
    let (c = SLOT[4])
    [[-w / 2, WEB[0] - 1], [w / 2, WEB[0] - 1], [w / 2, SLOT[3] - c], [w / 2 - c, SLOT[3]],
     [-w / 2 + c, SLOT[3]], [-w / 2, SLOT[3] - c]];

// One nut slot and its set-screw hole, on +X; the hole reaches `out`.
// Revised, the slot is joints.scad's side-slot nut trap, its frame turned so its axis runs out
// along +X from the nut's inner face to its outer one and its slot (its +X) runs down through the
// web's underside.
module slot_cutter(out) {
    s = slot();
    if (config == "previous")
        translate([SLOT[0], 0, 0]) rotate([90, 0, 90]) linear_extrude(s[0], center = true) polygon(slot_outline(s[1]));
    else translate([nut_out(), 0, screw_z()]) rotate([0, 90, 0])
        nut_trap(SET_SCREW, nut_trap_depth(SET_SCREW), screw_z() - WEB[0] + 1);
    translate([BORE_D / 2 - 1, 0, screw_z()]) rotate([0, 90, 0]) cylinder(d = screw_d(), h = out - BORE_D / 2 + 1, $fn = 48);
}

// The 90T pulley, before the slots and their holes are cut.
module body() {
    difference() {
        union() {
            rotate_extrude() polygon(body_profile());
            ref_band(FLANGES[3], FLANGES[5]);
        }
        at_windows() window_cutter();
    }
}

module external_outer_pulley() {
    out = config == "previous" ? FLANGES[6] + 1 : WINDOW[0] + 1;   // through the rim, or into the window
    difference() {
        external_pulley(R_CUT, RIM_LOWER, RIM_UPPER) body();
        at_windows() slot_cutter(out);
    }
}

external_outer_pulley();
