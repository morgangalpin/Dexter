// 900-ToolInterface assembly — placement model.
// Places the roll stack (Roll Body, Roll Driver on its two 6703s, Span Mount with its strake) and the two
// XL-320s that turn it and the span, the interface every gripper mounts on, so it can be reviewed for fit
// by looking at it. A gripper's own assembly (920-ParallelGripper/gripper_assembly.scad) `use`s this file
// and places its parts on the Span Mount by sm_frame().
//
// FRAME. The Roll Body's own (911-001_RollBody.scad): the roll axis on +Z through the origin, its ring
// from z 3.5 to 16.5. ROLL turns the roll stack about it.
//
// PLACEMENT, each part by a feature it carries (specs/008.11):
//
//   - The Roll Driver's shaft in the two 6703s, its end flush with the far bearing (step 8): its shaft
//     z 8 .. 21 on the bearings' span z 3.5 .. 16.5, so its frame stands 4.5 lower.
//   - The 6703s in the Roll Body's seats, against the shoulder's faces (step 4).
//   - The Span Mount's ring foot (z -2.5) on the Roll Driver's end (its z 21), their M2 bolt circles at
//     r 6 on 45 deg in line (steps 7 and 17): its frame stands 19 higher.
//   - The strake in the Span Mount's slot, its top at the notch's top, z 26.2, and P1's pad (#912-004)
//     FIT_PRESS off its +X face, with P1's M2 set screw on the pad's back and its nut on its trap's outer
//     face (steps 1-2; 912-001_SpanMount.scad's pinch_hardware).
//   - The four countersunk M2 x 20 roll bolts threaded up through the Roll Driver (step 7), each head in
//     C2, its top 0.1 under F1 (911-002_RollDriver.scad's roll_head_top), through the Span Mount's H1,
//     into an M2 nut in the hex trap on its K1 pocket's floor, a vertex radial as the trap stands (steps
//     17-18). The file echoes how far each bolt ends above its nut.
//   - The roll XL-320 by its engagement with the Roll Driver (steps 20-21): its horn's four Ø4 holes on
//     N1's bosses put its axis on the roll axis and set the horn's turn, which rolls with the Roll
//     Driver; the case does not roll. Along the axis the Roll Body holds the case (step 22): its front
//     face on the three P1 bosses (z -0.5), its tab end inside F1's rim, its tab holes under H1. The
//     file echoes how far the horn's face stands under the Roll Driver's flange and the roll bolts'
//     heads.
//   - The Roll Body's two M2 x 20 bolts in H1's outer holes (step 22), each head on its counterbore's
//     floor, through the servo's tab into an M2 nut on the floor of the front plate's inner counterbore.
//     The file echoes how far each ends past its nut.
//   - The span XL-320's case on the Span Mount: its front face on V1's +X face, its side pads on F1
//     with N1's nubs in their rivet holes, its tab holes on H2, so that its axis is E1's (steps 25-26).
//     Its horn is off (step 24), and its spline is turned so that its teeth and key meet the Span
//     Driver's B1 and K2 as a gripper's assembly places the driver (step 36).
//   - The two M2 x 12 span bolts through H2 and the servo's tab, with an M2 washer in the tab's back
//     counterbore and a nut on it (step 26). With a gripper's base on the Span Mount, each comes in through
//     the base (span_socket.scad's S4), its head on the base's seat; alone here, its head stands on V1's
//     -X face. The file echoes how far each bolt ends beyond its nut through a base.
//
// THE TOOL INTERFACE BODY (#900-001), which holds the roll XL-320's case (step 10), is placed by the
// case (TOOL_BODY_PARTS): ../robot_assembly.scad mounts it on the arm and draws this frame in it
// (tool_in_ti()), and this file draws it in this frame (ti_in_tool()) for its own clash check only, so a
// gripper's assembly does not. S1, x -38.04 .. -14.04 in the body's frame, is the case's 24 depth, its
// front face on S1's -X end (revised stands F1 FIT_SLIP off it), its floor (z -5) takes the case's near
// end and its 57 deg sides the end's chamfers, which puts the flange's axis (z 4, 9 above the floor) on
// the case's, the roll axis. F2's bore then stands round the Roll Body's ring (Ø33) from its foot (z 3.5)
// to z 7.2 of this frame. Its three M3 x 10 bolts come in along B1 from the lobes' end faces through
// their nuts in N1 onto the arm's strakes in P1 (step 3). The Roll Body's four seats under its ring bear
// on F1's -X face, and its four M2 x 16 socket head bolts stand in M1, each head on the ring's top with no
// washer, into an M2 nut on its trap's floor in F1 (step 23; 911-001_RollBody.scad § THE M1 BOLTS). The
// file echoes how far each ends past its nut and how far its head stands under the Span Mount.
//
// NOT DRAWN. The gripper and the Span Driver, which a gripper's assembly places.
//
// GEOMETRY. The printed parts are the binary mesh cache `render.rs 900-ToolInterface --meshes` builds
// in out/asm/ (revised), so run it first. Bearings are drawn at catalogue size as three parts each
// (outer and inner race, shield): `part` draws one race alone, and PARTS lists the bearings as one part.
// The XL-320s are ../c102_servo.scad's placement model, each drawn as two parts: its case, and its
// output (the roll servo's horn, the span servo's bare spline), which turns on it. The screws, nuts and
// washers are ../joints.scad's hardware solids (CR-3A21), but for the countersunk roll bolts, which are
// 911-002_RollDriver.scad's roll_bolt.

