// 400-EndArm assembly — placement model.
// Places the End Arm group about J3: the two Axis Intersection Halves on the L2 side, holding the
// 6808s the New Belt Pulley turns in (410-002 § THE BEARINGS); the End Arm Hub pegged to that pulley, with its Cap; the code
// disk on the pulley's end; and the two belt channels on their shafts: the inner channel (Internal
// Inner Pulley, its strakes, the External Inner Pulley) on the strake tube's 6703s, and the outer
// channel (the stainless tube, the Internal and External Outer Pulleys, the spacers) on its MR128s.
// It is the group as 008.7 builds it, for review by looking at it and for the clash check.
//
// FRAME. The End Arm Hub's own (420-001_EndArmHub.scad): J3 on +Z through the origin, the hub's top
// plate at z 4, the L3 spigot along +X. The arm is drawn straight: the L2 channel of the Axis
// Intersection along -X.
//
// PLACEMENT, each part by a feature it carries. Each frame below states where the part's own z
// lands; a part turned end for end runs its own z down.
//
//   - The New Belt Pulley's four pegs in the hub's four back holes, its pegged face on the hub's
//     top face (z 4); so its journals stand at z 4 .. 14 and 44 .. 51.
//   - Each Axis Intersection Half's 6808 on a journal, its pocket's floor (its lip; half A's through
//     the nominal #410-007 shim, SHIM) under the bearing's outer race and the journal's shoulder on
//     the inner race: halves A and B at z 5 .. 29 and 29 .. 53, seated face to face at z 29 and
//     bolted (410-001's JOINTS, B1), A's heads below, B's nuts above; the two 45 mm C-502 strakes in
//     the block's blind slots, centred between the floors. The L2 collar's flange in the halves'
//     groove, its neck and sleeve out along -X.
//   - The code disk's raised hub on the pulley's end face (z 51), its flat face out, so it turns
//     with the hub past the halves; on it each rod's washer and thin jam nut (008.7).
//   - The Cap under the hub as its whole bottom face (z -38 .. -30), the hub's foot F1 in its slot,
//     drawn onto the hub's face at z -30 by the rods, which run from its plain face, through the nuts
//     it traps, the hub (H1), the pulley and the code disk, to their thin jam nuts (008.7), and by the
//     two corner bolts J1 into nuts in the hub's top plate (420-001 § THE CAP'S BAND).
//   - The L3 tube's end on the counterbore floor, the datum, between the hub's bracket K1 and the
//     Cap's K2, drilled through K3; each of the two M3 bolts up from its washer under K2 through the
//     tube and the spigot into its nut in K4 (420-001 § CLAMP).
//   - The Internal Inner Pulley's band in the hub's cavity, its journal up through the hub's 6703
//     and the pulley's three 6703s; its boss's face on the hub 6703's inner race.
//   - The External Inner Pulley's counterbore floor on that journal's end, an MR128 in its B1 on the
//     stainless tube; the C-503 strakes (C503) dry in both pulleys, centred between the two
//     pulleys' blind slot ends that trap them (specs/004.1 row 15).
//   - The stainless tube's lower end in the Cap's MR128; the Internal Outer Pulley's hub end on
//     that bearing's inner race; a spacer between it and the Internal Inner Pulley; a second
//     spacer, then the External Outer Pulley, beyond the External Inner (008.7 steps 9-11, 18-20),
//     the tube's far end just past it. The set screws' nuts in their crush-rib traps, each screw's
//     cup point on the tube. STACK below derives each z.
//   - Each bearing on the seat or shoulder named where its z is set.
//
// Provisional: the turns of the pulleys and of the code disk about J3 are their own frames';
// nothing fixes them. The spacers' faces, and which bearing face each shoulder meets, are read from
// 008.7 and the parts, not from a drawing.
//
// GEOMETRY. The printed parts are the binary mesh cache `render.rs 400-EndArm --meshes` builds in
// out/asm/ (revised), so run it first. Vendor parts are envelopes at catalogue size.
//
// CLASH. assembly-clash.rs against endarm_assembly.clash.json. A bearing is three parts,
// <bearing>_inner, _outer and _shield, which `part` draws one at a time and PARTS does not list; so
// are the tool probes (PROBES), which check that a tool reaches its fastener.

