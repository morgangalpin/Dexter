// #720-007 Diff Rod Collar — parametric source. One per wrist.
// A slit clamp collar on the CF rod (#720-006, C-506), under the Diff End
// Pulley's bottom face. The Diff Gear Axle is pinned to the rod's far end with
// its boss on the front MR128, so the collar, pushed home and clamped, pulls
// the pulley's hub onto the rear MR128 and holds the rod between the two
// MR128s' inner rings, taking up the stack along the pulley's elongated pin
// holes (004.1 row 26; diff_params.scad, ROD PINS). Its two V-dogs seat in the
// pulley's V-notches, so its clamp also carries torque into the pulley with
// no backlash beside the pins (diff_params.scad, THE COLLAR'S DOGS).
//
//   config = "revised"  — the only configuration: no reference mesh exists for
//                         this part, and in "previous" the rod is epoxied.
//
// FRAME: the rod on +Z, z = 0 the face that bears on the pulley, z = COLLAR_L
// outward; the dogs below z = 0; the slit on the +Y side of x = 0, and one M2
// screw across it along -X, its socket head on the +X ear's face and its
// thread in a heat-set insert in the -X ear.
//
// SIZE. An M2 nut's trap needs 6.97 of length for its walls; the M2 insert's
// pilot needs 5.2, so the -X ear takes an insert, and COLLAR_L is that pilot
// and its walls with a little over.
//
// PRINT. On its outer face (z = COLLAR_L), the dogs up; the screw's hole and
// the insert's pilot print as short horizontal bridges.

include <diff_params.scad>

assert(config == "revised", "#720-007 exists only in the revised configuration");

/* [Hidden] */
COLLAR_L     = 5.5;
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

// The dogs, on the face's ring between the bore and the round, each at its
// collar angle (ROD_COLLAR_CLOCK less its pulley angle), clear of the slit.
function collar_dog_angles() = [for (a = ROD_DOG_ANG) ROD_COLLAR_CLOCK - a];
for (a = collar_dog_angles()) assert(abs(((a - 90) % 360 + 540) % 360 - 180) >= 60,
                                     str("the rod collar's dog at ", a, " deg lies by its slit"));
module collar_dogs() for (a = collar_dog_angles())
    zrot(a) mirror([0, 0, 1]) rod_dog_vee(COLLAR_BORE / 2 + 0.1, collar_r() - 0.1, ROD_DOG_H, ROD_DOG_TIP);

module diff_rod_collar() let(xe = COLLAR_GAP / 2) difference() {
    union() {
        cyl(r = collar_r(), h = COLLAR_L, anchor = BOTTOM);
        translate([-xe - EAR_INSERT, 0, 0]) cube([2 * xe + EAR_INSERT + EAR_HEAD, collar_ear_top(), COLLAR_L]);
        collar_dogs();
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
