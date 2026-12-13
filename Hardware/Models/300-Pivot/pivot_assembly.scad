// 300-Pivot assembly — placement model.
// Places the Main Pivot, the Pivot Code Disk on its J2 drum, the Base Motor End Cap on its J1 end
// and the Pivot Motor End Cap on its J2 end, each cap with the 6810 on its land and the C-101 on
// its seat, so the pivot can be reviewed for fit by looking at it; and the joints that hold them
// (300-001_MainPivot.scad, FASTENING): each end's strakes, the cap screws and their nuts, J1's
// strake pinches, and the Motor Band (#300-005) round each motor with its set screws and nuts.
//
// FRAME. The Main Pivot's own (300-001_MainPivot.scad): J1 on +Z through the origin, its base face
// at z = 0, J2 parallel to +X at z J2_Z, the J2 end face at x J2_END_X.
//
// PLACEMENT, each part by a feature it carries:
//
//   - The Base Motor End Cap's top face on the Main Pivot's base face, z 0, its body below: its
//     land, z 3.5 .. 10.5 in its own frame, is the 6810's width, so the bearing stands on the
//     pivot's land, as base_assembly.scad has it. The cap is turned 180° about J1 from that
//     file's frame, which turns the pivot 180° to put it in the Pivot Skirt. 008.4 step 6 leaves
//     this cap's turn free, since its wire hole is centred.
//   - The Pivot Motor End Cap's top face on the J2 end face, its body beyond it along +X. Its
//     wire channel, on +X in its own frame, is turned about J2 toward the cable hole (H2) that
//     opens in the end face (008.4 step 6), as near as its motor holes allow: their M3 screws
//     run on into the pivot's H5, so the turn is 45° + k·90°, 6.2° short of H2's direction.
//     The channel still opens into the Ø12 hole.
//   - The Pivot Code Disk on the J2 drum, its hub's top on the pivot's X_FACE and its flat face
//     away from the body (008.4 step 5), turned ph_disk()[0] about J2 from its own frame, so that
//     its pegs stand on the +X face over the T3 nuts (#300-002 FASTENING), its M2 screws in them.
//   - Each 6810 on its cap's land, flush with the cap's top face; each C-101's rear on its cap's
//     seat, its body beyond it.
//   - Each end's strakes, cap nuts and J1's pinches where pivot_hardware.scad puts them in the
//     pivot's frame; the cap screws in their caps' counterbores (#311-001 cap_screws()); each
//     Motor Band on its motor, its mid-plane motor_band_station() from the motor's rear, its set
//     screws on the strakes.
//
// GEOMETRY. The printed parts are the binary mesh cache `render.rs 300-Pivot --meshes` builds in
// out/asm/, so run it first. A `use`d file keeps its own `config`. Vendor parts are envelopes at
// catalogue size.
//
// CLASH. The whole assembly is checked by assembly-clash.rs against pivot_assembly.clash.json. A
// bearing there is three parts, <bearing>_inner, _outer and _shield, which `part` draws one at a
// time and PARTS does not list. The outer races stand in the housings that hold them: J1's in the
// Base Long, which does not turn with the pivot, and J2's in the Arm Body, which does turn about
// J2.

use <../c101_motor.scad>
use <311-001_MotorEndCapBase.scad>
use <300-005_MotorBand.scad>
use <pivot_hardware.scad>
use <../joints.scad>

part = "all";   // "all", or one name from PARTS for per-part export

$fn = 96;

// --- Features, each in its own part's frame ---------------------------------
J2_Z         = 37.500;                   // #300-001 J2 axis above the base face
X_FACE       = 35.500;                   // #300-001 the J2 end's +X body face, which the disk's hub meets
J2_END_X     = 55.000;                   // #300-001 the J2 drum's end face
CABLE_YZ     = [-9.350, 45.016];         // #300-001 H2, where it opens in the end face
CAP_LAND     = cap_land();               // #311-001 and #312-001: the 6810's journal, up to the top face
CAP_TOP      = CAP_LAND[1];
CAP_SEAT     = cap_seat("revised");      // the motor's rear; the revised seat stands the press clearance above it
HUB_HEIGHT   = ph_disk()[2];             // #300-002 H1: the hub's top above the flat face
B6810        = [50, 65, 7];
B6810_FN     = 360;                      // facets: at 96 the Ø50 bore's chords stand inside the circle,
                                         // more than the clash check's facet slack