use <420-001_EndArmHub.scad>
use <420-002_EndArmHubCap.scad>
use <410-001_AxisIntersectionHalf.scad>
use <410-007_BearingShim.scad>
use <410-008_L2ElbowCollar.scad>
use <421-001_InternalOuterPulley.scad>
use <430-001_ExternalOuterPulley.scad>
use <430-002_ExternalInnerPulley.scad>
use <410-002_NewBeltPulley.scad>
use <421-002_InternalInnerPulley.scad>
use <410-003_EndArmCodeDisk.scad>

part = "all";   // "all", or one name from PARTS for per-part export

$fn = 96;

// --- Bearings, at catalogue size (007.1): [d, D, B, the corner chamfer r_s min] ---------------
B6808       = j3_bearing("revised");   // C-402 (410-002 § THE BEARINGS)
B6703       = [17, 23, 4, 0.2];     // C-404
MR128       = [8, 12, 3.5, 0.1];    // C-405
RACE_FN     = 360;          // facets of the races' envelopes: their chords stand within the
                            // clash check's slack of the printed seats

// --- Placements: the hub-frame z of each part's own z = 0, and whether it turns end for end ------
AI_Z        = [5.000, 53.000];      // #410-001 halves; the second is turned end for end
PULLEY_Z    = 42.000;               // #410-002, end for end: its pegged face (38) on the hub's top (4)
DISK_Z      = 51.000 + code_disk_u1_top("revised");   // #410-003, end for end: U1's face (revised,
                                    // 410-003 § THE BEARINGS) on the pulley's end and the upper 6808's inner race (51)
CAP_Z       = -38.000;              // #420-002: its plain face, the hub's bottom face

// STACK. Two chains run along J3. The Cap, fixed in the hub, seats an MR128 on its pocket's floor
// (own z 4; revised, lower by 421-001's THE DROP); #421-001's hub end (own 17.5) sits on that
// bearing's inner race; the first spacer stands on #421-001's slotted face (33; revised, higher by
// THE DROP, so the face stays put while the pulley's band drops onto the Diff Shaft Pulley's, where
// the hub's lower belt lane must be: the second assert below); #421-002's face (30) on the spacer's
// flange; and its boss (16.5) under the inner race of the hub's 6703, whose outer race is on
// #420-001's seat (S1's floor, z -0.150, where its 45 deg cone starts). With the reference's spacer (1.800) that chain is 0.450
// too long; the revised spacer's hub is that much shorter (421-006 STACK_TRIM), and the assert below
// holds the chain closed. The second chain is clamped on the stainless tube by #421-001's and
// #430-001's set screws: #430-002's counterbore floor (ext_inner_journal_seat(), raised in the
// revised part so that both External bands stand on the Arm Body's belt lanes) on #421-002's journal
// end (-42.5), the second spacer on #430-002's far face (19.0), and #430-001's top face (32) on that
// spacer. The C-503 strakes' cut length (C503) follows the two pulleys' blind slot ends, whose
// distance that raise lengthened. The tube's lower end is 3.1 below #421-001's hub end (008.7); its upper end stands just
// past #430-001's far face (the rim's lower edge), nothing beyond it, and the asserts below hold the
// tube's cut length to that: its end at or up to TUBE_PROUD past that face, and #430-001's set screws,
// whose cup points clamp it, with SCREW_COVER of tube past each thread.
SEAT_FLOOR  = -0.150;                           // #420-001 S1's floor
SPACER_H    = 1.350;                            // #421-006 revised: 1.800 less STACK_TRIM
CAP_FLOOR   = CAP_Z + cap_seat_floor();         // #420-002 B2's floor
INT_OUTER_Z = CAP_FLOOR + MR128[2] - 17.500;    // #421-001
SPACER_A_Z  = INT_OUTER_Z + int_outer_top() + SPACER_H;   // #421-006, the first, end for end
INT_INNER_Z = SPACER_A_Z + 30.000;              // #421-002, end for end
EXT_INNER_Z = INT_INNER_Z + 42.500 + ext_inner_journal_seat();   // #430-002, end for end
SPACER_B_Z  = EXT_INNER_Z - 19.000;             // #421-006, the second
EXT_OUTER_Z = SPACER_B_Z + SPACER_H + 32.000;   // #430-001, end for end
SPACER_Z    = [SPACER_A_Z, SPACER_B_Z];
assert(abs(INT_INNER_Z - 16.500 - SEAT_FLOOR) < 1e-6, "the Cap-to-6703 chain does not close");
assert(norm([for (z = int_outer_band()) INT_OUTER_Z + z] - l3_belt_lanes()[1][0]) < 1e-6,
       "#420-001's lower belt lane is not #421-001's band where the stack places it");

