// #210-006 Idler Spacer — parametric source.
// The ring between each of the Belt Director Pulley's MR85s and the D column's plate beside it, on the Idler
// Plug (#210-003). Two of them locate the bearings' inner races between the plates, so the pulley and its
// bearings cannot drift along the plug (specs/008.5 steps 8-10).
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part (PART-INDEX).
//
// FRAME. The axis on +Z through the origin, the face on the plate at z = 0, the face on the inner race at
// z = T.
//
//     ID  feature   value                                                  z span
//     B1  bore      Ø5.200, the plug's Ø4.9 tube at the slip clearance      through
//     R1  ring      Ø6.100: the MR85's outer ring (Ø7.1) less the running   0 .. T
//                   clearance each side, so it touches the inner race alone
//
// T fills the room between the plate and the bearing's inner race, less half the idler's end play: D's
// revised gap is 8.6 (200-001_ArmBody.scad, D_REVISED), and the two bearings (2.5 each) and the pulley's
// rib (1.392, 210-002_BeltDirectorPulley.scad) between them leave 1.104 a side; END_PLAY, 0.1 in all,
// lets the stack turn freely whatever the print's tolerance. armbody_assembly.scad asserts that the stack
// closes. The ring model is 700-Differential/diff_params.scad's (BRG_RING).
//
// WALL: AN APPROVED EXCEPTION to the 1 mm minimum (JOINT_MIN_WALL), approved by the user on 2026-11-05
// (specs/004.1 row 13a). The MR85's inner ring is 0.45 wide, and a ring on the plug that touches it alone,
// standing the running clearance off the turning outer ring, can be no wider: 0.45. The ring carries
// only the bearings' axial load, in compression between the plate and the inner race, and nothing in
// bending or torque. SPACER_WALL is asserted in place of JOINT_MIN_WALL.

include <../joints.scad>

/* [Configuration] */
// Parameter set: revised only (no reference mesh)
config = "revised"; // [revised]

/* [Hidden] */
$fn = 144;

MR85        = [5.000, 8.000, 2.500];   // bore, OD, width
BRG_RING    = 0.3;                     // diff_params.scad's ring model
END_PLAY    = 0.100;                   // the idler stack's axial play, shared by its two spacers
T           = 1.104 - END_PLAY / 2;    // the ring's length
SPACER_WALL = 0.450;                   // the approved exception to JOINT_MIN_WALL

function plug_d()        = fit_pin(MR85[0], FIT_PRESS);   // the Idler Plug's tube
function outer_ring_id() = MR85[1] - BRG_RING * (MR85[1] - MR85[0]);
function spacer_bore()   = fit_bore(plug_d(), FIT_SLIP);
function spacer_od()     = outer_ring_id() - 2 * FIT_RUN;
function spacer_wall()   = (spacer_od() - spacer_bore()) / 2;

assert(spacer_wall() >= SPACER_WALL - 1e-9, str("the Idler Spacer's wall is ", spacer_wall(), ", under its approved ", SPACER_WALL));

echo(idler_spacer_t = T);
echo(idler_spacer_wall = spacer_wall());

module idler_spacer(cfg = config)
    difference() {
        cylinder(d = spacer_od(), h = T);
        translate([0, 0, -JOINT_EPS]) cylinder(d = spacer_bore(), h = T + 2 * JOINT_EPS);
    }

idler_spacer();
