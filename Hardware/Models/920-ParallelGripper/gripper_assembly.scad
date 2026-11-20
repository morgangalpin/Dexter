// 920-ParallelGripper assembly — placement model.
// Places the parallel gripper on the tool interface: the Static Finger on the Span Mount, the Pinion Gear
// and the Pinion Bearing EXT on their two MR128s in the Static Finger's hub, the Span Driver in the
// Pinion Gear's drive slot, the M3 bolt and nut that join the pinion and the EXT, and the Dynamic Finger
// in the Static Finger's T-slot, meshed with the pinion. The tool interface itself, with the span
// XL-320 the Span Driver stands on, is ../900-ToolInterface/tool_assembly.scad's, drawn through its
// modules.
//
// FRAME. The tool interface's: the Roll Body's, the roll axis on +Z. Every part of this group stands in
// the Static Finger's frame, which is the grip frame (tool_assembly.scad's grip_frame()); the hub's axis
// runs along its +Y through HUB, the span axis.
//
// PLACEMENT, each part by a feature it carries (specs/008.11 steps 36-47):
//
//   - The Static Finger's socket over the Span Mount's column, its ceiling on the column's top and its
//     slot on the upright plate (step 46): the socket is the column's section turned -90 deg about Z,
//     so its frame is the Span Mount's turned +90 deg and 1.5 lower. Its hub then stands on the Span
//     Mount's eye axis, and its plate slot stands over the span XL-320's case and pads. The two M2 x 12
//     span bolts come in from the Static Finger's front, each head on the seat at the end of its bore,
//     through the finger's plate, the Span Mount's H2 and the servo's tab, into their nuts.
//   - The MR128s on the EXT's journal and in the Static Finger's seats (step 41): the journal (#920-006
//     J1) is 7.5 long, the two bearings' widths and the 0.5 shoulder between the seats, so each bearing
//     stands against the shoulder.
//   - The Pinion Gear on the hub's axis, its collar's top (z 6.5) on the inner MR128's inner race: the
//     pinion's z runs along +Y, 3.507 on, and its drive slot opens toward -Z
//     of this frame, the side the Span Driver's head is flat on (steps 42 and 44).
//   - The EXT's keyed nose in the pinion's key recess, point to point (step 43): its y runs along +Y,
//     10.007 on, its hash mark on +Z.
//   - The Span Driver's head in the pinion's drive slot, its end on the slot's ceiling (z -2 of the
//     pinion): its y runs along +Y, 11.493 back (step 36-37 set it on the servo's spline). The span
//     XL-320, which tool_assembly.scad draws, does not agree. Its spline's axis is the driver's, and
//     its teeth and key stand in B1's and K2's, but B1's mouth stands inside the servo's case, so only
//     the spline's root is in B1 and the rest of it stands in the driver's collar beyond B1, as the
//     file echoes. Seated with B1's mouth on the case's face, the driver would stand that depth further
//     along +Y and its head would end as far past the slot's ceiling, so the driver, the pinion's slot
//     and the servo cannot all stand as drawn. The servo's output turns with the driver (OPEN).
//   - The M3 thin nut against its trap's ceiling, held by N1's crush ribs (step 40), and the M3 x 16 bolt's
//     head on the EXT's end face, its shank through the EXT and the pinion into the nut (step 43).
//   - The Dynamic Finger in the T-slot, its rack's pitch line on the pinion's pitch circle: its own frame
//     is not this one, and the move between them with the two gripping faces meeting is its header's
//     FRAME paragraph's. OPEN moves it along +X from there; at OPEN 0 one of the pinion's teeth points
//     along +Z into a gap of the rack, 0.010 off the gap's centre. Drawn closed on the grip tubes, which
//     meet at twice a tube's wall (OPEN 2.5).
//   - A grip tube on each finger's F1, from 30 under its tip to the tip, over its two grooves (step 48,
//     grip_tube.scad): each finger's file draws its own.
//
// NOT DRAWN. The M2.6 x 10 bolt that holds the Span Driver on the servo's spline (step 37). The Pinion
// Gear's satin pins of steps 38-39 are dropped (CR-3A21): the EXT's key carries the torque.
//
// GEOMETRY. The printed parts are the binary mesh caches `render.rs 900-ToolInterface --meshes` and
// `render.rs 920-ParallelGripper --meshes` build in each group's out/asm/ (revised), so run both first.
// Bearings are drawn at catalogue size as three parts each (outer and inner race, shield): `part` draws
// one race alone, and PARTS lists the bearings as one part.

