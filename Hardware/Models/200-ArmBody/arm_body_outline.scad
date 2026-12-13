// The Arm Body's outline about the J2 axis, shared by the two parts that carry it.
//
//     200-001_ArmBody.scad             T1/P1, the tube's section from z -7 to 91
//     200-002_PivotStatorHolder.scad   the flange, which matches the Arm Body's top
//
// A R36.500 circle with four ears on 0/90/180/270 deg. Each ear is the Stator Balancer slot grown by
// R4: its outer face 41.547 from the axis, its corners R4 on centres (37.547, ±5.031), and R4 concave
// fillets where it meets the circle. The slot itself (K1 on the Arm Body, the ear slot on the holder)
// is 10.000 across, from r 33.516 to 37.516; each part cuts its own. Measured on both references
// (scadmesh arcs): 200-001 at z 42 and 88 gives the circle R36.5, corners R4.0 on (37.50, ±5.00) and
// fillets R4.0; 200-002 gives the same.
//
// `revised` moves all four slots, and so the Stator Balancers in them, ARM_BODY_SLOT_OUT further out,
// the ears unchanged, to make room for the Arm Body's ±X pillars to be relieved off the J3 belts
// (200-001_ArmBody.scad, W1). arm_body_slot(cfg) gives the slot each configuration draws.
//
// The encoder flap F1 at the Arm Body's foot is here too (its table is 200-001_ArmBody.scad's): its
// outline, z span and hole centres, from which #822 B, J2's reader cap, is hung
// (../800-Harness/822_PhotointerrupterShroudPivot_B.scad, THE FLAP). Each part draws its own holes.
//
// Included by the parts, so that its constants reach them; armbody_assembly.scad and #822 B use it for
// arm_body_slot() and the flap. It uses no BOSL2, so a `use` brings none of BOSL2's overrides; nor does
// the reader library it uses for the flap's reader.

use <../800-Harness/photo_reader.scad>   // reader_spec(): J2's reader on the flap

ARM_BODY_R    = 36.500;
ARM_BODY_EAR  = [37.547, 5.031, 4.000];   // corner centres' x and ±y, their radius
ARM_BODY_SLOT = [33.516, 37.516, 5.000];  // inner and outer radius, half-width
ARM_BODY_SLOT_OUT = 1.000;                // revised: the slots' outward move

FLAP_Z     = [-7.000, -1.000];
FLAP_OUTER = 53.500;
FLAP_SIDE  = 170.980;                     // the -X side's angle
// The +Y side and the corners, each [centre, radius, from, to] in degrees, in order.
FLAP_ARCS  = [
    [[-22.103, 36.167],  7.034,  -89.06, -128.91],   // fillet onto T1
    [[-13.538, 45.009], 19.323, -132.20, -142.04],
    [[-44.139, 21.125], 19.497,   37.99,   47.68],
    [[-35.430, 30.108],  7.005,   50.89,  139.60],   // corner
    [[  0.000,  0.000], FLAP_OUTER, 139.64, 162.32],
    [[-44.299, 14.125],  7.003,  162.36, FLAP_SIDE + 90]];  // corner, to the radial side
FLAP_HOLES = [[-36.620, 26.141], [-40.086, 20.443]];   // H1 (the reference's)
FLAP_PINS  = [[-38.118, 33.882], [-48.632, 15.362]];   // H2 (the reference's)

// J2's reader on the flap (revised): the flap is its host, the A side, and #822 B its B
// (../800-Harness/photo_reader.scad). The reader's frame stands on the flap's underside, turned over
// (B hangs below the flap), its centreline at FLAP_READER_A: midway between the reference's H1, so the
// beams stand where the reference's did (r 45 at 144.48 and 152.98 deg).
FLAP_READER_A = 148.730;
function flap_reader_spec() = reader_spec("J2", host_t = FLAP_Z[1] - FLAP_Z[0], hold = "into_cap");
module flap_reader_frame() translate([0, 0, FLAP_Z[0]]) rotate(FLAP_READER_A) rotate([180, 0, 0]) children();

// F1's outline, each arc in 24 steps, reaching in to the tube's inside.
function arm_body_flap_pts() = concat(
    [for (a = FLAP_ARCS, i = [0 : 24]) let(t = a[2] + (a[3] - a[2]) * i / 24) a[0] + a[1] * [cos(t), sin(t)]],
    [0.9 * ARM_BODY_R * [cos(FLAP_SIDE), sin(FLAP_SIDE)], [-20, 20]]);
module arm_body_flap_2d() polygon(arm_body_flap_pts());
// A point's distance in to F1's outline's nearest edge.
function arm_body_flap_edge(p) = let(q = arm_body_flap_pts(), n = len(q))
    min([for (i = [0 : n - 1]) let(a = q[i], b = q[(i + 1) % n], t = max(0, min(1, (p - a) * (b - a) / ((b - a) * (b - a)))))
        norm(p - a - t * (b - a))]);
// A point of the flap's reader's frame in the Arm Body's (x, y).
function flap_reader_xy(p) = let(c = cos(FLAP_READER_A), s = sin(FLAP_READER_A)) [c * p.x + s * p.y, s * p.x - c * p.y];
// F1's z span, and H1's and H2's centres.
function arm_body_flap() = [FLAP_Z, FLAP_HOLES, FLAP_PINS];

function arm_body_slot(cfg) = let(d = cfg == "previous" ? 0 : ARM_BODY_SLOT_OUT)
    [ARM_BODY_SLOT[0] + d, ARM_BODY_SLOT[1] + d, ARM_BODY_SLOT[2]];
// The ears, for ../robot_assembly.scad: the ±X pillars span ±(ARM_BODY_EAR[1] + ARM_BODY_EAR[2]) along Y.
function arm_body_ear() = ARM_BODY_EAR;

// One ear on +X, reaching in to the circle's inside.
module arm_body_ear_2d()
    offset(r = ARM_BODY_EAR[2]) translate([ARM_BODY_R - ARM_BODY_EAR[2] - 1, -ARM_BODY_EAR[1]])
        square([ARM_BODY_EAR[0] - ARM_BODY_R + ARM_BODY_EAR[2] + 1, 2 * ARM_BODY_EAR[1]]);

// The outline without its slots.
module arm_body_outline_2d()
    offset(r = -ARM_BODY_EAR[2]) offset(delta = ARM_BODY_EAR[2]) union() {
        circle(r = ARM_BODY_R);
        for (a = [0 : 90 : 270]) rotate(a) arm_body_ear_2d();
    }

// The four slots, each [radial, across] in size (by default the slot's own) and centred on the
// centre of the slot cfg draws.
module arm_body_slots_2d(cfg, size)
    let(s = arm_body_slot(cfg))
    for (a = [0 : 90 : 270]) rotate(a)
        translate([(s[0] + s[1]) / 2, 0]) square(is_undef(size) ? [s[1] - s[0], 2 * s[2]] : size, center = true);
