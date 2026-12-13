// 800-Harness assembly — placement model of the board stack on the L2 tube.
// Places the Motor Control Board (C-702) and the MicroZed (C-701) on their two PCB Brackets (#800-006)
// and four PCB Spacers (#800-007), and the Fan Bracket (#800-005) with its C-716 fan and four C-619
// screws on the board on its two C-609 screws, so that ../robot_assembly.scad can set the stack on the arm and check it against
// the L2 tube, the belts and the collars. The rest of the harness (the plugs, the shrouds, the wire
// entries) is not placed here.
//
// FRAME. The L2 tube's, at the Arm Body joint: the tube's axis on +Z, z = 0 on the Arm Body's box face
// (the face the L2 Tube Collar's flange sits on, ../200-ArmBody/tube_collar.scad), z running up the
// tube away from J2; the board on +X, the side of the tube the collar's clamp ears face. This is the
// PCB Bracket's own frame (800-006_PCBBracket.scad), stood bracket_at() up the tube.
// ../robot_assembly.scad carries it onto the arm through the collar's frame.
//
// THE BOARD, read from its gerbers (../../Motor PCB/; specs/005 § Boards), in inches in the drill
// file's frame (09051-00135-02_NCD.lst). The eight Ø0.125 holes (tool T11) stand in two columns at
// u 1.150 and 3.100, 1.95 apart, and four rows at v 1.153, 2.649, 6.349 and 7.325. The outline is layer
// 1's 0.010 line, u 0.650 .. 3.600 and v 1.000 .. 7.500, registered to the drill frame by the three
// Ø0.1 holes (T10) its pads flash on. The six A4983 drivers' thermal pads stand at u 1.780 and 2.470,
// v 1.470 .. 2.332, and the 2 × 100 pads of J9 and J18, the MicroZed's carrier headers, at v 3.728 ..
// 5.272, centred on v 4.500. The board's thickness is not in the gerbers: BOARD_T is the usual 1.6.
//
// THE MICROZED, 4.00 × 2.25 in (Avnet's MicroZed hardware guide; C-701 gives no size), its four
// mounting holes 0.15 in from its edges, so that they meet the board's rows at v 2.649 and 6.349 and
// its headers' centre at v 4.500: it spans u 1.000 .. 3.250 and v 2.499 .. 6.499. Drawn as its board,
// 1.6 thick; its connectors are not drawn (NOT DRAWN).
//
// PLACEMENT, each part by a feature it carries (specs/008.10 steps 4 to 8):
//
//   - The bottom PCB Bracket's near face bracket_at() up the tube from the Arm Body joint, where
//     SpanGauge_L2's tab stops it (step 7); its H1 bolt holes on the board's row v 2.649. Step 7's
//     place centres the board on the tube's exposed span (l2_exposed()), which is asserted below.
//   - The board's driver end toward J2 (DRIVERS_TO_J2), as step 7 states.
//   - The board's back on both brackets' +X faces (bracket_end()), its holes' columns on their H1
//     holes, so the top bracket's H1 holes are on the row v 6.349, 3.700 in up the tube (step 8).
//   - The four spacers on the board's top face at the rows v 2.649 and 6.349, and the MicroZed on
//     them; an M3 × 20 bolt down through each, its head on the MicroZed, into the bracket's H1 pilot
//     (step 4).
//   - The Fan Bracket's bosses (fan_bracket_boss_top()) on the board's top face, its H1 holes on the
//     board's bottom row, v 1.153, the fan's centre up the board from them, toward the MicroZed: the
//     fan stands over the drivers' lower rows, and the plate ends 2.1 short of the MicroZed's edge
//     (specs/007.1 C-716, the moved-back position). The fan and its screws are where
//     800-005_FanBracket.scad draws them (layer "fan", "screws"; step 5).
//   - The Fan Bracket's two M3 × 10 socket head screws (C-609) up through the board's bottom-row
//     holes, their heads on the board's back, their threads in the bracket's H1 pilots, which they
//     tap (step 6). Each engages the pilot fan_screw_engagement() deep, asserted short of the
//     pilot's far end (fan_bracket_hole_end()), so its tip stays inside the bracket.
//
// NOT DRAWN. The board's and the MicroZed's components and connectors; the PCB Brackets' M3 × 5 set
// screws and nuts (800-006_PCBBracket.scad's K1, K2), inside each bracket's -y arm.
//
// GEOMETRY. The printed parts are the binary mesh cache `render.rs 800-Harness --meshes` builds in
// out/asm/ (revised), so run it first. The boards are slabs at their outlines; the bolts are
// ../joints.scad's hardware solids, their threads at the H1 pilot's diameter, as the pilot is drawn.

