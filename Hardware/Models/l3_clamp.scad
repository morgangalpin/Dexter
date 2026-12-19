// The L3 clamp: the one design both ends of the L3 tube (C-505) are held by (specs/004.1 rows 18 and 21).
// Each end is L2's flanged split clamp collar (200-ArmBody/tube_collar.scad, which joints.scad's
// flanged_tube_clamp() builds) on C-505's section: its sleeve, wall, slit and two M3 x 10 clamp screws
// across ears on top. The tube slides over each part's solid spigot, and nothing passes through it. This
// file owns the two collars' sleeve, both flanges and their screws.
//
//     End Arm Hub (#420-001)   the datum end. The L3 Hub Collar (#420-005): its flange flush on the hub's
//                              front face, screwed to it; the tube bottoms on the counterbore's floor
//     Diff Body A (#730-001)   the adjusting end. The L3 Body A Collar (#730-007): its flange closed over
//                              the tube's end, and set off Body A's step face by four adjusters (BODY A'S
//                              FLANGE)
//
// USE. `include` after ../joints.scad (no BOSL2). Each end places the collar in the tube's frame, the hub
// with l3c_collar_frame(), Body A with l3c_a_frame(), and cuts its own part with l3c_hub_cut() or
// l3c_a_cut().
//
// FRAMES. The tube's: the origin on its axis at its nominal end, +X along the axis into the lap (toward
// the spigot's tip), +Z up in the robot, +Y to complete the frame. The collar's, joints.scad's: the tube
// on +Z, z = 0 the flange's back face, the slit and the ears on +Y (up in the robot); l3c_collar_frame(x0)
// stands it in the tube's frame with its back face at x0.
//
// THE SLEEVE. tube_collar.scad's wall, slit and clamp screws, L3C_SLEEVE long past the flange (the L2
// Elbow Collar's grip, 410-008 SLEEVE_L), on C-505's section at FIT_PRESS. C-505's corners are not
// catalogued; C-504's assumed radius is taken. The clamp closes the tube on the spigot under it.
//
// THE HUB'S FLANGE (#420-005). tube_collar.scad's thickness. Beside the tube the stage-2 strands leave the
// hub's channels 13.05 off the axis at the front face (420-001 asserts its half-width against them), and
// under it the hub's bottom face stands 1.5 below the tube, so the flange is a narrow plate, the bore's
// wall all round, carried up over the tube to take its two M2 x 16 screws (C-602). Each stands beside
// the ears, its head HEAD_CLEAR off their sides and over the clamp screws' heads, so that its key's leg
// passes over them, and runs into an M2 nut the hub traps L3C_HUB_NUT behind its face (420-001 § CLAMP).
//
// BODY A'S FLANGE (#730-007). Three layers, back to front, each L3C_A_WALL thick but the middle one:
//
//     back wall    closed over the tube's end round an opening the tube's own bore, which Body A's
//                  spigot runs through: the tube's end bears on it, so the belts' pull reaches the tube
//                  in bearing and the clamp only keeps the collar on the tube
//     pockets      one per adjuster, the screw's head and FIT_SLIP, open to the flange's side
//     front wall   over the heads, each with its screw's clearance hole for the key
//
// Its back face stands l3c_gap() off Body A's step face. Four adjusters (A) at x +/-L3C_ADJ[0], y each of
// L3C_ADJ[1], one beside each corner of the tube: each an L3C_ADJ_SCREW socket head cap screw, its head
// held in its pocket both ways, its shank out through a slot in the back wall, across the gap, and into
// an M2 nut Body A traps L3C_ADJ_NUT behind its step face (l3c_a_cut()). Turning a screw moves Body A
// either way and holds it there; the belts' pull sets each head on the front wall. The four stand round
// the tube, so they hold Body A square to it as well as at its span. A screw goes into its pocket from
// the side, before the collar goes on the tube, and is then held in by its thread in Body A's nut.
//
// THE SPAN. SpanGauge_L3 sets the nominal span, with the collar on the tube's end and the gap l3c_gap(0),
// the four screws set alike. They then move Body A L3C_TRAVEL either way: in, to fit the belts; out, to
// tension them, each a turn at a time (specs/008.9). The clamp is never let go: Body A slides on the
// spigot inside the tube, which the clamp closes on, by the spigot's slip clearance.

