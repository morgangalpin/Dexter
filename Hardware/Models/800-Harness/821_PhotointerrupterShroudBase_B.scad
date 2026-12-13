// #821 Photointerrupter Shroud (Base), plate (B) — parametric source.
// The plate the shroud's body, #821 A (821_PhotointerrupterShroudBase_A.scad),
// stands on: two screws through its counterbored holes fix it, the body is
// pinned to it by #19 nails through N1, and the optical board (C-703) stands
// on its top face behind the body. The screws go into the M3 nuts in the
// Main Pivot's -Y face's H6 traps (shroud_base.scad, MOUNT).
//
//   config = "previous" — faithful recreation of the reference mesh
//                         (../Reference/meshes/800-Harness/).
//   config = "revised"  — the plate placed so the disc runs centred in A's
//                         slot, clearing the Base Long's strakes, its screws
//                         sunk under A, and A held by two M2 screws into
//                         nuts in the plate in place of the nails; see REVISED.
//
// FRAME. The reference's own, which is #821 A's: the plate from z 0 to its top
// face at z 7, where the body stands.
//
// Measured from the reference (scadmesh planes/slice/arcs/solid); feature IDs
// as in 821_PhotointerrupterShroudBase_B.view.json:
//
//     ID  feature        value                                      z span
//     P1  plate          the shared x span, y -8 .. 10.943          0 .. 7
//     R1  rabbet         the -y edge stands at y -6 below z 3.5     0 .. 3.5
//     H1  screw holes    at (15.533, 1.898) and (-8.462, 1.898):
//                        Ø3.5                                       0 .. 3.25
//                        45 deg cone to Ø6.0                        3.25 .. 4.5
//                        Ø6.0 (the -x one tangent to the -x face)   4.5 .. 7
//     N1  nail holes     through A and B                            through
//
// The x span and N1 are shroud_base.scad's, which #821 A shares.
//
// CONSTRUCTION. Profile per layer along z: the plate's outline below the
// rabbet and above it, each extruded; H1 (one revolved cutter each) and N1
// cut along z.
//
// FITS (../print_fit.scad): none is drawn. H1's Ø3.5 and Ø6.0 already clear
// an M3 screw (Ø3.0, head Ø5.5) by more than the slip fit, and N1's Ø1.5 a
// #19 nail (Ø1.07). probes-821-b-wide holds the holes open.
//
// REVISED (../joints.scad):
//
//     H1  at shroud_screw_y(): the disc's mid-plane is then S1's, 0.7 clear of
//         each jaw (the reference's 1.898 leaves 0.9 below it and 0.5 above).
//         Each is the M3 clearance hole up to SEAT and the socket head's
//         counterbore above it, the head's top FIT_SLIP under the top face,
//         which A covers in part: the M3 x 8 screws go in before A. The -x
//         counterbore, tangent to the -x face in the reference, opens out
//         through it rather than leave a sliver
//     R1  the rabbet's top at R1_TOP, so the step under A stands the running
//         clearance outside the Base Long's strakes (C-501, standing 6 above
//         its top face, their outer corners at r 37.776), which turn under it
//         with J1.
//         base_assembly.scad asserts it (shroud_plate_rabbet())
//     F1  the underside relieved FIT_SLIP deep below RELIEF_Y, so the plate
//         seats on the pivot's flat face only: below shroud_face_y() the
//         face gives way to the J1 drum (#300-001 D2), a cylinder tangent to
//         it, which would meet the plate along a line
//     S2  for each of A's two M2 x 16 screws (shroud_base.scad BODY_SCREWS), an
//         M2 nut in a ribbed side-slot trap entering from the rabbet's -y face,
//         its roof NUT_ROOF, and the clearance hole on down to TIP_FLOOR for the
//         screw's tip; N1 goes
//
// WALLS. Asserted below: the trap's roof to R1's step, the tip hole's floor,
// and each trap to H1's counterbore.

include <../joints.scad>      // the fastener library; it includes print_fit.scad
include <photo_shroud.scad>
include <shroud_base.scad>

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]

/* [Hidden] */
$fn = 96;
LAP      = 0.005;
REV      = config == "revised";
PLATE_Y  = [-8.000, 10.943];
TOP      = 7.000;
R1_TOP   = 6.000;                    // revised: the strakes' corners (r 37.776) + FIT_RUN less the revised face's apothem (32.35), rounded up; 1.0 left above
RABBET   = shroud_plate_rabbet(config);   // R1: the -y edge below, and its top
SCREW_Y  = shroud_screw_y(config);
H1_AT    = [for (x = shroud_plate_screw_x()) [x, SCREW_Y]];
SEAT     = shroud_plate_seat(config);   // the M3 head's seat; revised, its top FIT_SLIP under TOP
CBORE_D  = fastener_cbore_d("M3");
H1       = REV ? [[-1.0, SEAT, fastener_clear_d("M3"), fastener_clear_d("M3")], [SEAT, TOP + 1.0, CBORE_D, CBORE_D]]
               : [[-1.0, 3.25, 3.5, 3.5], [3.25, 4.5, 3.5, 6.0], [4.5, 8.0, 6.0, 6.0]];  // [z0, z1, d0, d1]