include <../joints.scad>
use <800-005_FanBracket.scad>
use <800-006_PCBBracket.scad>
use <800-007_PCBSpacer.scad>
use <../950-Tooling/SpanGauge_L2.scad>

/* [View] */
// "all", or one name from PARTS for per-part export
part = "all";

/* [Hidden] */
$fn = 96;
IN = 25.4;

BOARD_U    = [0.650, 3.600];                    // C-702 outline, in (THE BOARD)
BOARD_V    = [1.000, 7.500];
BOARD_COLS = [1.150, 3.100];                    // its Ø0.125 holes' columns and rows
BOARD_ROWS = [1.153, 2.649, 6.349, 7.325];
BOARD_T    = 1.6;
HOLE_IN    = 0.125;                             // the board's holes, and the MicroZed's taken the same
ZED_U      = [1.000, 3.250];                    // C-701 (THE MICROZED)
ZED_V      = [2.499, 6.499];
ZED_T      = 1.6;
BOLT_L     = 20;                                // the M3 × 20 bolts (step 4)
FAN_SCREW_L = 10;                               // the Fan Bracket's M3 × 10 screws, C-609 (step 6)
FAN_ROW    = BOARD_ROWS[0];                     // the Fan Bracket's row
BRACKET_ROWS = [BOARD_ROWS[1], BOARD_ROWS[2]];  // the PCB Brackets', bottom and top
DRIVERS_TO_J2 = true;                           // the board's driver end toward J2 (specs/008.10 step 7)

// The board's (u, v) in this frame's (y, z), and its top face's x. The bottom bracket takes the
// brackets' row nearer the board's J2 end.
function u_y(u) = (u - (BOARD_COLS[0] + BOARD_COLS[1]) / 2) * IN;
function v_z(v) = let(s = DRIVERS_TO_J2 ? 1 : -1, bottom = BRACKET_ROWS[DRIVERS_TO_J2 ? 0 : 1])
    bracket_at() + bracket_hole()[1] + s * (v - bottom) * IN;
BACK = bracket_end();
TOP  = BACK + BOARD_T;
ZED  = TOP + pcb_spacer_h();

assert(abs(u_y(BOARD_COLS[1]) - bracket_hole()[0]) < 0.05,
       "the PCB Bracket's H1 holes are not on the board's hole columns");
// The board's middle, and its offset from the exposed span's, along the tube.
function board_mid_z() = (v_z(BOARD_V[0]) + v_z(BOARD_V[1])) / 2;
function board_off_mid() = board_mid_z() - (l2_exposed()[0] + l2_exposed()[1]) / 2;
assert(abs(board_off_mid()) <= 0.5,
       str("the board's middle stands ", board_off_mid(), " off the L2 tube's exposed span's"));

// A board at its (u, v) outline, from x0 up t, less its Ø0.125 holes at the rows given.
module slab_uv(u, v, x0, t, rows) let(z = [v_z(v[0]), v_z(v[1])]) difference() {
    translate([x0, u_y(u[0]), min(z)]) cube([t, u_y(u[1]) - u_y(u[0]), abs(z[1] - z[0])]);
    for (r = rows, c = BOARD_COLS) translate([x0 - 1, u_y(c), v_z(r)]) rotate([0, 90, 0])
        cylinder(d = HOLE_IN * IN, h = t + 2, $fn = 48);
}

// At each hole on the brackets' rows, on the board's top face, its axis along +x.
module at_bolts() for (v = BRACKET_ROWS, u = BOARD_COLS)
    translate([TOP, u_y(u), v_z(v)]) rotate([0, 90, 0]) children();

// The Fan Bracket's frame: its bosses' top on the board's top face, its bracket z down onto the board
// (-x), its H1 holes on the fan row's two holes, and its y, toward the fan's centre, up the board.
FB_X = (fan_bracket_holes()[0].x + fan_bracket_holes()[1].x) / 2;
module fan_bracket_frame() let(s = DRIVERS_TO_J2 ? 1 : -1)
    multmatrix([[0, 0, -1, TOP + fan_bracket_boss_top()],
                [-s, 0, 0, s * FB_X],
                [0, s, 0, v_z(FAN_ROW) - s * fan_bracket_holes()[0].y],
                [0, 0, 0, 1]]) children();

