// #911-002 Roll Driver — parametric source.
// The roll axis's output: a Ø17 shaft carried by the Roll Body's two 6703 bearings, driven by the roll
// XL-320 through four bosses on its underside, and bolted to the Span Mount by four M2 x 20 bolts
// (specs/008.11 steps 5-8 and 17-21).
//
//   config = "previous" — a faithful recreation of the reference mesh
//                         (../Reference/meshes/900-ToolInterface/911-002_RollDriver.stl), in that mesh's
//                         frame.
//   config = "revised"  — the same part with print fits on S1 and N1, countersinks C2 in place of C1,
//                         and without P1: the bosses are printed solid (CR-3A21, specs/004.1 row 32).
//
// SOURCE. 911-002_RollDriver.step (Reference/, 2020-03-12) and the STL are the same revision: every
// STEP surface (scadmesh surfaces) lands on the STL's sections in the same frame, and the dimensions
// below are the STEP's. The STEP is all planes and cylinders, 30 faces.
//
// FRAME. The reference's (and the STEP's) own: the axis on +Z through the origin, the bosses' feet at
// z = 4.5, the shaft's end at z = 21.
//
// A stack of constant sections (mesh-to-scad rung 1, profile per layer). `layer = "L1"` .. `"L4"`
// draws one layer's 2D profile for the outline gates. The feature IDs are those of
// 911-002_RollDriver.view.json:
//
//     ID  feature                    value                      where
//     N1  drive bosses ×4            Ø3.800                     r 6 on 0/90/180/270 deg, z 4.5 .. 7.3
//     P1  pin holes ×4               Ø1.000                     r 6 on 0/90/180/270 deg, z 4.5 .. 21;
//                                                               previous only
//     F1  flange                     Ø18.000                    z 7.3 .. 8.0
//     S1  shaft                      Ø17.000                    z 8.0 .. 21.0
//     W1  wire bore                  Ø5.600                     axis, z 7.3 .. 21
//     C1  bolt counterbores ×4       Ø4.000                     r 6 on 45/135/225/315 deg, z 7.3 .. 9.3;
//                                                               previous only
//     C2  countersinks ×4            Ø3.900, 90 deg             C1's places, z 7.3 .. 8.45; revised only
//     B1  bolt holes ×4              Ø2.000                     same places, z 9.3 .. 21
//
//     layer  z span      section
//     L1     4.5 .. 7.3  N1 less P1
//     L2     7.3 .. 8.0  F1 less W1, P1, C1
//     L3     8.0 .. 9.3  S1 less W1, P1, C1
//     L4     9.3 .. 21   S1 less W1, P1, B1
//
// FITS (revised). S1 is located in the two 6703s (C-404, 17 x 23 x 4): fit_pin(17, FIT_PRESS)
// = Ø16.900 over the whole shaft, F1 staying Ø18 as the shoulder. The fit only locates: the four roll
// bolts clamp both inner races between F1 and the Span Mount's widened R1 foot (specs/004.1 row 32a),
// and nothing relies on the fit to hold the shaft. N1 stands in the roll XL-320's horn holes, a bought part: fit_pin of
// ../c102_servo.scad's c102_hole_d() at FIT_PRESS. The rest keep the reference's sizes: B1 is tapped by
// the M2 x 20 bolts (step 7), and W1 carries wires. The reference's P1 took glued satin pins; the
// revised bosses carry the horn's torque in solid print, which DC-22 checks on the bench.
//
// COUNTERSINKS (revised). The reference's C1 takes a socket head (Ø3.8 x 2) down to z 9.3, inside the
// lower 6703's bore (z 8 .. 12), where on r 6 it leaves 0.5 of wall to the shaft's face (0.45 at the
// press size), under the 1 mm minimum; no head of Ø3.5 or more on r 6 leaves 1 mm there, and the horn's
// face 0.3 under F1 leaves no room for a head below it. Revised takes countersunk M2 x 20s instead
// (ISO 14581 or ISO 7046-1: Ø3.8 actual, 1.2 high, a 90 deg cone under a 0.3 rim), each head's top 0.1
// under F1's underside, 0.2 clear of the horn: C2, each head's rim and cone grown FIT_PRESS radially.
// It leaves 1.05 of wall to F1's rim and 1.0 to the shaft's face at L3's foot (asserted), and the cone
// ends at z 8.45, above which B1 is as the reference's. The previous config keeps C1.

include <../print_fit.scad>
use <../c102_servo.scad>

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]
// What to draw: the part, or one layer's 2D profile
layer = "part"; // [part, L1, L2, L3, L4]

/* [Hidden] */
$fn = 144;
LAP = 0.005;               // layers overlap so Manifold joins them (no shared faces)

Z = [4.5, 7.3, 8.0, 9.3, 21.0];   // the layers' faces, L1 .. L4