use <200-ArmBody/tube_collar.scad>   // L2's collar: its wall, slit, clamp screws and flange
L3C_TUBE       = [20.070, 22.000];   // C-505: ID, OD (007.1)
L3C_SECTION    = [L3C_TUBE[1], tube_collar_tube()[1]];   // its outside, and its corners' radius (C-504's, assumed)
L3C_SPIGOT_TIP = 26.000;             // each spigot's tip, past the tube's nominal end: the lap
L3C_SLEEVE     = 20.000;             // each collar's sleeve, past its flange (the clamp's grip)
L3C_BOLTS      = 2;                  // M3 x 10 clamp screws across the ears
L3C_SCREW      = ["M2", 16];         // the hub flange's screws (C-602)
L3C_ROUND      = 1.500;              // the flanges' corners
L3C_HUB_W      = 12.500;             // the hub's flange's half-width (420-001 asserts the strands clear it)
L3C_HUB_NUT    = 6.000;              // each hub screw's nut's bearing face, behind the hub's front face
L3C_A_WALL     = 1.600;              // Body A's flange's back and front walls
L3C_GAP        = 4.000;              // Body A's flange's back face off its step face, at the nominal span
L3C_TRAVEL     = 2.000;              // the span's adjustment either way about the gauged one
L3C_ADJ        = [15.000, [-7.000, 9.000]];   // A: the adjusters' |x|, and their y below and above the tube
L3C_ADJ_SCREW  = ["M2", 12];         // A: the adjusters (C-601)
L3C_ADJ_NUT    = 1.200;              // A: the wall in front of each adjuster's nut in Body A

// The collar in the tube's frame, its back face at x0; Body A's, the tube's end on its back wall, with the
// span `offset` past its nominal.
module l3c_collar_frame(x0 = 0) translate([x0, 0, 0]) multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
    children();
module l3c_a_frame(offset = 0) l3c_collar_frame(offset - L3C_A_WALL) children();

// The sleeve: its outside half-width, the ears' half-width and their screws' axis y, and a collar's length.
function l3c_hw()         = L3C_TUBE[1] / 2;
function l3c_bore_hw()    = l3c_hw() + FIT_PRESS;
function l3c_sleeve_hw()  = flanged_tube_clamp_sleeve_half(L3C_SECTION, tube_collar_wall());
function l3c_ear_hw()     = tube_collar_gap() / 2 + clamp_ear_t("M3");
function l3c_ear_top()    = flanged_tube_clamp_ear_y(L3C_SECTION, tube_collar_wall()) + clamp_ear_bolt_y("M3");
function l3c_len(t)       = t + L3C_SLEEVE;
function l3c_head_r()     = fastener_head_d(L3C_SCREW[0]) / 2;
function l3c_clear_r()    = fastener_clear_d(L3C_SCREW[0]) / 2;
// The hub's flange: its thickness, its two screws, and its top edge.
function l3c_hub_t()      = tube_collar_flange_t();
function l3c_hub_holes()  = let(x = l3c_ear_hw() + l3c_head_r() + tube_collar_head_clear(),
                                y = flanged_tube_clamp_ear_y(L3C_SECTION, tube_collar_wall()) + fastener_head_d("M3") / 2
                                    + tube_collar_head_clear() + l3c_head_r()) [[-x, y], [x, y]];
function l3c_hub_top()    = l3c_hub_holes()[0].y + l3c_clear_r() + JOINT_MIN_WALL;
function l3c_hub_len()    = l3c_len(l3c_hub_t());
// Body A's flange: an adjuster's pocket [across, along z]; the flange's thickness, and its half-width, a wall
// past the wider of the pocket and the nut's trap in Body A, whose bosses the flange's sides set; the four
// adjusters; the gap to Body A's step face with the span `offset` past its nominal; what C-505 is cut short
// of stop to stop (the back wall and the gap); and the collar's length.
function l3c_pocket()     = let(s = L3C_ADJ_SCREW[0]) [fastener_head_d(s) + 2 * FIT_SLIP, fastener_head_h(s) + FIT_SLIP];
function l3c_a_t()        = 2 * L3C_A_WALL + l3c_pocket()[1];
function l3c_a_hw()       = L3C_ADJ[0] + max(l3c_pocket()[0], nut_trap_af(L3C_ADJ_SCREW[0])) / 2 + JOINT_MIN_WALL;
function l3c_adj()        = [for (y = L3C_ADJ[1]) for (s = [-1, 1]) [s * L3C_ADJ[0], y]];
function l3c_gap(offset = 0) = L3C_GAP + offset;
function l3c_allow()      = L3C_A_WALL + l3c_gap(0);
function l3c_a_len()      = l3c_len(l3c_a_t());
// Body A's step face, in the collar's frame at the nominal span; an adjuster's head's underside, its top
// on the front wall; how far its tip reaches past Body A's face across a gap g; its hole's depth in Body A,
// a running gap past the tip at the narrowest gap; and the flange's lowest edge and the top of the band
// round the upper adjusters.
function l3c_a_face_z()   = -l3c_gap(0);
function l3c_adj_head_z() = L3C_A_WALL + l3c_pocket()[1] - fastener_head_h(L3C_ADJ_SCREW[0]);
function l3c_adj_reach(g) = L3C_ADJ_SCREW[1] - l3c_adj_head_z() - g;
function l3c_a_hole_depth() = l3c_adj_reach(l3c_gap(-L3C_TRAVEL)) + FIT_RUN;
function l3c_a_low()      = min(-l3c_sleeve_hw(), L3C_ADJ[1][0] - l3c_pocket()[0] / 2 - JOINT_MIN_WALL);
function l3c_a_high_pad() = L3C_ADJ[1][1] + l3c_pocket()[0] / 2 + JOINT_MIN_WALL;

