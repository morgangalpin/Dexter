// tube_collar.scad — the flanged split clamp collar that holds a square C-504 tube end at the Arm Body
// (CR-3A21, specs/004.1 rows 9 and 11). #200-007 (L2) and #200-008 (the Ex Gear spacer) are this collar at
// two lengths; this file owns the construction and every dimension they share.
//
// THE JOINT. The tube bottoms on the socket's floor, the frozen datum (specs/004.1 § Joint policy). The
// collar slides on the tube, its flange on the box's front face, and is held to the box by four M2 socket
// head screws through the box's existing M1 tie holes into M2 nuts in its N2 traps
// (200-001_ArmBody.scad). Its sleeve is slit on top; two M3 screws across the slit, through clamp ears,
// close it on the tube. Undoing the two M3 screws frees the tube; the flange stays on the box.
//
// FRAME, joints.scad's: the tube on +Z, z = 0 the flange's back face (on the box's front face), the
// sleeve out to z = len, the slit and the clamp ears on +Y. On the Arm Body the collar's +Y is the
// part's +Z (up) at either socket, its z the socket's outward ±Y.
//
// CONSTRUCTION. The flange: the box's front face outline (the box's half-width, between its two cones,
// inset FLANGE_INSET), FLANGE_T thick, with the four M2 clearance holes. The sleeve: joints.scad's
// clamp_sleeve() on the tube's square section at FIT_PRESS, from the flange's front face to len, so the
// clamp screws stand clear of the flange. The slit is carried on through the flange, which makes the
// flange a C hinged below the bore; its M2 holes at FIT_SLIP let it close with the sleeve. The bore runs
// through both.
//
// SIZES. The sleeve's wall (WALL) is set by the M2 screws' heads: at 1.6 each head stands HEAD_CLEAR
// off the sleeve's corner (asserted). The flange's walls round the M2 holes are asserted at
// JOINT_MIN_WALL. The tube's corner radius is not catalogued (007.1 § C-504); 1.0 is assumed, and a
// tube with larger corners clamps on its flats all the same.
//
// PRINT. Flange face down; the sleeve and ears stand up from it, the M3 holes across the ears print
// as horizontal bridges.

include <../joints.scad>

/* [Hidden] */
C504          = [28.750, 1.000];      // the tube: side, assumed corner radius
WALL          = 1.600;                // the sleeve's wall round the bore
GAP           = 1.000;                // the slit
BOLTS         = 2;                    // M3 screws across the slit
FLANGE_T      = 3.000;
FLANGE_INSET  = 0.300;                // the flange's edge inside the box face's
FLANGE_ROUND  = 1.500;                // its corners
// The box face the flange stands on, in the Arm Body's frame (200-001_ArmBody.scad BOX, BOX_CONE,
// SOCKET, TIE, NUT): its half-width, its y, the two cones about J2, the socket's centre height and
// floor, the M1 tie holes' x and z, and the N2 traps' outer end.
BOX_HALF      = 20.000;
BOX_FACE      = 48.533;
BOX_CONE      = [43.533, 99.033];
SOCKET_Z      = 27.750;
SOCKET_FLOOR  = 37.516;               // the tube's length datum
TIE           = [17.250, [11.121, 44.379]];
NUT_END       = 35.533;
TIE_SCREW     = "M2";
TIE_SCREW_L   = 20;                   // M2 x 20: through the flange and the box to the N2 nut
CLAMP_SCREW_L = 10;                   // M3 x 10 across the ears

// The collar's frame in the Arm Body's: s = 1 at the +Y socket, -1 at the -Y; the collar's +Y on the
// part's +Z. The socket's floor is at z = tube_collar_floor_z() in it.
module tube_collar_frame(s) multmatrix([[-s, 0, 0, 0], [0, 0, s, s * BOX_FACE], [0, 1, 0, SOCKET_Z], [0, 0, 0, 1]]) children();
function tube_collar_floor_z() = SOCKET_FLOOR - BOX_FACE;
function tube_collar_tube()    = C504;
// For the span gauges (950-Tooling/SpanGauge_*.scad): the box face's distance from J2, the flange's
// thickness and half-width, and the sleeve's outside half-width.
function tube_collar_box_face()     = BOX_FACE;
function tube_collar_flange_t()     = FLANGE_T;
function tube_collar_flange_half_w() = flange_half_w();
function tube_collar_sleeve_half()  = collar_bore_half() + WALL;