use <../900-ToolInterface/tool_assembly.scad>
use <../900-ToolInterface/span_socket.scad>
use <../c102_servo.scad>
use <920-001_StaticFinger.scad>
use <920-002_DynamicFinger.scad>
use <grip_tube.scad>

part = "all";   // "all", or one name from PARTS or RACE_PARTS for per-part export
OPEN = 2.5;     // the Dynamic Finger's travel from the faces meeting, mm along the T-slot: 2.5, closed on the
                // grip tubes, which meet there (echo closed_on_tubes)

$fn = 96;

// --- Features, each in its own part's frame ---------------------------------
HUB         = span_axis();               // #920-001 hub axis (x, z), along +Y
MR128       = [8, 12, 3.5, [10.007, 14.007]];  // bore, OD, width, y of each in #920-001
MR128_RACES = [9.2, 10.8];
PINION_Y    = 3.507;                     // #920-005 z 0 along +Y: its collar's top (z 6.5) at y 10.007
EXT_Y       = 10.007;                    // #920-006 y 0 (its shoulder, the inner MR128's face)
DRIVER_Y    = span_driver_y();           // #912-002 y 0: its head's end (y 13) on #920-005 D1's ceiling (z -2)
DRIVER_B1   = [2.175, 5.325];            // #912-002 B1's y span, its mouth first
M3_BOLT     = [16, 8.5];                 // M3 x 16 socket head: length; under its head y in #920-006
M3_NUT_TOP  = 1.3;                       // the M3 nut's top z in #920-005 (N1's ceiling)
M3_NUT_H    = 1.8;                       // the M3 thin nut (DIN 439, 5.5 AF x 1.8), so the M3 x 16 ends past it: an
                                         // M3 x 18 would end 1.0 into the Span Driver's C1, where the M2.6 bolt's
                                         // head (2.6 high, ../joints.scad's M2.6 row) stands 0.4 under its mouth
RACK        = [18.272, 3.257, 28];       // #920-002's frame in #920-001's, closed: its pitch line z 0 on z 28
PITCH_R     = 10.500;                    // #920-005's pitch circle, the rack's pitch line above HUB

// --- Frames -----------------------------------------------------------------
module sf_frame()     grip_frame() children();
module hub_frame(y)   sf_frame() translate([HUB.x, y, HUB.y]) children();   // a part's axis on the hub's, +Y
// A turning part on the hub's axis: turned with OPEN, so that its pitch circle rolls along the rack's
// pitch line (+X at the top for +OPEN). The MR128s, which are round, are drawn unturned.
module span_frame(y)  hub_frame(y) rotate([0, OPEN / PITCH_R * 180 / PI, 0]) children();
// The pinion's z along +Y, its +Y (the drive slot's mouth) toward +Z of the hub.
module pinion_frame() span_frame(PINION_Y) rotate([0, 180, 0]) rotate([-90, 0, 0]) children();

// --- Parts ------------------------------------------------------------------
module gripper_printed(id) import(str("out/asm/", id, ".stl"), convexity = 10);
module driver_printed()    import("../900-ToolInterface/out/asm/912-002.stl", convexity = 10);

module static_finger()  color("#c98a3a") sf_frame() gripper_printed("920-001");
module dynamic_finger() color("#6b8f3a") sf_frame() translate(RACK + [OPEN, 0, 0]) gripper_printed("920-002");
module pinion_gear()    color("#3a6b8f") pinion_frame() gripper_printed("920-005");
module pinion_ext()     color("#8f3a6b") span_frame(EXT_Y) gripper_printed("920-006");
module span_driver()    color("#7a7a3a") span_frame(DRIVER_Y) driver_printed();
// The grip tubes, each as its finger's file draws it on F1 (grip_tube.scad).
module static_tube()    color("#e4e4dc") sf_frame() static_grip_tube();
module dynamic_tube()   color("#e4e4dc") sf_frame() translate(RACK + [OPEN, 0, 0]) dynamic_grip_tube();