module l3c_walls() let(s = L3C_ADJ_SCREW[0], p = l3c_pocket(), g0 = l3c_gap(-L3C_TRAVEL), g1 = l3c_gap(L3C_TRAVEL)) {
    // the hub's flange: its holes inside it, and its wall round the bore
    assert(L3C_HUB_W - abs(l3c_hub_holes()[0].x) - l3c_clear_r() >= JOINT_MIN_WALL, "the hub flange's side wall at its screw is under 1");
    assert(L3C_HUB_W - l3c_bore_hw() >= JOINT_MIN_WALL, "the hub flange's wall beside the bore is under 1");
    assert(L3C_SCREW[1] >= l3c_hub_t() + L3C_HUB_NUT + fastener_nut_h(L3C_SCREW[0]) + fastener_pitch(L3C_SCREW[0]),
           str("an ", L3C_SCREW[0], " x ", L3C_SCREW[1], " does not reach a thread through the hub's nut"));
    // Body A's: its walls, the narrowest gap, a pocket's wall to the bore, the key's way past the sleeve
    assert(L3C_A_WALL >= 1.5 * JOINT_MIN_WALL, "Body A's flange's walls, which carry the belts' pull, are under 1.5");
    assert(g0 >= JOINT_MIN_WALL, str("the narrowest gap is ", g0));
    assert(L3C_ADJ[0] - p[0] / 2 - l3c_bore_hw() >= JOINT_MIN_WALL, "an adjuster's pocket is under 1 off the bore");
    assert(L3C_ADJ[0] - fastener_clear_d(s) / 2 - l3c_sleeve_hw() >= FIT_RUN, "an adjuster's key does not pass the sleeve");
    // each adjuster reaches a thread through its nut at the widest gap
    assert(l3c_adj_reach(g1) >= L3C_ADJ_NUT + fastener_nut_h(s) + fastener_pitch(s),
           str("an ", s, " x ", L3C_ADJ_SCREW[1], " adjuster does not reach through its nut at the widest gap"));
    assert(L3C_ADJ_NUT >= JOINT_MIN_WALL, "the wall in front of an adjuster's nut is under 1");
}

// The flanges' outlines, in the collar's frame. The hub's: a rounded plate, the bore's wall wide, from under
// the bore up over its screws. Body A's: the sleeve's outline and a band across it round the adjusters.
module l3c_hub_flange_2d() let(w = L3C_HUB_W, r = L3C_ROUND)
    offset(r = r) offset(delta = -r) translate([-w, -w]) square([2 * w, l3c_hub_top() + w]);
module l3c_a_flange_2d() let(w = l3c_a_hw(), r = L3C_ROUND, y0 = l3c_a_low()) offset(r = -1) offset(delta = 1) {
    offset(r = tube_collar_wall()) clamp_section_2d(L3C_SECTION, FIT_PRESS);
    offset(r = r) offset(delta = -r) translate([-w, y0]) square([2 * w, l3c_a_high_pad() - y0]);
}
// The tube's bore: the back wall's opening.
module l3c_tube_bore_2d() offset(r = -(L3C_TUBE[1] - L3C_TUBE[0]) / 2) clamp_section_2d(L3C_SECTION, 0);

// The collars, in the collar's frame.
module l3_hub_collar()
    flanged_tube_clamp(L3C_SECTION, l3c_hub_len(), tube_collar_wall(), tube_collar_gap(), "M3", L3C_BOLTS, l3c_hub_t(),
                       l3c_hub_holes(), L3C_SCREW[0], FIT_PRESS, slit_y = 40) l3c_hub_flange_2d();