TUBE        = [8.000, 6.000, 115.170, INT_OUTER_Z + 17.500 - 3.100];   // C-507: OD, ID, length, lower end z
TUBE_END    = TUBE[3] + TUBE[2];
TUBE_PROUD  = 2.000;    // the most the tube's end may stand past #430-001's far face
SCREW_COVER = 1.000;    // the least tube past each #430-001 set screw's thread
EXT_OUTER_FAR = EXT_OUTER_Z - ext_outer_far_face();        // #430-001's far face, z
EXT_OUTER_SCREW = EXT_OUTER_Z - ext_outer_set_nut().z;     // #430-001's set screws' axis, z
assert(TUBE_END >= EXT_OUTER_FAR - 1e-6 && TUBE_END <= EXT_OUTER_FAR + TUBE_PROUD,
       str("the stainless tube's ", TUBE[2], " mm ends ", TUBE_END - EXT_OUTER_FAR,
           " past #430-001's far face, not 0 to ", TUBE_PROUD));
assert(TUBE_END - EXT_OUTER_SCREW >= fastener_d("M3") / 2 + SCREW_COVER,
       str("#430-001's set screws stand under ", SCREW_COVER, " inside the stainless tube's end"));
// Each bearing's lower face. 6808s: on the halves' pocket floors (half A's on the shim), under
// 410-002's shoulders (14, 44). 6703s: the hub's on S1's floor; two on 410-002's lower pocket floor
// (12.5) and one on its upper (45.5) (008.7 step 7). MR128s: the Cap's on its pocket floor; one on
// #421-002's B2 floor (own 25.8); one on #430-002's B1 floor.
B6808_Z     = [7.000, 44.000];
B6703_Z     = [SEAT_FLOOR, 12.500 - 2 * B6703[2], 12.500 - B6703[2], 45.500];
MR128_Z     = [CAP_FLOOR, INT_INNER_Z - 25.800 - MR128[2], EXT_INNER_Z - ext_inner_mr128_floor()];
SHIM        = 0.300;                    // #410-007 under half A's 6808, the set's middle ring
assert(abs(AI_Z[0] + pocket_floor_z() - shim_room() + SHIM - B6808_Z[0]) < 1e-6,
       "half A's 6808 does not stand on the shim on its pocket's floor");

C502        = [2.337, 5.588];           // the block strakes' section: radial, tangential
C503        = [1.450, 4.500, 70.150];   // the inner channel's strakes: radial, tangential, length (#421-004)
C503_AT     = [int_inner_strake_r(), [90, 210, 330]];  // #421-002 S1: r, angles in its frame
C503_BAY    = [INT_INNER_Z - int_inner_slot_top(), EXT_INNER_Z - ext_inner_slot_foot()];
                                        // the two pulleys' blind slot ends that trap them, z
                                        // (421-002 and 430-002 § THE BLIND SLOTS)
C503_PLAY   = 0.400;                    // the strakes' end play between those ends
assert(abs(C503_BAY[1] - C503_BAY[0] - C503[2] - C503_PLAY) < 1e-6,
       str("the C-503 strakes stand ", C503_BAY[1] - C503_BAY[0] - C503[2], " short of their bay, not ", C503_PLAY));
ROD         = [3.000, rod_r("revised"), CAP_Z, 95.500];   // M3 all-thread (#410-006): Ø, centre r (the
                                        // hub's, for the revised parts drawn here: 420-001 § THE RODS),
                                        // lower z (flush with the Cap's plain face), length
