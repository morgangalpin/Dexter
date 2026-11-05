// #720-007 Diff Rod Collar — parametric source. Two per wrist.
// A slit clamp collar on the CF rod (#720-006, C-506). One bears on the Diff
// Gear Axle's flat back, the other on the Diff End Pulley's bottom face; the
// axle's boss and the pulley's hub bear on the inner rings of the Diff Gear
// Shaft's two MR128s, so the two collars hold the rod between those rings and
// take the axle's bevel thrust (004.1 rows 26, 27). The rod's torque is not
// theirs: the sawn slots and the parts' lugs carry it.
//
//   config = "revised"  — the only configuration: no reference mesh exists for
//                         this part, and in "previous" the rod is epoxied.
//
// FRAME: the rod on +Z, z = 0 the face that bears on the gear or the pulley,
// z = COLLAR_L outward; the slit on the +Y side of x = 0, and one M2 screw
// across it along -X, its socket head on the +X ear's face and its thread in
// a heat-set insert in the -X ear.
//
// SIZE. Behind the axle the collar has 6.37 to the cover's envelope
// (diff_assembly.scad, ENV_DIFF_COVER in ../robot_assembly.scad), and it must
// stand the running clearance off it, so it is at most 5.87 long. An M2 nut's
// trap needs 6.97 of length for its walls; the M2 insert's pilot needs 5.2, so
// the -X ear takes an insert. ROD_COLLAR_L (diff_params.scad) is this length:
// the rod runs that far past the axle's back, through the collar, to its own
// end flush with the collar's outer face.
//
// PRINT. On its z = 0 face; the screw's hole and the insert's pilot print as
// short horizontal bridges.

include <diff_params.scad>

assert(config == "revised", "#720-007 exists only in the revised configuration");

/* [Hidden] */
COLLAR_L     = ROD_COLLAR_L;
COLLAR_BORE  = fit_bore(CF_ROD_D, PRESS);   // slides on by hand; the screw closes the slit
COLLAR_WALL  = 2.0;
COLLAR_GAP   = 1.0;
COLLAR_SIZE  = "M2";
COLLAR_SCREW_L = 8;          // M2 x 8 socket head, through the +X ear and the slit into the insert
EAR_HEAD     = 3.0;          // the +X ear, slit to the head's face: the head clears the round
EAR_INSERT   = insert_hole_depth(COLLAR_SIZE);   // the -X ear holds the insert's whole pilot
SCREW_Y      = 7.0;          // the screw's line, from the rod's axis

function rod_collar_l() = COLLAR_L;
function collar_r() = COLLAR_BORE / 2 + COLLAR_WALL;
function collar_ear_top() = SCREW_Y + fastener_insert_pilot(COLLAR_SIZE) / 2 + JOINT_MIN_WALL;

// The walls the screw and the insert leave.
function collar_pilot_bore_wall() = SCREW_Y - fastener_insert_pilot(COLLAR_SIZE) / 2 - COLLAR_BORE / 2;
function collar_pilot_face_wall() = (COLLAR_L - fastener_insert_pilot(COLLAR_SIZE)) / 2;
function collar_head_clear() =      // the head's lowest edge over the round, at the ear's face
    SCREW_Y - fastener_head_d(COLLAR_SIZE) / 2
    - sqrt(max(0, pow(collar_r(), 2) - pow(COLLAR_GAP / 2 + EAR_HEAD, 2)));
assert(min(collar_pilot_bore_wall(), collar_pilot_face_wall()) >= JOINT_MIN_WALL,
       str("the rod collar's insert leaves ", collar_pilot_bore_wall(), " to the bore and ",
           collar_pilot_face_wall(), " to the end faces"));
assert(collar_head_clear() >= 0, str("the rod collar's screw head sits ", -collar_head_clear(), " into its round"));
// The screw crosses the slit and ends inside the insert's pilot.
assert(COLLAR_SCREW_L > EAR_HEAD + COLLAR_GAP + 1
       && COLLAR_SCREW_L <= EAR_HEAD + COLLAR_GAP + EAR_INSERT,
       "the rod collar's screw does not end in its insert");

module diff_rod_collar() let(xe = COLLAR_GAP / 2) difference() {
    union() {
        cyl(r = collar_r(), h = COLLAR_L, anchor = BOTTOM);
        translate([-xe - EAR_INSERT, 0, 0]) cube([2 * xe + EAR_INSERT + EAR_HEAD, collar_ear_top(), COLLAR_L]);
    }
    down(epsilon) cyl(d = COLLAR_BORE, h = COLLAR_L + 2 * epsilon, anchor = BOTTOM);
    translate([-xe, 0, -epsilon]) cube([COLLAR_GAP, collar_ear_top() + 1, COLLAR_L + 2 * epsilon]);
    // the screw's clearance through the +X ear, and the insert's pilot from the -X ear's face
    translate([xe + EAR_HEAD, SCREW_Y, COLLAR_L / 2]) rotate([0, 90, 0]) bolt_hole(COLLAR_SIZE, EAR_HEAD + epsilon, head = "none");
    translate([-xe - EAR_INSERT, SCREW_Y, COLLAR_L / 2]) rotate([0, -90, 0]) insert_hole(COLLAR_SIZE);
}

// The collar's screw and insert, in its frame, for an assembly's clash check.
module diff_rod_collar_hardware() let(xe = COLLAR_GAP / 2) {
    translate([xe + EAR_HEAD, SCREW_Y, COLLAR_L / 2]) rotate([0, 90, 0]) screw(COLLAR_SIZE, COLLAR_SCREW_L);
    translate([-xe - EAR_INSERT, SCREW_Y, COLLAR_L / 2]) rotate([0, -90, 0]) insert(COLLAR_SIZE);
}

diff_rod_collar();