// The Fan Bracket's screws, in its frame: each head seated on the board's back, its thread up the H1
// pilot; how deep the thread engages the pilot; and the heads' reach across the board (this frame's y).
function fan_screw_seat() = fan_bracket_boss_top() + BOARD_T;
function fan_screw_engagement() = FAN_SCREW_L - BOARD_T;
function fan_screw_reach() = abs(fan_bracket_holes()[1].x - fan_bracket_holes()[0].x) / 2
    + fastener_head_d("M3") / 2;
assert(fan_screw_seat() - FAN_SCREW_L > fan_bracket_hole_end(),
       "the Fan Bracket's screws run out past its H1 pilots' far end");

// --- Parts ------------------------------------------------------------------
module printed(id) import(str("out/asm/", id, ".stl"), convexity = 10);

module board()    color("#2e6b3a") slab_uv(BOARD_U, BOARD_V, BACK, BOARD_T, BOARD_ROWS);
module microzed() color("#1f3b5a") slab_uv(ZED_U, ZED_V, ZED, ZED_T, BRACKET_ROWS);
// Bracket i, 0 the bottom one, at the brackets' row i up the tube.
module pcb_bracket(i) color("#d4ad6b")
    translate([0, 0, bracket_at() + i * abs(BRACKET_ROWS[1] - BRACKET_ROWS[0]) * IN]) printed("800-006");
module spacers()  color("#e0a458") at_bolts() printed("800-007");
module board_bolts() color("#8a8f94") at_bolts() translate([0, 0, ZED + ZED_T - TOP])
    screw("M3", BOLT_L, "socket", tapped = true);
module fan_bracket() color("#d99a45") fan_bracket_frame() printed("800-005");
module fan()        color("#444a52") fan_bracket_frame() fan_in_place();
module fan_screws() color("#c8ccd0") fan_bracket_frame() screws_in_place("revised");
module fan_bracket_screws() color("#8a8f94") fan_bracket_frame()
    for (h = fan_bracket_holes()) translate([h.x, h.y, fan_screw_seat()])
        screw("M3", FAN_SCREW_L, "socket", tapped = true);

PARTS = ["board", "microzed", "pcb_bracket_lower", "pcb_bracket_upper", "spacers", "board_bolts",
         "fan_bracket", "fan", "fan_screws", "fan_bracket_screws"];

module draw(p) {
    if (p == "board")             board();
    if (p == "microzed")          microzed();
    if (p == "pcb_bracket_lower") pcb_bracket(0);
    if (p == "pcb_bracket_upper") pcb_bracket(1);
    if (p == "spacers")           spacers();
    if (p == "board_bolts")       board_bolts();
    if (p == "fan_bracket")       fan_bracket();
    if (p == "fan")               fan();
    if (p == "fan_screws")        fan_screws();
    if (p == "fan_bracket_screws") fan_bracket_screws();
}

// Entry points for ../robot_assembly.scad: the parts, and the PCB Brackets' and the Fan Bracket's
// screw heads' reach across the tube (y) and the board's back (x), which the J3 belts' links run past.
function harness_parts() = PARTS;
module harness_draw(p) draw(p);
function harness_bracket_half_w() = bracket_half_w();
function harness_fan_screw_reach() = fan_screw_reach();
function harness_board_back() = BACK;

for (p = PARTS) if (part == "all" || part == p) draw(p);

// Where the stack stands, mm in this frame: the board along the tube, the fan's span along it, and how
// far the bolts' tips stand past the brackets' H1 blocks' back faces.
echo(harness_board_z = [v_z(BOARD_V[0]), v_z(BOARD_V[1])]);
echo(harness_l2_exposed = l2_exposed());
echo(harness_board_off_mid = board_off_mid());
echo(harness_bracket_z = [for (v = BRACKET_ROWS) v_z(v) - bracket_hole()[1]]);   // in v order
echo(harness_fan_row_z = v_z(FAN_ROW));
echo(harness_board_x = [BACK, TOP], harness_zed_x = [ZED, ZED + ZED_T]);
echo(harness_bolt_tip_x = ZED + ZED_T - BOLT_L);
echo(harness_fan_screw_engagement = fan_screw_engagement());   // the Fan Bracket's screws, into the H1 pilot
echo(harness_fan_screw_tip_short = fan_screw_seat() - FAN_SCREW_L - fan_bracket_hole_end());