// The M3 bolt and its thin nut, one part, ../joints.scad's, the nut scaled to DIN 439's height (joints.scad has no
// thin nut yet): the nut's corners on ±Y and its notches on N1's ribs.
module m3_fasteners() color("#8a8f94") {
  hub_frame(EXT_Y + M3_BOLT[1]) rotate([-90, 0, 0]) screw("M3", M3_BOLT[0], $fn = 72);
  pinion_frame() translate([0, 0, M3_NUT_TOP - M3_NUT_H]) rotate(90) scale([1, 1, M3_NUT_H / fastener_nut_h("M3")])
    nut("M3", ribbed = true, $fn = 72);
}

GRIP_BEARINGS = ["span_inner", "span_outer"];
GRIP_RACES = ["outer", "inner", "shield"];
GRIP_RACE_PARTS = [for (b = GRIP_BEARINGS, r = GRIP_RACES) str(b, "_", r)];   // `part` only, not in PARTS

module grip_bearing_in(b, r, $fn = 360) {   // at 96 a race's chords stand inside its seat's circle
  if (b == "span_inner") hub_frame(MR128[3][0]) rotate([-90, 0, 0]) race(MR128, MR128_RACES, r);
  if (b == "span_outer") hub_frame(MR128[3][1]) rotate([-90, 0, 0]) race(MR128, MR128_RACES, r);
}

OWN_PARTS = ["static_finger", "dynamic_finger", "pinion_gear", "pinion_ext", "span_driver",
             "span_bearings", "m3_fasteners", "static_tube", "dynamic_tube"];
PARTS = concat(tool_parts(), OWN_PARTS);
RACE_PARTS = concat(tool_race_parts(), GRIP_RACE_PARTS);

module draw(p) {
  tool_draw(p, OPEN / PITCH_R * 180 / PI, true);   // the span servo's output turns with the Span Driver
  if (p == "static_finger")  static_finger();
  if (p == "dynamic_finger") dynamic_finger();
  if (p == "pinion_gear")    pinion_gear();
  if (p == "pinion_ext")     pinion_ext();
  if (p == "span_driver")    span_driver();
  if (p == "m3_fasteners")   m3_fasteners();
  if (p == "static_tube")    static_tube();
  if (p == "dynamic_tube")   dynamic_tube();
  if (p == "span_bearings")  color("#dcdcdc") for (b = GRIP_BEARINGS, r = GRIP_RACES) grip_bearing_in(b, r);
  for (b = GRIP_BEARINGS, r = GRIP_RACES) if (p == str(b, "_", r)) color("#dcdcdc") grip_bearing_in(b, r);
}

// The Span Driver against the span XL-320, along the Span Mount's X: the hub's +Y is its -X (SF_TURN).
B1_X = [-(DRIVER_Y + DRIVER_B1[0]), -(DRIVER_Y + DRIVER_B1[1])];   // B1's mouth and end, x in #912-001
SPLINE_IN_B1 = span_servo_face() - max(span_servo_face() - c102_spline()[3], B1_X[1]);
echo(b1_mouth_in_servo = B1_X[0] - span_servo_face());   // past the case's front face, into the case
echo(spline_in_b1 = SPLINE_IN_B1);
echo(spline_past_b1 = c102_spline()[3] - SPLINE_IN_B1);    // beyond B1's end, in the driver's collar

echo(m3_end_past_nut = (PINION_Y + M3_NUT_TOP - M3_NUT_H) - (EXT_Y + M3_BOLT[1] - M3_BOLT[0]));   // its far face
echo(closed_on_tubes = 2 * grip_tube_wall(grip_tube_parallel()));

// For ../robot_assembly.scad, which sees this file's modules and functions but not its variables.
function gripper_parts() = PARTS;
module gripper_draw(p) draw(p);

for (p = PARTS) if (part == "all" || part == p) draw(p);
for (p = RACE_PARTS) if (part == p) draw(p);
