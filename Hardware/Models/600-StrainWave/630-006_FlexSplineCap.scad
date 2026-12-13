// #630-006 Flex Spline Cap — parametric source.
// Clamps the strain-wave drive's flexspline hub to the Flex Spline Attach
// (#630-005) from inside the cup, one per drive (J1, J2, J3). Six M2 screws
// come up through the Attach and the hub into M2 nuts held in this part.
//
//   config = "previous" — faithful recreation of the reference mesh
//                         (../Reference/meshes/600-StrainWave/).
//   config = "revised"  — cut for C-201's flexspline hub
//                         (c201_spline_seat.scad), to match the Attach's
//                         revised hub seat.
//
// FRAME. The reference's own: the axis on +Z, the nut face at z = 0, the face
// that bears on the hub at z = 4.000. In the drive the part stands upside
// down, its bearing face on the hub's inner face.
//
// Measured from the reference (scadmesh slice/profile/radial):
//
//     feature                      value                  z span
//     body                         Ø23.0                  0 .. 2
//     its chamfer                  45 deg, to Ø19.0       2 .. 4
//     centre bore                  Ø5.5                   0 .. 4
//     screw holes, 6 on Ø12        Ø2.0, from 0 deg       0 .. 5
//     nubs round them              Ø3.3                   4 .. 5
//     nut traps                    hex 4.0 AF, flats
//                                  facing the axis        0 .. 1.5
//
// The reference's Ø19 face and nubs are not C-201's hub, whose holes are
// Ø4.5 on Ø17, outside that face. The revised part bears on the hub with a
// Ø22.0 land, inside the hub's Ø22.5 so it never loads the cup's thin bottom
// beyond it, and stands its Ø25 body 0.5 off that bottom. It has no nubs:
// the Attach's fill the hub's holes. Its traps are 2.0 deep, so the nut sits
// below the face and an M2 x 16 passes through it at the longest path, J1's
// and J2's. Its bore passes the Wave Gen Coupler's (#630-004) body, which
// turns inside it (DC-19 in specs/009-Design-Completion.md).
//
//     body                         Ø25.0                  0 .. 3.5
//     land                         Ø22.0                  3.5 .. 4
//     centre bore                  the coupler's body,
//                                  Ø10.0                  0 .. 4
//     screw holes, 6 on Ø17        Ø2.0 (M2), from 0 deg  0 .. 4
//     nut traps                    hex 4.0 AF (the M2
//                                  nut), flats facing
//                                  the axis               0 .. 2
//
// FITS (../print_fit.scad), revised only: the screw holes and nut traps
// draw the slip clearance per side over the M2 sizes above, and the centre
// bore the running clearance over the coupler's body. The land bears on a
// face and takes none.
//
// TRAP WALLS. Centred on its screw, a revised trap's inner flat stood 0.85
// from the centre bore. The screw circle is C-201's and the bore the coupler's
// running clearance, so the trap is what changes: its inner flat lies on the
// nut's own flat, with the nut on its screw, and the nut bears on it line to
// line by design (4c option A, user, 2026-12-10). Every other flat stands at
// least the slip off the nut on its screw. The trap is the slip hexagon about
// the screw, hulled with a copy trap_off() outward, and cut back to the nut's
// inner flat (trap_2d()): its two side flats beside the inner flat stand the
// full slip off, the outer three 0.225 and 0.3. A flat faces the bore, the
// nearest wall, and another faces the body's outside. Both walls are asserted
// at JOINT_MIN_WALL below and echoed as cap_trap_walls: to the bore at the
// inner flat's middle, and to the outside at the outer flat's corners. The
// nut sizes are ../joints.scad's.

include <../joints.scad>   // and ../print_fit.scad through it
use <c201_spline_seat.scad>
use <630-004_WaveGenCoupler.scad>
use <630-005_FlexSplineAttach.scad>

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]

/* [Hidden] */
$fn = 144;
epsilon = 0.01;

FACE        = 4.000;             // bears on the hub
BORE_D      = 5.500;
HOLE_D      = 2.000;
CAP_SCREW   = "M2";              // the hub screws and their nuts, ../joints.scad's size
NUT         = [fastener_nut_af(CAP_SCREW), fastener_nut_h(CAP_SCREW)];   // hex: across flats, thickness
SCREW_LEN   = 16.000;            // M2 x 16, under the head (revised; the reference's was an M2 x 12)
// previous
BODY        = [23.000, 2.000];   // diameter, top of the straight
CHAMFER_TO  = 19.000;            // diameter at the face
HOLE_PCD    = 12.000;
NUB         = [3.300, 1.000];    // diameter, height above the face
TRAP_PREV   = 1.500;
// revised
BODY_REV    = [25.000, 3.500];   // diameter, top
LAND_D      = 22.000;
TRAP_REV    = 2.000;

