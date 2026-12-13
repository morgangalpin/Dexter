// The L3 clamp: the one design both ends of the L3 tube (C-505) are held by (specs/004.1 rows 18
// and 21). At each end the tube slides over a solid spigot and between two brackets, one on each of
// its faces, and two M3 bolts in line along the tube pass through the bracket on the head side, the
// tube's wall, the spigot, the tube's other wall and the bracket on the nut side, into nuts trapped in
// it. Each bolt sandwiches both walls between a bracket and the spigot, and the two in line hold the
// tube square in yaw and pitch. The tube is drilled in place through K3, its guide (specs/008 § 008.1),
// with L3C_DRILL.
//
//     End Arm Hub (#420-001)   K1 is the hub's, K2 the Cap's (#420-002), the spigot T2
//     Diff Body A (#730-001)   K1 and K2 both Body A's, the spigot its arm
//
// USE. `include` after ../joints.scad (no BOSL2). The caller places the tube's frame on its part and
// draws the brackets from its own root face; everything along the tube is this file's, so the two
// ends' bolt patterns are one pattern.
//
// FRAME. The tube's own: the origin on its axis at its nominal end, +X along the axis into the lap
// (toward the spigot's tip), +Z square to the bracket faces toward the nut side.
//
//     K1  nut-side bracket   |y| <= 11.0, the tube's width; its face FIT_SLIP off the tube's face,
//                            L3C_FLOOR of floor under K4 and K4's depth on it (3.75); out to
//                            L3C_TIP. Its outer face's long edges are rounded L3C_R[1], its tip
//                            edge so that the wall past K4's mouth is JOINT_MIN_WALL
//     K2  head-side bracket  K1's plan; its face FIT_SLIP off the tube's other face, L3C_K2_T thick;
//                            its outer face's long and tip edges rounded L3C_K2_R, inside the
//                            washer's rim, so the bolt's washer and head seat on its flat
//                            Both tips' corners are rounded L3C_R[0] in plan.
//     K3  bolt holes         bolt_hole() at x L3C_X on y = 0, from K2's outer face through to K4
//     K4  nut traps          nut_trap(), axial, crush-ribbed, open at K1's outer face, turned 90 deg
//                            so a flat faces the tip and the root (the nearest walls)
//
// The tube's first hole stands 8.0 from its end, so the carbon beyond it is 6.4, twice L3C_DRILL, and
// the two are 12.0 apart. The walls are asserted (l3c_walls()), the root's own by the caller.

L3C_TUBE       = [20.070, 22.000];   // C-505: ID, OD (007.1)
L3C_X          = [8.000, 20.000];    // K3: the two bolts' axes, from the tube's end
L3C_SCREW      = "M3";
L3C_L          = 30;                 // the bolts' length (007.1 C-625)
L3C_TIP        = 25.000;             // K1, K2: the tip
L3C_SPIGOT_TIP = 26.000;             // the spigot's tip, past the brackets', so the tube meets it first
L3C_FLOOR      = 1.200;              // K1's floor under K4
L3C_K2_T       = 1.3835;             // K2's thickness (the hub's bottom face, 420-001 § THE L3 AXIS)
L3C_K2_R       = 1.000;              // K2's long and tip edges (l3c_k2_r())
L3C_R          = [1.500, 1.500];     // K1, K2: the tip's corners in plan, and K1's outer long edges
L3C_DRILL      = 3.200;              // the drill the tube's holes are cut with, through K3
L3C_KEY        = [2.5, 18.0, 56.0];  // the 2.5 mm L-key (ISO 2936): across flats, short leg, long arm
L3C_LAP        = 0.005;              // what a bracket laps into the face it stands from