ROD_TOP     = DISK_Z + fastener_washer_h("M3") + fastener_nut_h("M3", thin = true);   // the jam nut's top
ROD_NUT_Z   = CAP_Z + nut_trap_depth("M3");   // each rod's nut's face on its trap's floor in the Cap (N1)
assert(ROD[2] + ROD[3] <= ROD_TOP + 1e-9 && ROD[2] + ROD[3] >= ROD_TOP - fastener_nut_h("M3", thin = true) / 2,
       "the rod's top does not stand in its thin jam nut");

L3_TUBE     = [22.000, 20.070, 28.500, l3_axis_z(), 40.000];   // C-505: OD, ID, butt x, axis z (420-001 § THE L3 AXIS), stub length
// C-504's elbow end stops 1.0 short of the halves' blind end (x -37.5): its datum is the Arm Body's
// socket floor (specs/004.1 row 9), and this end slides in the channel under the collar.
// Its axis is the halves' C1, cut about the Arm Body's socket's axis (410-001 § L2 AXIS).
L2_AXIS_Z   = AI_Z[0] + tube_axis_z();
L2_TUBE     = [28.750, 26.213, -38.500, L2_AXIS_Z, 40.000];   // C-504: OD, ID, end x, axis z, stub length

// --- Frames -----------------------------------------------------------------------------------
module flip() rotate([180, 0, 0]) children();
module ai_frame(k) translate([0, 0, AI_Z[k]]) rotate(-90) if (k == 0) children(); else rotate([0, 180, 0]) children();
module pulley_frame()    translate([0, 0, PULLEY_Z]) flip() children();
module disk_frame()      translate([0, 0, DISK_Z]) flip() children();
module cap_frame()       translate([0, 0, CAP_Z]) rotate(180) children();
module int_outer_frame() translate([0, 0, INT_OUTER_Z]) children();
module spacer_frame(k)   translate([0, 0, SPACER_Z[k]]) if (k == 0) flip() children(); else children();
module int_inner_frame() translate([0, 0, INT_INNER_Z]) flip() children();
module ext_inner_frame() translate([0, 0, EXT_INNER_Z]) flip() children();
module ext_outer_frame() translate([0, 0, EXT_OUTER_Z]) flip() children();
// The L2 collar's frame (410-008's): its z = 0 on the halves' groove's inner face, its +Z out along
// -X, its +Y (the ears) up toward half B.
module collar_frame() multmatrix([[0, 0, -1, groove_y()[1]], [-1, 0, 0, 0], [0, 1, 0, L2_AXIS_Z], [0, 0, 0, 1]])
    children();

// --- Parts ------------------------------------------------------------------------------------
module printed(id) import(str("out/asm/", id, ".stl"), convexity = 10);

module hub()        color("#d4ad6b") printed("420-001");
module cap()        color("#c98a3a") cap_frame() printed("420-002");
module ai_a()       color("#9aa7b4") ai_frame(0) printed("410-001");
module ai_b()       color("#8795a3") ai_frame(1) printed("410-001-B");
module belt_pulley() color("#2f6db5") pulley_frame() printed("410-002");
module code_disk()  color("#5c8fd6") disk_frame() printed("410-003");
module int_outer()  color("#e0a458") int_outer_frame() printed("421-001");
module int_inner()  color("#7fb069") int_inner_frame() printed("421-002");
module spacer_a()   color("#e8c87a") spacer_frame(0) printed("421-006");
module spacer_b()   color("#e8c87a") spacer_frame(1) printed("421-006");
module ext_inner()  color("#6a9d58") ext_inner_frame() printed("430-002");
module ext_outer()  color("#d08c3a") ext_outer_frame() printed("430-001");
module l2_collar()  color("#c7a76b") collar_frame() printed("410-008");
module shim()       color("#e0d8c0") ai_frame(0) translate([0, 0, pocket_floor_z() - shim_room()]) printed("410-007");