include <../joints.scad>
use <../c102_servo.scad>
use <span_socket.scad>
use <911-002_RollDriver.scad>    // roll_bolt, roll_bolt_l, roll_head_top
use <912-001_SpanMount.scad>     // trap_floor, pinch_hardware
use <911-001_RollBody.scad>      // m1_holes, m1_ring_z, m1_seat
use <900-001_ToolInterfaceBody.scad>   // m2_nuts, m2_trap_floor, f1_x

part = "all";   // "all", or one name from PARTS or RACE_PARTS for per-part export
ROLL = 0;       // roll angle, deg

$fn = 96;

// --- Features, each in its own part's frame ---------------------------------
RD_DROP     = 4.500;                     // #911-002 shaft z 8 on the #911-001 bearing span's z 3.5
RD_FLANGE   = 7.300;                     // #911-002 F1's underside
SM_RISE     = 19.000;                    // #912-001 ring foot z -2.5 on #911-002's end z 21
STRAKE      = [2.337, 5.588, 1.200, 26.200];   // C-502 across x and y in #912-001's frame, z span
B6703       = [17, 23, 4, [3.5, 12.5]];  // bore, OD, width, z of each in #911-001
B6703_RACES = [18.8, 21.2];              // inner race OD, outer race ID
ROLL_BOLT   = [roll_bolt_l(), roll_head_top()];   // countersunk M2 x 20: overall length; its head's top z in #911-002
K1_FLOOR    = trap_floor();              // #912-001 K1's nut trap's floor z, under each roll bolt's nut
PCD_R       = 6;                         // #911-002 B1, #912-001 H1 and K1
ROLL_SERVO  = -0.500;                    // C-102's front face on #911-001's P1 bosses (z -0.5 .. 0)
RB_CBORE    = 13.500;                    // #911-001 H1's counterbore floor, under an M2 x 20's head (step 22)
RB_BOLT     = 20;                        // the Roll Body's step-22 bolts: M2 x 20 socket head
RB_HOLES    = [c102_tab_holes()[1], c102_tab_holes()[2]];   // #911-001 H1's outer pair, on the servo's tab holes
SPAN_SERVO  = [7.243, 14.139, 16.000];   // C-102's front face on #912-001 V1's +X face; its axis on E1's (y, z)
SPAN_TURN   = 235;                       // C-102's output turn: #912-002's K2 stands at 215 deg in its (x, z), which
                                         // is 90 - 215 = 235 deg in the servo's (x, y), and on one of B1's teeth
M2X12       = 12;                        // the span bolts: M2 x 12 socket head (ISO 4762)
V1_T        = 3.500;                     // #912-001 V1's thickness, x 3.743 .. 7.243
// Under a span bolt's head, z in the servo's frame: on a gripper's base's seat, or on V1's -X face.
function span_head_z(seated) = seated ? span_bolt_seat_y() + SPAN_SERVO.x : V1_T;

// --- Frames -----------------------------------------------------------------
module roll_frame() rotate(ROLL) children();
module rd_frame()   roll_frame() translate([0, 0, -RD_DROP]) children();
module sm_frame()   roll_frame() translate([0, 0, SM_RISE]) children();
// The C-102's frames: the roll servo's case is fixed, its horn rolls; the span servo rides the Span Mount,
// its output along -X of it.
module roll_servo_frame() translate([0, 0, ROLL_SERVO]) children();
module span_servo_frame() sm_frame() translate(SPAN_SERVO) rotate([0, -90, 0]) children();