// The clamp's extents in z: K1's face and outer face, K2's outer face and face, the nut's seat, the
// bolt's head face (on its washer under K2), its tip, and its head's underside, the lowest point.
function l3c_hw()     = L3C_TUBE[1] / 2;   // both brackets are the tube's width
function l3c_k1_z()   = [l3c_hw() + FIT_SLIP, l3c_hw() + FIT_SLIP + L3C_FLOOR + nut_trap_depth(L3C_SCREW)];
function l3c_k2_z()   = [-(l3c_hw() + FIT_SLIP + L3C_K2_T), -(l3c_hw() + FIT_SLIP)];
function l3c_nut_z()  = l3c_k1_z()[0] + L3C_FLOOR;
function l3c_head_z() = l3c_k2_z()[0] - fastener_washer_h(L3C_SCREW);
function l3c_tip_z()  = l3c_head_z() + L3C_L;
function l3c_low_z()  = l3c_head_z() - fastener_head_h(L3C_SCREW);

// K4 turned 90 deg: its mouth's reach along X and its corners' along Y. The radii the walls leave:
// K1's tip edge, its wall past K4's mouth at JOINT_MIN_WALL; K2's tip edge, its foot at the washer's rim.
function l3c_k4_reach() = [nut_trap_af(L3C_SCREW) / 2 + JOINT_LEAD_IN,
                           joint_hex_r(nut_trap_af(L3C_SCREW) + 2 * JOINT_LEAD_IN)];
function l3c_k1_tip_r() = L3C_TIP - L3C_X[1] - l3c_k4_reach()[0] - JOINT_MIN_WALL;
function l3c_k2_tip_r() = L3C_TIP - L3C_X[1] - fastener_washer_od(L3C_SCREW) / 2;
function l3c_k2_r()     = min(L3C_K2_R, l3c_k2_tip_r());

// The walls, for brackets that stand from a root face at x root (the caller asserts the root itself).
module l3c_walls(root) let(s = L3C_SCREW, cd = fastener_clear_d(s), w = fastener_washer_od(s) / 2, r = L3C_R,
                           k1 = l3c_k1_z(), k2 = l3c_k2_z(), k4 = l3c_k4_reach()) {
    assert(L3C_FLOOR >= JOINT_MIN_WALL, "K1's floor under the nut is under 1");
    assert(l3c_hw() - r[1] - k4[1] >= JOINT_MIN_WALL, "K1's wall beside K4's corners, under its long edges' rounds, is under 1");
    assert(l3c_k1_tip_r() > 0 && L3C_TIP - l3c_k1_tip_r() - L3C_X[1] - k4[0] >= JOINT_MIN_WALL - 1e-9,
           "K1's wall past K4's mouth, under its tip edge's round, is under 1");
    assert(l3c_k2_r() > 0 && r[0] <= l3c_hw() && r[1] < k1[1] - k1[0] && l3c_k2_r() < k2[1] - k2[0],
           "a bracket's round is larger than the bracket");
    assert(k2[1] - k2[0] >= JOINT_MIN_WALL, "K2 is under 1 thick");
    assert(L3C_TIP < L3C_SPIGOT_TIP, "the brackets reach the spigot's tip, so the tube meets them first");
    assert(L3C_SPIGOT_TIP - L3C_X[1] - cd / 2 >= JOINT_MIN_WALL, "K3 is under 1 from the spigot's tip");
    assert(L3C_X[0] - w >= root + L3C_LAP - 1e-9 && L3C_X[1] + w <= L3C_TIP - l3c_k2_r() + 1e-9 && w <= l3c_hw() - l3c_k2_r(),
           "K2's flat does not seat the washers");
    assert(L3C_X[0] - L3C_DRILL / 2 >= 2 * L3C_DRILL - 1e-9, "the tube's first hole is under 2 diameters from its end");
    assert(L3C_X[1] - L3C_X[0] - L3C_DRILL >= 2 * L3C_DRILL, "the tube's holes are under 2 diameters apart");
    assert(L3C_TUBE[0] / 2 - L3C_DRILL / 2 >= JOINT_MIN_WALL, "the tube's hole is under 1 from its side walls");
    assert(l3c_tip_z() >= l3c_nut_z() + fastener_nut_h(s) + fastener_pitch(s) - 1e-9,
           str("an ", s, " x ", L3C_L, " does not reach a thread through its nut"));
}