// --- Fasteners, each in its sub-component's frame ----------------------------------------------
FASTENER_COLOR = "#6f7782";
// B1: the four face bolts, heads on half A's seats, nuts on half B's (410-001's JOINTS).
module ai_bolts() color(FASTENER_COLOR) {
    for (p = bolt_at()) ai_frame(0) translate([p.x, p.y, bolt_seat()]) mirror([0, 0, 1]) screw(bolt_size(), bolt_l());
    for (i = [0 : 3]) let(p = bolt_at()[i]) ai_frame(1) translate([p.x, p.y, nut_seat()]) mirror([0, 0, 1])
        rotate(bolt_turn()[i]) nut(bolt_size(), ribbed = true);
}
// The collar's two clamp screws and nuts.
module collar_fasteners() color(FASTENER_COLOR) collar_frame() elbow_collar_hardware();
// The set screws (cup point) on the stainless tube, through their nuts: three in each outer-channel
// pulley, the nut's bearing face on its trap's outer face; M3 x 6 in #421-001, and in #430-001 the
// length its S1 sets for the key (ext_outer_set_screw_l()).
SET_SCREW_L = 6;
module set_screws(at, slots, l = SET_SCREW_L) for (k = [0 : 2]) rotate(slots[0] + k * slots[1]) {
    translate(at) rotate([0, -90, 0]) nut("M3");
    translate([TUBE[0] / 2 + l, 0, at.z]) rotate([0, 90, 0]) set_screw("M3", l, "cup");
}
module int_outer_fasteners() color(FASTENER_COLOR) int_outer_frame() set_screws(int_outer_set_nut(), int_outer_set_slots());
module ext_outer_fasteners() color(FASTENER_COLOR) ext_outer_frame()
    set_screws(ext_outer_set_nut(), ext_outer_set_slots(), ext_outer_set_screw_l());

// --- Tool probes: not parts of the robot. `part` draws them for the clash check; "all" does not -----
// #430-001's L-key (ext_outer_key()) on one set screw, as the part's ACCESS states it: the short leg
// down S1 from the window, its end on the screw's drive end (the KEY[3] it engages inside the socket
// is not drawn, as the screw's socket is not), and the long arm's envelope swept about S1 through the
// stroke either side of axial, out past the web's underside. The leg is the round its corners sweep
// as it turns, and the arm a square of the key's across-corners. Pose 0 is the screw home, in the
// window on 300 deg of the part's frame, its leg seated on the drawn screw; pose 1 is the screw backed
// off, in the window on 60 deg. The window on 180 deg is the same as these, as nothing stands past the
// web's underside but the tube's end, so all three are reached (008.7). Every gap the probe leaves is
// checked at the fastener's clearance against the pulley.
module key_sweep(k, b, stroke) let(w = k[0] / sqrt(3), ro = key_arm_r(b), r0 = TUBE[0] / 2 + ext_outer_set_screw_l() + b)
    // The key's own frame: +Z out along S1, the long arm along +X at axial; mapped so +X is the part's -z.
    multmatrix([[0, 0, 1, 0], [0, 1, 0, 0], [-1, 0, 0, 0], [0, 0, 0, 1]]) {
        translate([0, 0, r0]) cylinder(r = w, h = ro - r0, $fn = 48);
        rotate(-stroke) rotate_extrude(angle = 2 * stroke, $fn = 180) translate([0, ro - 2 * w]) square([k[2], 2 * w]);
        for (a = [-stroke, stroke]) rotate(a) translate([0, -w, ro - 2 * w]) cube([k[2], 2 * w, 2 * w]);
    }
KEY_AT      = [300, 60];   // the windows the two poses are drawn in, the part's frame
module ext_outer_keys() color("#c0392b") ext_outer_frame() for (i = [0 : 1]) let(p = ext_outer_key_poses()[i])
    rotate(KEY_AT[i]) translate([0, 0, ext_outer_set_nut().z]) key_sweep(ext_outer_key(), p[0], p[1]);
// The L3 clamp's bolts are turned from below (008.1) with a 2.5 mm L-key (ISO 2936: short leg 18, long
// arm 56): on each bolt, the short leg seated on the head's face, as the round its corners sweep, and the
// long arm's full turn at its end.
L3_KEY      = [2.5, 18.0, 56.0];        // across flats, short leg, long arm
module l3_keys() color("#c0392b") let(w = L3_KEY[0] / sqrt(3), z0 = l3_clamp_low_z())
    for (x = l3_clamp_x()) translate([x, 0, z0]) mirror([0, 0, 1]) {
        cylinder(r = w, h = L3_KEY[1], $fn = 48);
        translate([0, 0, L3_KEY[1] - 2 * w]) cylinder(r = L3_KEY[2], h = 2 * w, $fn = 180);
    }