// The span servo's case front face in #912-001's frame, for a gripper's assembly.
function span_servo_face() = SPAN_SERVO.x;

// The grip frame (span_socket.scad's), in which every gripper base is drawn: #912-001's turned +90 deg
// about Z and 1.5 lower, so that the base's socket ceiling (z 24.2) is on the column's top (z 22.7).
module grip_frame() sm_frame() translate([0, 0, -1.5]) rotate(90) children();

// The Tool Interface Body's features, in its own frame (900-001_ToolInterfaceBody.scad).
TI_UNDER  = -11.500;                     // #900-001 H1's underside, the face it stands on
TI_LOBES  = [0, 120, 240];               // #900-001 L1, each lobe's axis
TI_S1     = [-38.040, -14.040];          // #900-001 S1's x span: the roll XL-320's case
TI_AXIS   = [0, 4.000];                  // #900-001 F1's axis (y, z): the roll axis
TI_BOLT   = [23.650, 0.171, -1.250];     // #900-001 B1: the lobe's end face, out; its line's offset and z
TI_NUT_U  = 18.300;                      // #900-001 N1's centre, out along B1
TI_M3     = 10;                          // the M3 x 10 socket head bolts (step 3)
assert(abs(TI_S1[1] - TI_S1[0] - c102_case_dims()[3]) < 1e-9, "#900-001's S1 is not the roll XL-320's depth");

// This frame in the body's: the case's front face on S1's -X end, its output along -X, its near end (+Y)
// on S1's floor (-Z) and its axis on F1's. ti_in_tool() is its inverse: the body in this frame, for this
// file's own clash check.
function ti_tool_m() = [[0, 0, -1, TI_S1[0] + ROLL_SERVO], [1, 0, 0, TI_AXIS[0]], [0, -1, 0, TI_AXIS[1]], [0, 0, 0, 1]];
function rigid_inverse(m) = let(r = [for (i = [0 : 2]) [for (j = [0 : 2]) m[j][i]]], t = -r * [m[0][3], m[1][3], m[2][3]])
  [[r[0][0], r[0][1], r[0][2], t[0]], [r[1][0], r[1][1], r[1][2], t[1]], [r[2][0], r[2][1], r[2][2], t[2]], [0, 0, 0, 1]];
module tool_in_ti() multmatrix(ti_tool_m()) children();
module ti_in_tool() multmatrix(rigid_inverse(ti_tool_m())) children();
function ti_under() = TI_UNDER;
function ti_lobes() = TI_LOBES;

// --- Parts ------------------------------------------------------------------
module printed(id) import(str("out/asm/", id, ".stl"), convexity = 10);

module roll_body()      color("#d4ad6b") printed("911-001");
module roll_driver()    color("#2f6db5") rd_frame() printed("911-002");
module span_mount()     color("#e0a458") sm_frame() printed("912-001");
module strake()         color("#303030") sm_frame()
    translate([-STRAKE[0] / 2, -STRAKE[1] / 2, STRAKE[2]]) cube([STRAKE[0], STRAKE[1], STRAKE[3] - STRAKE[2]]);
module strake_pinch_pad() color("#d99a45") sm_frame() printed("912-004");
module pinch_fasteners()  color("#8a8f94") sm_frame() pinch_hardware();

module roll_servo()  color("#3c4250") roll_servo_frame() c102_case();
module roll_horn()   color("#9aa3ad") roll_frame() roll_servo_frame() c102_horn(0);
module span_servo()  color("#3c4250") span_servo_frame() c102_case();
module span_spline(span = 0) color("#9aa3ad") span_servo_frame() c102_spline(SPAN_TURN + span);

module tube(od, id, h) difference() { cylinder(d = od, h = h); translate([0, 0, -1]) cylinder(d = id, h = h + 2); }

// Fasteners on the roll bolt circle (steps 7 and 17-18), each local +X radial, as the Span Mount's K1
// traps stand.
module at_pcd(start) for (a = [start : 90 : start + 270]) rotate(a) translate([PCD_R, 0, 0]) children();

// The four roll bolts with their nuts, one part: each head on C1's floor, its shank up; each nut on K1's
// floor, notched where the trap's crush ribs bed in.
module roll_fasteners() {
  color("#8a8f94") rd_frame() at_pcd(45) translate([0, 0, ROLL_BOLT[1]]) roll_bolt();
  color("#8a8f94") sm_frame() at_pcd(45) translate([0, 0, K1_FLOOR]) nut("M2", ribbed = true);
}