RELIEF_Y  = shroud_face_y(config) + 1.000;   // revised F1: a millimetre past the drum's top
NUT_ROOF  = 4.400;                   // revised: S2's nut bears up on this
TIP_FLOOR = 1.000;                   // revised: S2's hole stops here, under the screw's tip
NUT_AF    = nut_trap_af("M2");
NUT_DEPTH = nut_trap_depth("M2");

// For an assembly: R1 in config cfg, [the -y edge below its top, its top];
// H1's head seat; S2's nut roof.
function shroud_plate_rabbet(cfg) = [-6.000, cfg == "previous" ? 3.500 : R1_TOP];
function shroud_plate_seat(cfg) = cfg == "previous" ? 4.500 : TOP - fastener_head_h("M3") - FIT_SLIP;
function shroud_plate_nut_roof() = NUT_ROOF;

module slab(y0, z0, z1)
    translate([SHROUD_X[0], y0, z0]) cube([SHROUD_X[1] - SHROUD_X[0], PLATE_Y[1] - y0, z1 - z0]);

module plate() union() {
    slab(RABBET[0], 0, RABBET[1] + LAP);
    slab(PLATE_Y[0], RABBET[1], TOP);
}

// H1, one cutter: its runs of cylinders and cone, each lapped into the next.
module screw_hole(at) translate([at[0], at[1], 0])
    for (s = H1) translate([0, 0, s[0] - LAP]) cylinder(h = s[1] - s[0] + 2 * LAP, d1 = s[2], d2 = s[3]);

// Revised: the -x counterbore opened out through the -x face.
module cbore_relief() let(at = H1_AT[1])
    translate([SHROUD_X[0] - 1, at[1] - CBORE_D / 2, SEAT]) cube([at[0] - SHROUD_X[0] + 1, CBORE_D, TOP - SEAT + 1]);

// Revised S2: the nut's ribbed side-slot trap, its slot out through R1's -y
// face, and the screw's clearance hole from TIP_FLOOR up through the top.
module body_nut(x) translate([x, NAIL_Y, 0]) {
    translate([0, 0, NUT_ROOF]) rotate(-90) nut_trap("M2", NUT_DEPTH, side_slot = NAIL_Y - RABBET[0] + 1);
    translate([0, 0, TIP_FLOOR]) cylinder(d = fastener_clear_d("M2"), h = TOP - TIP_FLOOR + 1, $fn = 48);
}

// A trap's outline in this frame (its hex, then its slot to the face), and
// the least distance from a point to it.
function trap_outline(x) = let(r = joint_hex_r(NUT_AF))
    concat([for (k = [0 : 5]) [x, NAIL_Y] + r * [sin(60 * k), cos(60 * k)]],
           [[x - NUT_AF / 2, RABBET[0]], [x + NUT_AF / 2, RABBET[0]]]);
function seg_dist(p, a, b) = let(d = b - a, t = max(0, min(1, (p - a) * d / (d * d)))) norm(p - (a + t * d));
function hull_dist(p, pts) = min([for (i = [0 : len(pts) - 1], j = [0 : len(pts) - 1]) if (i != j) seg_dist(p, pts[i], pts[j])]);

TRAP_WALLS = [for (x = BODY_SCREWS, at = H1_AT) hull_dist(at, trap_outline(x)) - CBORE_D / 2];
if (REV) {
    assert(RABBET[1] - NUT_ROOF >= JOINT_MIN_WALL - 1e-9, "#821 B: S2's trap is closer than a wall to R1's step");
    assert(TIP_FLOOR >= JOINT_MIN_WALL, "#821 B: S2's tip hole leaves less than a wall under it");
    assert(min(TRAP_WALLS) >= JOINT_MIN_WALL, str("#821 B: S2's trap leaves ", min(TRAP_WALLS), " to H1's counterbore"));
    assert(SEAT >= JOINT_MIN_WALL, "#821 B: H1's counterbore leaves less than a wall under the head");
}
echo(shroud_b_screw_y = SCREW_Y, shroud_b_seat = REV ? SEAT : undef, shroud_b_trap_wall = REV ? min(TRAP_WALLS) : undef);

module shroud_base_b() difference() {
    plate();
    for (at = H1_AT) screw_hole(at);
    if (REV) {
        translate([SHROUD_X[0] - 1, PLATE_Y[0] - 1, -1]) cube([SHROUD_X[1] - SHROUD_X[0] + 2, RELIEF_Y - PLATE_Y[0] + 1, 1 + FIT_SLIP]);
        cbore_relief();
        for (x = BODY_SCREWS) body_nut(x);
    }
    else for (x = NAILS) stepped_hole([x, NAIL_Y], [[-1.0, TOP + 1.0, NAIL_D]], $fn = 48);
}

shroud_base_b();