BASE_TURN    = 180;                      // #311-001 about J1, as base_assembly.scad turns the pivot
H2_TURN      = atan2(-CABLE_YZ[0], CABLE_YZ[1] - J2_Z);   // about J2, up at 0: H2's direction
CABLE_TURN   = 45 + 90 * round((H2_TURN - 45) / 90);      // the channel nearest H2 with the motor holes on H5

// --- Frames -----------------------------------------------------------------
// Each cap's own frame carried onto the pivot: the top face on the pivot's face, the cap beyond it.
module j1_cap_frame() translate([0, 0, -CAP_TOP]) rotate(BASE_TURN) children();
module j2_cap_frame() multmatrix(pivot_j2_cap_m()) children();
module disk_frame()   translate([X_FACE + HUB_HEIGHT, 0, J2_Z]) rotate([0, -90, 0]) rotate(ph_disk()[0]) children();

echo(cable_turn = CABLE_TURN, h2_turn = round(H2_TURN * 10) / 10);
echo(disk_turn = ph_disk()[0]);
echo(j2_motor_rear_x = J2_END_X + CAP_TOP - CAP_SEAT);

// Each cap screw reaches through its nut: from its head's seat through the cap, then the nut's seat
// in the pivot and the nut. Echoed is how far its end stands past the nut.
function cap_screw_past_nut(end) = cap_screw_l() - (CAP_TOP - cap_screw_seat("revised")) - cap_nut_seat(end) - fastener_nut_h("M3");
for (e = ["j1", "j2"]) assert(cap_screw_past_nut(e) >= 0, str("the ", e, " cap screw stops inside its nut"));
echo(cap_screw_past_nut = [cap_screw_past_nut("j1"), cap_screw_past_nut("j2")]);

// Each code disk screw reaches through its nut: from its head on the disk's flat face through the disk
// and its peg, then the nut's seat in the pivot and the nut.
function disk_screw_past_nut() = ph_disk()[4] - ph_disk()[2] - ph_disk()[3] - fastener_nut_h("M2");
assert(disk_screw_past_nut() >= 0, "the code disk screw stops inside its nut");
echo(disk_screw_past_nut = disk_screw_past_nut());

// --- Parts ------------------------------------------------------------------
module printed(id) import(str("out/asm/", id, ".stl"), convexity = 10);

module pivot()      color("#d4ad6b") printed("300-001");
module code_disk()  color("#2f6db5") disk_frame() printed("300-002");
module j1_cap()     color("#e0a458") j1_cap_frame() printed("311-001");
module j2_cap()     color("#c98a3a") j2_cap_frame() printed("312-001");

module motor() translate([0, 0, CAP_SEAT]) rotate([180, 0, 0]) c101_motor_envelope(c101_len());
module j1_motor() color("#50565c") j1_cap_frame() motor();
module j2_motor() color("#50565c") j2_cap_frame() motor();

// The joints' hardware. A band's frame in its cap's: its mid-plane motor_band_station() from the
// motor's rear, toward the motor's face.
module band_frame() translate([0, 0, CAP_SEAT - motor_band_station()]) children();
module cap_frame(end) if (end == "j1") j1_cap_frame() children(); else j2_cap_frame() children();
module strakes(end)     color("#29292e") pivot_strakes(end);
module cap_screw_set(end) color("#6f7782") cap_frame(end) cap_screws();
module cap_nut_set(end) color("#8a929b") cap_nuts(end);
module band(end)        color("#7fb069") cap_frame(end) band_frame() printed("300-005");
module band_screws(end) color("#6f7782") cap_frame(end) band_frame() motor_band_screws();
module band_nuts(end)   color("#8a929b") cap_frame(end) band_frame() motor_band_nuts();