module l3_body_a_collar() let(s = L3C_ADJ_SCREW[0], p = l3c_pocket(), w = L3C_A_WALL, t = l3c_a_t(), e = JOINT_EPS) difference() {
    union() {
        flanged_tube_clamp(L3C_SECTION, l3c_a_len(), tube_collar_wall(), tube_collar_gap(), "M3", L3C_BOLTS, t,
                           [], s, FIT_PRESS, slit_y = 40) l3c_a_flange_2d();
        // the back wall over the tube's end
        joint_prism(0, w) difference() { clamp_section_2d(L3C_SECTION, FIT_PRESS + JOINT_LAP); l3c_tube_bore_2d(); }
    }
    translate([-tube_collar_gap() / 2, 0, -e]) cube([tube_collar_gap(), 40, w + 2 * e]);
    // A: each pocket and its shank's slot, out to the flange's side, and the key's hole through the front wall
    for (h = l3c_adj()) translate([h.x, h.y, 0]) mirror([h.x < 0 ? 1 : 0, 0, 0]) {
        joint_prism(w, w + p[1]) hull() { circle(d = p[0]); translate([l3c_a_hw(), 0]) circle(d = p[0]); }
        joint_prism(-e, w + JOINT_LAP) hull() { circle(d = fastener_clear_d(s)); translate([l3c_a_hw(), 0]) circle(d = fastener_clear_d(s)); }
        joint_prism(w + p[1] - JOINT_LAP, t + e) circle(d = fastener_clear_d(s));
    }
}

// The cuts in the parts the collars stand on, in the collar's frame.
//   l3c_hub_cut(slot): each hub screw's clearance hole, from the front face past its tip, and its nut's trap
//     L3C_HUB_NUT behind it, a side slot running outward along x to |x| slot.
//   l3c_a_cut(top, split): at Body A's step face (l3c_a_face_z()), each adjuster's clearance hole past its tip
//     at the narrowest gap, and its nut's trap L3C_ADJ_NUT behind the face, its slot running toward -y (up in
//     Body A's frame), its flats on the slot's sides. Body A splits at y = split: an adjuster past it, in the
//     lower plate, has its trap's slot and its hole open to the split, so its nut goes in from the split
//     face and the plate comes away square to the screw, leaving the nut on it; the others' slots open on
//     Body A's top face, at y = top. Each trap keeps its closed end and its flats, which stop the nut turning.
module l3c_hub_cut(slot) let(s = L3C_SCREW[0]) for (h = l3c_hub_holes()) translate([h.x, h.y, 0]) {
    bolt_hole(s, L3C_SCREW[1] - l3c_hub_t() + 1, head = "none");
    mirror([sign(h.x) < 0 ? 1 : 0, 0, 0]) translate([0, 0, -L3C_HUB_NUT]) nut_trap(s, side_slot = slot - abs(h.x) + JOINT_EPS);
}
module l3c_a_cut(top, split) let(s = L3C_ADJ_SCREW[0]) for (h = l3c_adj()) translate([h.x, h.y, l3c_a_face_z()])
    let(plate = h.y > split, open = h.y - (plate ? split : top) + JOINT_EPS) {
    bolt_hole(s, l3c_a_hole_depth(), head = "none");
    if (plate) joint_prism(-l3c_a_hole_depth() - JOINT_EPS, JOINT_EPS)
        translate([-fastener_clear_d(s) / 2, -open]) square([fastener_clear_d(s), open]);
    translate([0, 0, -L3C_ADJ_NUT]) rotate(-90) nut_trap(s, side_slot = open);
}

// For the assemblies, in the collar's frame. The hub collar's: its clamp screws and nuts, and its two
// screws with their nuts in the hub. Body A's, the span `offset` past its nominal, its back face at z = 0
// and Body A's face l3c_gap(offset) behind it: the clamp screws and nuts, and each adjuster, its head on
// the front wall, and its nut on the wall in front of it.
module l3c_hub_hardware()
    flanged_tube_clamp_hardware(L3C_SECTION, l3c_hub_len(), tube_collar_wall(), tube_collar_gap(), "M3", L3C_BOLTS, l3c_hub_t(),
                                l3c_hub_holes(), L3C_SCREW[0], FIT_PRESS, hole_l = L3C_SCREW[1], clamp_l = tube_collar_clamp_l(),
                                nut_z = -L3C_HUB_NUT, nut_turn = 0);
module l3c_a_hardware(offset = 0) let(s = L3C_ADJ_SCREW[0], g = l3c_gap(offset)) {
    flanged_tube_clamp_hardware(L3C_SECTION, l3c_a_len(), tube_collar_wall(), tube_collar_gap(), "M3", L3C_BOLTS, l3c_a_t(),
                                [], s, FIT_PRESS, clamp_l = tube_collar_clamp_l());
    for (h = l3c_adj()) translate([h.x, h.y, 0]) {
        translate([0, 0, l3c_adj_head_z()]) screw(s, L3C_ADJ_SCREW[1]);
        translate([0, 0, -g - L3C_ADJ_NUT]) mirror([0, 0, 1]) rotate(90) nut(s);
    }
}
