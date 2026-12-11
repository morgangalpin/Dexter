// #410-008 L2 Elbow Collar — parametric source.
// Holds the L2 tube's elbow end (#200-005, C-504) in the Axis Intersection Halves' channel
// (specs/004.1 row 10). The tube slides in the channel and stops 1.0 short of its blind end; its
// length datum is the Arm Body's socket floor (#200-007's end).
//
//   config = "revised"  — the only configuration: no reference mesh exists for this part.
//
// THE JOINT. The collar slides on the tube. Its flange drops into the halves' groove K2 behind
// the channel's mouth K1 (410-001_AxisIntersectionHalf.scad § JOINTS), and the halves, bolted face
// to face, trap it there; its sleeve runs out through the mouth and is closed on the tube by two M3
// screws across clamp ears beyond the end face. L2's thrust (the J3 belts pull the elbow toward the
// Arm Body) goes from the tube through the clamp into the flange, which bears on the groove's inner
// face. Undoing the two M3 screws frees the tube; lifting half B frees the collar.
//
// FRAME, joints.scad's flanged_tube_clamp(): the tube on +Z, z = 0 the flange's back face (on the
// groove's inner face), the neck and sleeve out to z = len, the slit and the ears on +Y. On the
// halves the collar's +Z runs out of the channel (the half's -Y), its +Y toward half B.
//
// CONSTRUCTION. flanged_tube_clamp() on tube_collar.scad's section, wall, slit and clamp screws (so
// the three L2 and spacer collars share one sleeve), its "flange" the neck: the sleeve's own
// outline, NECK long, which carries the ears clear of the halves' end face. The flange proper is
// the groove's outline (the halves' GROOVE: half-width, corner R, thickness) unioned on the neck's
// first GROOVE[2], with the bore and the slit cut through it, so it closes with the sleeve as a C
// hinged below the bore.
//
// SIZES. NECK is the groove's inner face to the halves' end face, and EAR_CLEAR. SLEEVE_L is the
// clamp's grip, tube_collar.scad's L2 collar's less its flange.
//
// PRINT. Flange face down; the neck, sleeve and ears stand up from it, the M3 holes across the ears
// print as horizontal bridges.

include <../200-ArmBody/tube_collar.scad>
use <410-001_AxisIntersectionHalf.scad>

/* [Configuration] */
config = "revised"; // [revised]

/* [Hidden] */
$fn = 96;
EAR_CLEAR = 0.500;                       // the ears' start, out past the halves' end face
SLEEVE_L  = 20.000;                      // the clamp, beyond the neck

function neck()    = groove_y()[1] - end_y() + EAR_CLEAR;
function collar_len() = neck() + SLEEVE_L;
function elbow_collar_len() = collar_len();
function elbow_collar_neck() = neck();
// For SpanGauge_L2, which passes beside it: the neck's and the sleeve's outside half-width, and the
// clamp ears' root, y, from the tube's axis.
function elbow_collar_sleeve_half() = flanged_tube_clamp_sleeve_half(C504, WALL, FIT_PRESS);
function elbow_collar_ear_root() = flanged_tube_clamp_ear_y(C504, WALL, "M3", FIT_PRESS) - clamp_ear_bolt_y("M3");

assert(groove()[2] >= JOINT_MIN_WALL, "the flange is under 1 thick");
assert(groove()[0] - tube_collar_sleeve_half() >= JOINT_MIN_WALL, "the flange stands under 1 past the neck");

module flange_2d() let(g = groove()) offset(r = g[1]) offset(delta = -g[1]) square(2 * g[0], center = true);
module neck_2d() offset(r = WALL) clamp_section_2d(C504, FIT_PRESS);

module elbow_collar() {
    // the clamp nuts' turn (joints.scad's clamp_ears_cut()) and their walls, over them and along z
    echo(clamp_nut_turn = flanged_tube_clamp_nut_turn(collar_len(), "M3", BOLTS, neck()),
         clamp_nut_walls = flanged_tube_clamp_nut_walls(collar_len(), "M3", BOLTS, neck()));
    flanged_tube_clamp(C504, collar_len(), WALL, GAP, "M3", BOLTS, neck(), [], fit = FIT_PRESS, slit_y = 40) neck_2d();
    difference() {
        joint_prism(0, groove()[2]) flange_2d();
        joint_prism(-JOINT_EPS, groove()[2] + JOINT_EPS) clamp_section_2d(C504, FIT_PRESS);
        translate([-GAP / 2, 0, -JOINT_EPS]) cube([GAP, 40, groove()[2] + 2 * JOINT_EPS]);
    }
}

// Its two clamp screws and nuts, for the assembly's clash check.
module elbow_collar_hardware()
    flanged_tube_clamp_hardware(C504, collar_len(), WALL, GAP, "M3", BOLTS, neck(), [], fit = FIT_PRESS, clamp_l = CLAMP_SCREW_L);

elbow_collar();