PCD_R     = 6.000;         // N1, P1, C1 and B1 all stand on r 6
BOSS_D    = 3.800;         // N1
PIN_D     = 1.000;         // P1
FLANGE_D  = 18.000;        // F1
SHAFT_D   = 17.000;        // S1, the 6703's bore
WIRE_D    = 5.600;         // W1
CBORE_D   = 4.000;         // C1, the reference's
HEAD_D    = 3.800;         // the M2 x 20 socket head, which C1 takes (previous)
BOLT_D    = 2.000;         // B1
CSK_HEAD  = [3.800, 1.200, 0.300];   // the countersunk M2 x 20's head (revised): Ø, height, rim above the cone
CSK_SINK  = 0.100;                   // its top under F1's underside
ROLL_BOLT_L = 20;                    // its overall length

module at_pcd(start) for (a = [start : 90 : start + 270]) rotate(a) translate([PCD_R, 0]) children();

module pins_2d(cfg) if (cfg != "revised") at_pcd(0) circle(d = PIN_D, $fn = 48);

function boss_d(cfg) = cfg == "revised" ? fit_pin(c102_hole_d(), fit_clearances(cfg)[1]) : BOSS_D;

module l1_2d(cfg = config) difference() { at_pcd(0) circle(d = boss_d(cfg), $fn = 72); pins_2d(cfg); }

// One section of the flange or shaft: outline d, less W1, P1 and the 45-degree holes of diameter h.
module disc_2d(d, h, cfg) difference() {
    circle(d = d);
    circle(d = WIRE_D, $fn = 96);
    pins_2d(cfg);
    at_pcd(45) circle(d = h, $fn = 72);
}

function shaft_d(cfg) = fit_pin(SHAFT_D, fit_clearances(cfg)[1]);
function cbore_d(cfg) = cfg == "revised" ? BOLT_D : CBORE_D;   // revised: C2 cut after, B1 below it

// C2 (revised): each countersunk head's top, z, and its rim and cone grown FIT_PRESS radially, from below
// 1 below F1 (so the cut opens cleanly) up to where the cone meets B1.
function roll_head_top() = Z[1] - CSK_SINK;
function csk_r(z) = let(c = fit_bore(CSK_HEAD[0], FIT_PRESS) / 2, top = roll_head_top() + CSK_HEAD[2])
    z <= top ? c : c - (z - top);
module countersinks() let(top = roll_head_top() + CSK_HEAD[2], c = csk_r(top), tip = top + c - BOLT_D / 2)
    at_pcd(45) {
        translate([0, 0, Z[1] - 1]) cylinder(r = c, h = top - Z[1] + 1 + LAP, $fn = 72);
        translate([0, 0, top]) cylinder(r1 = c, r2 = BOLT_D / 2, h = tip - top, $fn = 72);
    }
assert(FLANGE_D / 2 - PCD_R - csk_r(Z[1]) >= 1 - 1e-9, "C2 leaves under 1 mm to F1's rim");
assert(shaft_d("revised") / 2 - PCD_R - csk_r(Z[2]) >= 1 - 1e-9, "C2 leaves under 1 mm to the 6703's bore");

// The countersunk M2 x 20 itself, for the assembly (joints.scad has no countersunk head yet): its head's
// top at z 0, its rim and cone above, its shank up +Z to its overall length.
function roll_bolt_l() = ROLL_BOLT_L;
module roll_bolt() let(h = CSK_HEAD, r = CSK_HEAD[0] / 2) {
    cylinder(r = r, h = h[2] + LAP, $fn = 48);
    translate([0, 0, h[2]]) cylinder(r1 = r, r2 = BOLT_D / 2, h = r - BOLT_D / 2, $fn = 48);
    cylinder(d = BOLT_D, h = ROLL_BOLT_L, $fn = 48);
}
assert(abs(CSK_HEAD[2] + CSK_HEAD[0] / 2 - BOLT_D / 2 - CSK_HEAD[1]) < 1e-9, "CSK_HEAD's rim and 90 deg cone miss its height");

module l2_2d(cfg = config) disc_2d(FLANGE_D, cbore_d(cfg), cfg);
module l3_2d(cfg = config) disc_2d(shaft_d(cfg), cbore_d(cfg), cfg);
module l4_2d(cfg = config) disc_2d(shaft_d(cfg), BOLT_D, cfg);

// Layer i's slab, lapped LAP into the layer below.
module slab(i) translate([0, 0, Z[i] - (i > 0 ? LAP : 0)]) linear_extrude(Z[i + 1] - Z[i] + (i > 0 ? LAP : 0)) children();

module roll_driver(cfg = config) difference() {
    union() {
        slab(0) l1_2d(cfg);
        slab(1) l2_2d(cfg);
        slab(2) l3_2d(cfg);
        slab(3) l4_2d(cfg);
    }
    if (cfg == "revised") countersinks();
}

if (layer == "L1") l1_2d();
else if (layer == "L2") l2_2d();
else if (layer == "L3") l3_2d();
else if (layer == "L4") l4_2d();
else roll_driver();