function cap_face() = FACE;
function cap_trap(cfg) = cfg == "previous" ? TRAP_PREV : TRAP_REV;

// The screw's path from its head to the top of its nut, at a drop of zero:
// through the Attach from its head seat to its hub face, the hub, and this
// part from its face to the bottom of the trap, where the nut sits.
function screw_path(cfg) = attach_hub_face("revised", 0) - attach_head_seat()
                           + fs_hub()[1] + FACE - cap_trap(cfg) + NUT[1];

module profile(cfg)
    if (cfg == "previous")
        polygon([[BORE_D / 2, 0], [BODY[0] / 2, 0], [BODY[0] / 2, BODY[1]],
                 [CHAMFER_TO / 2, FACE], [BORE_D / 2, FACE]]);
    else
        polygon([[bore_d(cfg) / 2, 0], [BODY_REV[0] / 2, 0], [BODY_REV[0] / 2, BODY_REV[1]],
                 [LAND_D / 2, BODY_REV[1]], [LAND_D / 2, FACE], [bore_d(cfg) / 2, FACE]]);

module holes(cfg) {
    if (cfg == "previous") for (a = [0 : 60 : 300]) rotate(a) translate([HOLE_PCD / 2, 0]) children();
    else fs_hub_holes() children();
}

function slip(cfg) = fit_clearances(cfg)[0];
function bore_d(cfg) = cfg == "previous" ? BORE_D : fit_bore(wgc_body("revised")[0], fit_clearances(cfg)[2]);

// A hexagon with one pair of flats facing the axis, when placed on +X.
module nut_trap_2d(c) rotate(30) circle(d = fit_bore(NUT[0], c) / cos(30), $fn = 6);

// How far the trap reaches outward of the slip hexagon about its screw, along
// the radial: revised, the slip, so that cut back to the nut's inner flat it
// still opens the slip on the outer side.
function trap_off(cfg) = cfg == "previous" ? 0 : slip(cfg);

// The trap about a screw on +X, its inner flat on -X: the slip hexagon hulled
// with a copy trap_off() outward, cut back to the nut's inner flat. Previous,
// with no slip, is the nut's own hexagon.
module trap_2d(cfg) intersection() {
    hull() { nut_trap_2d(slip(cfg)); translate([trap_off(cfg), 0]) nut_trap_2d(slip(cfg)); }
    translate([-NUT[0] / 2, -NUT[0]]) square([2 * NUT[0], 2 * NUT[0]]);
}

// The revised trap's walls: to the centre bore at its inner flat's middle, and
// to the body's outside at its outer flat's corners.
function trap_walls(cfg) = let(r = fs_holes()[1] / 2, af = fit_bore(NUT[0], slip(cfg)), out = r + trap_off(cfg) + af / 2)
    [r - NUT[0] / 2 - bore_d(cfg) / 2, BODY_REV[0] / 2 - norm([out, joint_hex_r(af) / 2])];

module flex_spline_cap(cfg = config) {
    top = cfg == "previous" ? FACE + NUB[1] : FACE;
    difference() {
        union() {
            rotate_extrude() profile(cfg);
            if (cfg == "previous") holes(cfg) translate([0, 0, FACE - epsilon]) cylinder(d = NUB[0], h = NUB[1] + epsilon, $fn = 48);
        }
        holes(cfg) {
            translate([0, 0, -epsilon]) cylinder(d = fit_bore(HOLE_D, slip(cfg)), h = top + 2 * epsilon, $fn = 48);
            translate([0, 0, -epsilon]) linear_extrude(cap_trap(cfg) + epsilon) trap_2d(cfg);
        }
    }
}

assert(screw_path("revised") <= SCREW_LEN, "an M2 x 16 does not pass through its nut");
assert(trap_walls("revised")[0] >= JOINT_MIN_WALL - 1e-9, str("the nut traps' wall to the centre bore is ", trap_walls("revised")[0]));
assert(trap_walls("revised")[1] >= JOINT_MIN_WALL, str("the nut traps' wall to the outside is ", trap_walls("revised")[1]));
assert(BODY_REV[1] - TRAP_REV >= JOINT_MIN_WALL, "the nut traps' roof is too thin");

flex_spline_cap();
echo(cap_screw_spare = SCREW_LEN - screw_path(config));
if (config != "previous") echo(cap_trap_walls = trap_walls(config));