// The servo's tab, in its frame: the floor of the front plate's inner counterbore, which a nut or washer
// on a bolt through the tab bears on.
TAB_NUT_Z = c102_plate()[2] - c102_plate()[0];

// The Roll Body's two bolts (step 22), one part: each head on H1's counterbore floor, its nut under the
// roll servo's front plate.
module rb_fasteners() color("#8a8f94") for (h = RB_HOLES) translate(h) {
  translate([0, 0, RB_CBORE]) screw("M2", RB_BOLT);
  roll_servo_frame() translate([0, 0, TAB_NUT_Z]) mirror([0, 0, 1]) nut("M2");
}

// The span bolts (step 26), in the span servo's frame, its +Z out through V1: in the tab's two outer
// holes, each washer on the floor of the tab's back counterbore.
module at_span_holes() for (h = [c102_tab_holes()[1], c102_tab_holes()[2]]) translate(h) children();
module span_fasteners(seated) span_servo_frame() at_span_holes() {
  color("#8a8f94") translate([0, 0, span_head_z(seated)]) screw("M2", M2X12);
  color("#b0b4b8") translate([0, 0, TAB_NUT_Z]) mirror([0, 0, 1]) washer("M2");
  color("#8a8f94") translate([0, 0, TAB_NUT_Z - fastener_washer_h("M2")]) mirror([0, 0, 1]) nut("M2");
}

RACES = ["outer", "inner", "shield"];

// One race of a bearing b = [bore, OD, width, ...] whose races are [inner race OD, outer race ID], with
// its axis on +Z from z 0. A gripper's assembly draws its own bearings with this.
module race(b, races, race) {
  if (race == "outer")  tube(b[1], races[1], b[2]);
  if (race == "inner")  tube(races[0], b[0], b[2]);
  if (race == "shield") translate([0, 0, 0.5]) tube(races[1], races[0], b[2] - 1);
}

BEARINGS = ["roll_lower", "roll_upper"];
RACE_PARTS = [for (b = BEARINGS, r = RACES) str(b, "_", r)];   // `part` only, not in PARTS

module bearing_in(b, r, $fn = 360) {   // at 96 a race's chords stand inside its seat's circle
  if (b == "roll_lower") translate([0, 0, B6703[3][0]]) race(B6703, B6703_RACES, r);
  if (b == "roll_upper") translate([0, 0, B6703[3][1]]) race(B6703, B6703_RACES, r);
}
module bearing(b) color("#dcdcdc") for (r = RACES) bearing_in(b, r);

PARTS = ["roll_body", "roll_driver", "span_mount", "strake", "strake_pad", "pinch_fasteners", "roll_bearings",
         "roll_fasteners", "rb_fasteners", "roll_servo", "roll_horn", "span_servo", "span_spline",
         "span_fasteners"];

// For a gripper's assembly, which sees this file's modules and functions but not its variables.
function tool_parts() = PARTS;
function tool_race_parts() = RACE_PARTS;