// The stage-2 belts' lanes beside the hub's brackets, #421-001's belt (lower) and #421-002's, as the
// hub's l3_belt_lanes() states them: both strands, parallel to X (the worst case), from 1.0 past the
// front face, clear of the C2 channels' mouths, to past the brackets' tips. The clash check holds
// the brackets and the tube the running gap off them.
BELT_LANE_X = [hub_front_face()[0] + 1.0, 60.0];
module belt_lane(k) color("#3a3a3a") let(y = l3_belt_lanes()[0], z = l3_belt_lanes()[1][k])
    for (s = [-1, 1]) translate([BELT_LANE_X[0], s > 0 ? y[0] : -y[1], z[0]])
        cube([BELT_LANE_X[1] - BELT_LANE_X[0], y[1] - y[0], z[1] - z[0]]);
PROBES = ["ext_outer_keys", "l3_keys", "belt_lane_lower", "belt_lane_upper"];   // `part` only, not in PARTS
// Each rod's washer and thin jam nut on the code disk's flat face, and its nut in the Cap's N1 trap
// (008.7), as the Cap's rod_nut_traps() places it.
module rod_nuts() color(FASTENER_COLOR) {
    for (a = [0 : 90 : 270]) rotate(a) translate([ROD[1], 0, DISK_Z]) {
        washer("M3");
        translate([0, 0, fastener_washer_h("M3")]) nut("M3", thin = true);
    }
    cap_frame() for (a = [0 : 90 : 270]) rotate(a) translate([ROD[1], 0, ROD_NUT_Z - CAP_Z])
        rotate(30) mirror([0, 0, 1]) nut("M3", ribbed = true);
}

module tube(od, id, h) difference() { cylinder(d = od, h = h); translate([0, 0, -1]) cylinder(d = id, h = h + 2); }

module shaft() color("#b8bcc0") translate([0, 0, TUBE[3]]) tube(TUBE[0], TUBE[1], TUBE[2]);

// The two 45 mm C-502 strakes (#410-004) in the block's blind slots, centred between the seated
// halves' slot floors.
module strakes_ai() let(s = block_strakes(), z0 = s[4] + (2 * (seat_z() - s[4]) - s[3]) / 2)
    color("#303030") ai_frame(0) for (a = s[1]) rotate(a)
        translate([s[0] - C502[0] / 2, -C502[1] / 2, z0]) cube([C502[0], C502[1], s[3]]);

// The three C-503 strakes (#421-004), centred between the two pulleys' blind slot ends that trap them.
module strakes_inner() let(z0 = (C503_BAY[0] + C503_BAY[1] - C503[2]) / 2)
    color("#303030") for (a = C503_AT[1]) int_inner_frame() rotate(a) let(r = C503_AT[0])
        translate([r - C503[0] / 2, -C503[1] / 2, INT_INNER_Z - z0 - C503[2]]) cube([C503[0], C503[1], C503[2]]);

// The four M3 all-thread rods, from the Cap's plain face up through its nuts, the hub, the pulley
// and the code disk into their thin jam nuts.
module rods() color("#707070") for (a = [0 : 90 : 270]) rotate(a)
    translate([ROD[1], 0, ROD[2]]) cylinder(d = ROD[0], h = ROD[3], $fn = 24);