// The M2 holes in this frame, and the flange's half-height at x (the box face's cones, less the inset).
function tie_holes() = [for (x = [-TIE[0], TIE[0]], z = TIE[1]) [x, z - SOCKET_Z]];
function flange_half_h(x) = (BOX_CONE[1] - SOCKET_Z) - norm([BOX_FACE, x]) - FLANGE_INSET;
function flange_half_w() = BOX_HALF - FLANGE_INSET;
function collar_bore_half() = C504[0] / 2 + FIT_PRESS;
function head_clear() =
    let(c = collar_bore_half() + WALL - (C504[1] + FIT_PRESS + WALL), h = tie_holes()[3])
    norm(h - [c, c]) - (C504[1] + FIT_PRESS + WALL) - fastener_head_d(TIE_SCREW) / 2;

assert(abs((BOX_CONE[0] + SOCKET_Z) - (BOX_CONE[1] - SOCKET_Z)) < 1e-9,
       "the socket is not centred between the box face's cones, so the flange is not symmetric");
assert(head_clear() >= 0.3, str("an M2 head stands ", head_clear(), " off the sleeve"));
let (r = fastener_clear_d(TIE_SCREW) / 2, h = tie_holes()[3]) {
    assert(flange_half_w() - h.x - r >= JOINT_MIN_WALL, "the flange's side wall at an M2 hole is under 1");
    assert(flange_half_h(h.x + r) - h.y - r >= JOINT_MIN_WALL, "the flange's edge over an M2 hole is under 1");
}

module flange_2d() let(w = flange_half_w(), n = 40)
    offset(r = FLANGE_ROUND) offset(delta = -FLANGE_ROUND)
        polygon(concat([for (i = [0 : n]) let(x = -w + 2 * w * i / n) [x, -flange_half_h(x)]],
                       [for (i = [n : -1 : 0]) let(x = -w + 2 * w * i / n) [x, flange_half_h(x)]]));

module sleeve(len, part) translate([0, 0, FLANGE_T - JOINT_LAP])
    clamp_sleeve(C504, len - FLANGE_T + JOINT_LAP, WALL, GAP, "M3", BOLTS, part, FIT_PRESS);

// The collar, len long overall.
module tube_collar(len) {
    assert(len - FLANGE_T >= 2 * fastener_head_d("M3"), "the sleeve is too short for its two clamp screws");
    difference() {
        union() {
            joint_prism(0, FLANGE_T) flange_2d();
            sleeve(len, "body");
        }
        sleeve(len, "cut");
        joint_prism(-JOINT_EPS, FLANGE_T + JOINT_EPS) clamp_section_2d(C504, FIT_PRESS);
        translate([-GAP / 2, 0, -JOINT_EPS]) cube([GAP, 40, FLANGE_T + 2 * JOINT_EPS]);
        for (h = tie_holes()) translate([h.x, h.y, FLANGE_T]) bolt_hole(TIE_SCREW, FLANGE_T);
    }
}

// The collar's screws and nuts, for an assembly's clash check: the four M2 screws on the flange, their
// nuts on the N2 traps' outer ends, turned so the hex's corners lie on ±Y as the traps' do; and the two
// M3 screws and nuts across the ears.
module tube_collar_hardware(len) {
    assert(TIE_SCREW_L >= FLANGE_T + BOX_FACE - NUT_END + fastener_nut_h(TIE_SCREW),
           str("an ", TIE_SCREW, " x ", TIE_SCREW_L, " does not reach through its N2 nut"));
    for (h = tie_holes()) translate([h.x, h.y, 0]) {
        translate([0, 0, FLANGE_T]) screw(TIE_SCREW, TIE_SCREW_L);
        translate([0, 0, NUT_END - BOX_FACE]) mirror([0, 0, 1]) rotate(90) nut(TIE_SCREW);
    }
    let(y0 = clamp_section_y(C504) + FIT_PRESS + WALL - JOINT_MIN_WALL, x = GAP / 2 + clamp_ear_t("M3"),
        y = y0 + clamp_ear_bolt_y("M3"), l = len - FLANGE_T + JOINT_LAP)
        for (z = clamp_ear_zs(l, BOLTS)) translate([x, y, FLANGE_T - JOINT_LAP + z]) rotate([0, 90, 0]) rotate(90)
            bolted_joint_hardware("M3", 2 * x - nut_trap_depth("M3"), CLAMP_SCREW_L);
}

echo(tube_collar_head_clear = head_clear());