module tube(od, id, h) difference() { cylinder(d = od, h = h); translate([0, 0, -1]) cylinder(d = id, h = h + 2); }

RACES = ["outer", "inner", "shield"];

// One 6810's race, in its cap's frame, on the cap's land.
module bearing_race(race, $fn = B6810_FN) translate([0, 0, CAP_LAND[0]]) {
  if (race == "outer")  tube(B6810[1], 60.5, B6810[2]);
  if (race == "inner")  tube(54.5, B6810[0], B6810[2]);
  if (race == "shield") translate([0, 0, 0.6]) tube(60.5, 54.5, B6810[2] - 1.2);
}

BEARINGS = ["bearing_j1", "bearing_j2"];
RACE_PARTS = [for (b = BEARINGS, r = RACES) str(b, "_", r)];   // `part` only, not in PARTS

module bearing_in(b, race) {
  if (b == "bearing_j1") j1_cap_frame() bearing_race(race);
  if (b == "bearing_j2") j2_cap_frame() bearing_race(race);
}
module bearing(b) color("#dcdcdc") for (r = RACES) bearing_in(b, r);

// The joints' hardware, one part per end and kind; J1 alone has pinches.
HARDWARE = ["strakes", "cap_screws", "cap_nuts", "band", "band_screws", "band_nuts"];
HARDWARE_PARTS = concat([for (e = ["j1", "j2"], k = HARDWARE) str(e, "_", k)], ["j1_pinch_screws", "j1_pinch_nuts"]);

PARTS = concat(["pivot", "code_disk", "disk_screws", "disk_nuts", "j1_cap", "j2_cap", "j1_motor", "j2_motor", "bearing_j1", "bearing_j2"], HARDWARE_PARTS);

module draw_hardware(end, k) {
  if (k == "strakes")     strakes(end);
  if (k == "cap_screws")  cap_screw_set(end);
  if (k == "cap_nuts")    cap_nut_set(end);
  if (k == "band")        band(end);
  if (k == "band_screws") band_screws(end);
  if (k == "band_nuts")   band_nuts(end);
}

module draw(p) {
  if (p == "pivot")      pivot();
  if (p == "code_disk")  code_disk();
  if (p == "disk_screws") color("#6f7782") disk_screws();
  if (p == "disk_nuts")   color("#8a929b") disk_nuts();
  if (p == "j1_cap")     j1_cap();
  if (p == "j2_cap")     j2_cap();
  if (p == "j1_motor")   j1_motor();
  if (p == "j2_motor")   j2_motor();
  if (p == "bearing_j1") bearing("bearing_j1");
  if (p == "bearing_j2") bearing("bearing_j2");
  for (e = ["j1", "j2"], k = HARDWARE) if (p == str(e, "_", k)) draw_hardware(e, k);
  if (p == "j1_pinch_screws") color("#6f7782") pinch_screws();
  if (p == "j1_pinch_nuts")   color("#8a929b") pinch_nuts();
  for (b = BEARINGS, r = RACES) if (p == str(b, "_", r)) color("#dcdcdc") bearing_in(b, r);
}

// For ../robot_assembly.scad, which sees this file's modules and functions but not its variables.
function pivot_parts() = PARTS;
function pivot_j2_z() = J2_Z;   // the J2 axis above the pivot's base face
function pivot_j2_end_x() = J2_END_X;   // the J2 drum's end face, which the J2 cap's top face meets
// The J2 cap's own frame in this one (j2_cap_frame()): its top face on the J2 end face, turned CABLE_TURN about
// J2, its own z out along -x. The parts that bolt to the cap are carried by it.
function pivot_j2_cap_m() = let(c = cos(CABLE_TURN), s = sin(CABLE_TURN))
  [[1, 0, 0, J2_END_X + CAP_TOP], [0, c, -s, 0], [0, s, c, J2_Z], [0, 0, 0, 1]] *
  [[0, 0, -1, 0], [0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1]];
module pivot_draw(p) draw(p);

for (p = PARTS) if (part == "all" || part == p) draw(p);
for (p = RACE_PARTS) if (part == p) draw(p);