// Square CF tube stubs, square to Y and Z: C-505 on the spigot to the counterbore's floor, C-504
// in the halves' channel to its blind end.
module square_tube(od, id, len) difference() {
    linear_extrude(len) offset(r = 1) offset(delta = -1) square(od, center = true);
    translate([0, 0, -1]) linear_extrude(len + 2) offset(r = 0.5) offset(delta = -0.5) square(id, center = true);
}
// C-505 carries the two holes drilled through the hub's K3 (420-001 § CLAMP).
module l3_tube() color("#202020") difference() {
    translate([L3_TUBE[2], 0, L3_TUBE[3]]) rotate([0, 90, 0]) square_tube(L3_TUBE[0], L3_TUBE[1], L3_TUBE[4]);
    l3_tube_holes();
}
// The L3 clamp (specs/004.1 row 18): each M3 x 30's washer and head under K2, its nut in K4. The hub owns
// where.
module l3_clamp_fasteners() color(FASTENER_COLOR) l3_clamp_hardware();
// J1, the Cap's two corner bolts beside the L3 tube: each M3 x 40's head on the Cap's plain face, its nut in the
// hub's top plate (420-001 § THE CAP'S BAND). The hub owns where.
module cap_bolts() color(FASTENER_COLOR) corner_hardware();
module l2_tube() color("#202020") translate([L2_TUBE[2], 0, L2_TUBE[3]]) rotate([0, -90, 0]) square_tube(L2_TUBE[0], L2_TUBE[1], L2_TUBE[4]);

// --- Bearings ---------------------------------------------------------------------------------
RACES = ["outer", "inner", "shield"];

// One race of a bearing [d, D, B, r_s] standing on z0: a third of the section each, so a race's
// land (the inner race's outside, the outer race's inside) is a third of the way across, where the
// parts that seat on one race keep their rebates (FITS in 410-002, 410-003, 420-002 and 421-001).
// The bore's and the outside's corners take the catalogue chamfer, so a race on a 45 deg seat
// cone's edge stands clear of the cone. The shield sits SHIELD below both faces.
SHIELD = 0.35;      // as 700-Differential's diff_hardware.scad draws it (HW_SHIELD)
module race(b, race, z0, $fn = RACE_FN) translate([0, 0, z0]) {
    w = (b[1] - b[0]) / 2;
    c = b[3];
    ri = b[0] / 2;
    ro = b[1] / 2;
    if (race == "inner")  rotate_extrude() polygon([[ri + c, 0], [ri + w / 3, 0], [ri + w / 3, b[2]],
                                                    [ri + c, b[2]], [ri, b[2] - c], [ri, c]]);
    if (race == "outer")  rotate_extrude() polygon([[ro - w / 3, 0], [ro - c, 0], [ro, c], [ro, b[2] - c],
                                                    [ro - c, b[2]], [ro - w / 3, b[2]]]);
    if (race == "shield") translate([0, 0, SHIELD]) tube(b[1] - 2 * w / 3, b[0] + 2 * w / 3, b[2] - 2 * SHIELD);
}

BEARINGS = ["b6808_a", "b6808_b", "b6703_hub", "b6703_lower_a", "b6703_lower_b", "b6703_upper",
            "mr128_cap", "mr128_inner", "mr128_ext"];
function bearing_of(b) =
    b == "b6808_a"       ? [B6808, B6808_Z[0]] :
    b == "b6808_b"       ? [B6808, B6808_Z[1]] :
    b == "b6703_hub"     ? [B6703, B6703_Z[0]] :
    b == "b6703_lower_a" ? [B6703, B6703_Z[1]] :
    b == "b6703_lower_b" ? [B6703, B6703_Z[2]] :
    b == "b6703_upper"   ? [B6703, B6703_Z[3]] :
    b == "mr128_cap"     ? [MR128, MR128_Z[0]] :
    b == "mr128_inner"   ? [MR128, MR128_Z[1]] :
                           [MR128, MR128_Z[2]];
RACE_PARTS = [for (b = BEARINGS, r = RACES) str(b, "_", r)];   // `part` only, not in PARTS

module bearing_in(b, r) let (s = bearing_of(b)) race(s[0], r, s[1]);
module bearing(b) color("#dcdcdc") for (r = RACES) bearing_in(b, r);

PARTS = ["hub", "cap", "ai_a", "ai_b", "belt_pulley", "code_disk", "int_outer", "int_inner",
         "spacer_a", "spacer_b", "ext_inner", "ext_outer", "shaft", "strakes_ai", "strakes_inner",
         "rods", "l3_tube", "l2_tube", "b6808_a", "b6808_b", "b6703_hub", "b6703_lower_a",
         "b6703_lower_b", "b6703_upper", "mr128_cap", "mr128_inner", "mr128_ext",
         "l3_clamp_fasteners", "cap_bolts", "shim", "l2_collar", "ai_bolts",
         "collar_fasteners", "int_outer_fasteners", "ext_outer_fasteners", "rod_nuts"];