// The Tool Interface Body and its bolts, in its own frame, for ../robot_assembly.scad: each M3 x 10 in
// along B1 through its nut, the nut on N1's outer face, where the bolt's thrust on the strake pulls it
// (N1 is centred on TI_NUT_U and nut_trap_depth() long). On the arm its point bears on the Split Gear Top's strake in
// P1, whose outer face stands `strake` from the hub's axis (the differential's diff_strake_face_r()), so
// its head stands ti_head_proud(strake) off the lobe's end face. Without a strake, as this file's own
// check draws it, the bolt is home, its head on the end face: the furthest along B1 it can go.
function ti_head_u(strake) = is_undef(strake) ? TI_BOLT[0] : strake + TI_M3;   // the head's underside, out along B1
function ti_head_proud(strake) = ti_head_u(strake) - TI_BOLT[0];
module ti_body()  color("#7d8794") printed("900-001");
module ti_bolts(strake) {
  assert(ti_head_proud(strake) >= 0, "an M3 x 10 home on its lobe's end face reaches past the strake's face");
  for (a = TI_LOBES) rotate(a) translate([0, TI_BOLT[1], TI_BOLT[2]]) rotate([0, 90, 0]) {
    color("#8a8f94") translate([0, 0, ti_head_u(strake)]) screw("M3", TI_M3);
    color("#b0b4b8") translate([0, 0, TI_NUT_U + nut_trap_depth("M3") / 2 - fastener_nut_h("M3")]) nut("M3");
  }
}
// The Roll Body's M1 bolts (step 23), in the body's frame with their nuts: each head on the ring's top,
// each nut on its trap's floor in F1. The ring's seats bear on F1's -X face.
M1_BOLT = 16;                            // M2 x 16 socket head (ISO 4762), no washer (specs/004.1 row 32b)
function ti_x(z) = TI_S1[0] + ROLL_SERVO - z;   // this frame's z on the roll axis, as the body's x
assert(abs(ti_x(m1_ring_z()[0] - m1_seat()[1]) - f1_x()[0]) < 1e-6, "the Roll Body's M1 seats are not on F1's -X face");
function m1_past_nut() = ti_x(m1_ring_z()[1] - M1_BOLT) - (m2_trap_floor("revised") + fastener_nut_h("M2"));
assert(m1_past_nut() >= 0, "an M1 bolt ends inside its nut");
module m1_fasteners() color("#8a8f94") {
  tool_in_ti() for (h = m1_holes()) translate([h.x, h.y, m1_ring_z()[1]]) screw("M2", M1_BOLT);
  m2_nuts();
}
TOOL_BODY_PARTS = ["ti_body", "ti_bolts", "m1_fasteners"];
function tool_body_parts() = TOOL_BODY_PARTS;
module tool_body_draw(p, strake) {
  if (p == "ti_body")  ti_body();
  if (p == "ti_bolts") ti_bolts(strake);
  if (p == "m1_fasteners") m1_fasteners();
}

// One part; `span` turns the span servo's output on from SPAN_TURN, deg, as a gripper turns its driver, and
// `seated` stands the span bolts' heads on a gripper's base's seat.
module tool_draw(p, span = 0, seated = false) {
  if (p == "roll_fasteners") roll_fasteners();
  if (p == "rb_fasteners")   rb_fasteners();
  if (p == "roll_body")      roll_body();
  if (p == "roll_driver")    roll_driver();
  if (p == "span_mount")     span_mount();
  if (p == "strake")         strake();
  if (p == "strake_pad")     strake_pinch_pad();
  if (p == "pinch_fasteners") pinch_fasteners();
  if (p == "roll_servo")     roll_servo();
  if (p == "roll_horn")      roll_horn();
  if (p == "span_servo")     span_servo();
  if (p == "span_spline")    span_spline(span);
  if (p == "span_fasteners") span_fasteners(seated);
  if (p == "roll_bearings")  for (b = BEARINGS) bearing(b);
  for (b = BEARINGS, r = RACES) if (p == str(b, "_", r)) color("#dcdcdc") bearing_in(b, r);
}

HORN_TOP = ROLL_SERVO + c102_horn()[1];    // the roll servo's horn face, in this frame

echo(roll_bolt_past_nut = (ROLL_BOLT[1] + ROLL_BOLT[0] - RD_DROP) - (SM_RISE + K1_FLOOR + fastener_nut_h("M2")));
echo(horn_under_flange = RD_FLANGE - RD_DROP - HORN_TOP);                // the horn's face, under F1's underside
echo(horn_under_roll_heads = (ROLL_BOLT[1] - RD_DROP) - HORN_TOP);
echo(rb_bolt_past_nut = (ROLL_SERVO + TAB_NUT_Z - fastener_nut_h("M2")) - (RB_CBORE - RB_BOLT));   // an M2 x 20 in H1
echo(m1_bolt_past_nut = m1_past_nut());
echo(m1_head_under_span_mount = SM_RISE - (m1_ring_z()[1] + fastener_head_h("M2")));   // #912-001's body from its z 0
echo(span_bolt_past_nut =(TAB_NUT_Z - fastener_washer_h("M2") - fastener_nut_h("M2")) - (span_head_z(true) - M2X12));   // through a base

for (p = PARTS) if (part == "all" || part == p) tool_draw(p);
for (p = RACE_PARTS) if (part == p) tool_draw(p);
// The Tool Interface Body and its bolts, drawn here only, in this frame, so that this file's clash check
// holds them; a gripper's assembly does not draw them (tool_parts() leaves them out).
for (p = TOOL_BODY_PARTS) if (part == "all" || part == p) ti_in_tool() tool_body_draw(p);