// A bracket's section across a, over z, its outer face's corner at a[1] rounded r, and at a[0] too if
// both; top: the outer face is z[1] (K1), else z[0] (K2).
module l3c_edge_2d(a, z, r, top, both) let(zc = top ? z[1] - r : z[0] + r) hull() {
    translate([a[0], top ? z[0] : zc]) square([a[1] - a[0], top ? zc - z[0] : z[1] - zc]);
    translate([a[1] - r, zc]) circle(r = r);
    if (both) translate([a[0] + r, zc]) circle(r = r);
    else translate([a[0], top ? zc : z[0]]) square([a[1] - a[0] - r, r]);
}

// A bracket from x0 (its root, inside the face it stands from) out along +X to the tip: the plan's tip
// corners, the outer face's long edges (edge_r) and its tip edge (tip_r); the root's edges stay square.
module l3c_bracket(x0, z, top, tip_r, edge_r) let(x = [x0, L3C_TIP], w = l3c_hw(), r = L3C_R) intersection() {
    translate([0, 0, z[0]]) linear_extrude(z[1] - z[0]) hull() {
        translate([x[0], -w]) square([x[1] - r[0] - x[0], 2 * w]);
        for (s = [-1, 1]) translate([x[1] - r[0], s * (w - r[0])]) circle(r = r[0]);
    }
    translate([x[0], 0, 0]) rotate([90, 0, 90]) linear_extrude(x[1] - x[0]) l3c_edge_2d([-w, w], z, edge_r, top, true);
    rotate([90, 0, 0]) linear_extrude(2 * w + 2, center = true) l3c_edge_2d(x, z, tip_r, top, false);
}
module l3c_k1(x0) l3c_bracket(x0, l3c_k1_z(), true, l3c_k1_tip_r(), L3C_R[1]);
module l3c_k2(x0) l3c_bracket(x0, l3c_k2_z(), false, l3c_k2_r(), l3c_k2_r());

// K3 from the nut's seat down out of K2's outer face, and K4 down from K1's outer face.
module l3c_cut() for (x = L3C_X) translate([x, 0, 0]) {
    translate([0, 0, l3c_nut_z()]) bolt_hole(L3C_SCREW, l3c_nut_z() - l3c_k2_z()[0] + 1, head = "none");
    translate([0, 0, l3c_k1_z()[1]]) rotate(90) nut_trap(L3C_SCREW, l3c_k1_z()[1] - l3c_nut_z());
}

// For the assemblies: the tube's drilled holes as a cutter; the bolts, washers and nuts as K2 and K4
// seat them; and the L-key on each bolt, turned from the head's side: its short leg seated on the
// head's face, as the round its corners sweep, and its long arm's sweep at its end, over the angles
// sweep (in XY, from +X), the whole turn unless a part stands in its way.
module l3c_tube_holes() for (x = L3C_X) translate([x, 0, 0]) cylinder(d = L3C_DRILL, h = L3C_TUBE[1] + 2, center = true);
module l3c_hardware() for (x = L3C_X) translate([x, 0, 0]) {
    translate([0, 0, l3c_head_z()]) { washer(L3C_SCREW); mirror([0, 0, 1]) screw(L3C_SCREW, L3C_L); }
    translate([0, 0, l3c_nut_z()]) rotate(90) nut(L3C_SCREW, ribbed = true);
}
module l3c_keys(sweep = [0, 360]) let(k = L3C_KEY, w = k[0] / sqrt(3))
    for (x = L3C_X) translate([x, 0, l3c_low_z()]) mirror([0, 0, 1]) {
        cylinder(r = w, h = k[1], $fn = 48);
        translate([0, 0, k[1] - 2 * w]) rotate(sweep[0]) rotate_extrude(angle = sweep[1] - sweep[0], $fn = 180)
            square([k[2], 2 * w]);
    }