module draw(p) {
  if (p == "hub")           hub();
  if (p == "cap")           cap();
  if (p == "ai_a")          ai_a();
  if (p == "ai_b")          ai_b();
  if (p == "belt_pulley")   belt_pulley();
  if (p == "code_disk")     code_disk();
  if (p == "int_outer")     int_outer();
  if (p == "int_inner")     int_inner();
  if (p == "spacer_a")      spacer_a();
  if (p == "spacer_b")      spacer_b();
  if (p == "ext_inner")     ext_inner();
  if (p == "ext_outer")     ext_outer();
  if (p == "shaft")         shaft();
  if (p == "strakes_ai")    strakes_ai();
  if (p == "strakes_inner") strakes_inner();
  if (p == "rods")          rods();
  if (p == "l3_tube")       l3_tube();
  if (p == "l2_tube")       l2_tube();
  if (p == "l3_clamp_fasteners") l3_clamp_fasteners();
  if (p == "cap_bolts")     cap_bolts();
  if (p == "shim")          shim();
  if (p == "l2_collar")     l2_collar();
  if (p == "ai_bolts")      ai_bolts();
  if (p == "collar_fasteners") collar_fasteners();
  if (p == "int_outer_fasteners") int_outer_fasteners();
  if (p == "ext_outer_fasteners") ext_outer_fasteners();
  if (p == "rod_nuts")      rod_nuts();
  if (p == "ext_outer_keys") ext_outer_keys();
  if (p == "l3_keys")       l3_keys();
  if (p == "belt_lane_lower") belt_lane(0);
  if (p == "belt_lane_upper") belt_lane(1);
  for (b = BEARINGS) if (p == b) bearing(b);
  for (b = BEARINGS, r = RACES) if (p == str(b, "_", r)) color("#dcdcdc") bearing_in(b, r);
}

// For ../robot_assembly.scad, which sees this file's modules and functions but not its variables.
function endarm_parts() = PARTS;
function endarm_l2_socket_z() = AI_Z[0] + socket_axis_z();   // the Arm Body's socket's axis, z, for ../robot_assembly.scad's check
// The parts that turn with J3, for ../robot_assembly.scad's pose: the hub and its cap, the New Belt Pulley and
// the code disk on it, the rods and the L3 clamp's hardware, and the bearings whose outer races the hub and
// cap seat. The Axis Intersection Halves and what they hold stay with L2; the pulley stacks are round about J3.
function endarm_l3_parts() = ["hub", "cap", "belt_pulley", "code_disk", "rods", "rod_nuts", "l3_clamp_fasteners",
                              "cap_bolts", "l3_tube", "b6703_hub", "b6703_lower_a", "b6703_lower_b", "b6703_upper",
                              "mr128_cap"];
// The belts' pulleys on J3, for ../robot_assembly.scad's belts, each [teeth, its band's centre z here]: the New
// Belt Pulley's two bands, J3's; the External Inner and Outer Pulleys', stage 1's; and the Internal Outer
// and Inner Pulleys' (420-001's l3_belt_lanes()), stage 2's. A part turned end for end runs its own z down.
function flipped_mid(z0, b) = z0 - (b[0] + b[1]) / 2;
function endarm_belts() = let(n = new_belt_pulley_bands(), t = new_belt_pulley_teeth(), l = l3_belt_lanes()[1]) [
  [[t, flipped_mid(PULLEY_Z, n[0])], [t, flipped_mid(PULLEY_Z, n[1])]],
  [[ext_pulley_teeth(), flipped_mid(EXT_INNER_Z, ext_inner_band())], [ext_pulley_teeth(), flipped_mid(EXT_OUTER_Z, ext_outer_band())]],
  [[int_outer_teeth(), (l[0][0] + l[0][1]) / 2], [int_inner_teeth(), (l[1][0] + l[1][1]) / 2]]];
module endarm_draw(p) draw(p);

for (p = PARTS) if (part == "all" || part == p) draw(p);
for (p = concat(RACE_PARTS, PROBES)) if (part == p) draw(p);
