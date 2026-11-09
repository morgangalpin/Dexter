// #730-004 Diff Cover — parametric source (CR-3A21). Half A, the -Y half; half B
// (730-004_DiffCover_B.scad) sets $half = "B" and includes this file.
//
// A two-piece shell over the differential's moving gears, screwed to Diff Body B
// (#730-002), so it turns with J4. Half B carries J5's reader: the four T-1
// packages of the Rotate code disk (#710-004), which #825 held before it was
// withdrawn. It replaces #825 and the HD design's cover and cap, which this
// repository never modelled (user's G1, review 2026-11-07). Its shape follows the
// user's sketches of 2026-11-09: a glove over the Diff Gear Axle and the Split
// Gear with its code disk, ending at mid-height on Body B's barrel.
//
//   config = "revised"  — the only configuration: "previous" had no cover.
//
// FRAME: the differential's, moved to its centre C (diff_assembly.scad,
// in_cover()): +Z the J4 axis up through Body B's barrel to the Diff Gear
// Axle, +X the J5 axis out along Body B's column to the tool, at J4 = 0. The
// split between the halves is the plane y = 0.
//
// WHAT IT MEETS. Body B, through body_b_cover_faces() (730-002) and the cover
// screws' sites (diff_params.scad, DIFF COVER SCREWS); the crowns, through
// diff_bevel.scad and 720-001's crown_zone(); the plate, through
// code_disk_plate() (710-004) and CODE_DISK_FACE; the Tool Interface's face,
// through SPLIT_BASE_Z.
//
//   D1  dome        about J4: the Diff Gear Axle's crown and back, and the rod's end
//                   (ROD_END_L past the back), each RUN off the inside, as a 2D offset
//                   of the axle's outline (AXLE_2D) revolved; its underside follows the
//                   crown's face cone down to Body B's barrel, and its foot is a band at
//                   SLIP round the barrel down to Z_BAND, mid-height on the barrel
//   H1  hood        from the dome to the code disk: in plan the dome's circle and the
//                   disk's width joined by tangents (PLAN), in elevation a straight top
//                   from the dome's roof to the disk's rim (SIDE), and rounded about J5
//                   at the disk's radius. It encloses the Split Gear and the plate, RUN
//                   off each, and is open underneath: its sides end over the Body B
//                   collar's cut edge (X_STEP .. X_FOOT) and then at the collar's foot
//                   (Z_FOOT), so the Split Gear's mesh with the shaft's crown, below,
//                   stays outside it
//   E1  end wall    the hood's +X end, RUN short of the Tool Interface's face, its bore
//                   RUN off the disk's hub
//   R1  reader      half B, about +Y: a fork over the plate's rim, the plate running in
//                   a gap RUN wide each side; two T-1 bores each side (READER). The +X
//                   emitters go in from the end face, the -X detectors from the half's
//                   inside, and the detectors' leads leave through a slot in the shell
//   P1  wire port   a notch in the band's foot at -X, over Body B's wire hole, so the
//                   leads can turn up out of it
//   S1, S2          per half, two radial M2 x 8 SHCS into M2 nuts slid into Body B's
//                   barrel (diff_params.scad, DIFF COVER SCREWS), each through a boss
//                   from the barrel out to the cover's skin, the head sunk in it
//
// No screw crosses the split and nothing clamps: each half is held by its own two
// screws, which draw its bosses onto the barrel (user, 2026-11-09).
//
// FITS (../print_fit.scad, through diff_params.scad):
//   - The band's bore and the bosses' ends stand SLIP off the barrel; the
//     halves stand SPLIT_GAP apart and never meet.
//   - Everything that turns inside it stands RUN off: the axle and the rod
//     (J4's other input), the Split Gear, the plate and the hub (J5), and the
//     shaft's crown (J4's input B) where the hood passes it.
//   - R1's bores take the T-1 bodies at the press class; the flange's
//     counterbore keeps its size and its flat keys the package (photo_shroud.scad).
//
// WALLS. COVER_WALL everywhere it is a skin; asserts below hold the bosses'
// counterbores at JOINT_MIN_WALL or more. Body B's side of each screw (the nut's
// trap in its barrel wall) is asserted by joints.scad's thread_lock_screw().
//
// PRINT. Each half stands on its end wall's outer face (x = END_X), the dome up.
// The hood's skins, its J5 roof and the dome's flat back then rise as walls, and
// the T-1 bores and the emitters' seats are vertical and round. What overhangs:
// the reader's -X prong over the plate's gap, 5.25 mm in from the shell; the
// band's crown at -X; and the dome's underside. Each takes tree supports inside
// the half, the prong's pulled out through the gap's open ends. The screw bosses'
// holes and counterbores run horizontal and bridge as drilled.

include <diff_bevel.scad>   // diff_params.scad, the fits and joints.scad with it
include <../800-Harness/photo_shroud.scad>
use <730-002_DiffBodyB.scad>
use <710-004_RotateCodeDisk.scad>
use <720-001_DiffGearShaft.scad>

assert(config == "revised", "#730-004 exists only in the revised configuration");

/* [Hidden] */
// Which half the file draws: A unless $half says B (joint-design, through-bolt
// and captured nut: the halves are an A/B pair drawn from one file).
function half() = is_undef($half) ? "A" : $half;

COVER_WALL = 1.6;
SPLIT_GAP  = 0.5;          // between the halves, which never touch
// Facets on every surface turned about J4 or J5: each stands within 0.005 of its circle, so a
// clearance drawn at RUN or SLIP comes out at it.
REV_FN     = 180;
assert(COVER_WALL >= JOINT_MIN_WALL, "the cover's skin is thinner than a printed wall may be");

// --- Body B, in this frame ---------------------------------------------------
// Body B's x runs down this frame's z; its column axis crosses at z = 0.
BB      = body_b_cover_faces();
function bz(bx) = BODY_B_COL_XY[0] - bx;
BAR_R   = BB[0];                                   // the barrel
BAR_TOP = bz(BB[1]);                               // where its cylinder ends, toward the axle
COLLAR  = [for (p = BB[2]) [p[0], bz(p[1])]];      // r 18 face, its foot, the cone's foot, r 24's foot, the rim
SEAT_Z  = COLLAR[0][1];                            // the r 18 face
SKIRT_Z = COLLAR[2][1];                            // the cone's foot
FLOOR_Z = COLLAR[5][1];                            // the rim's face on Diff Body A's side
FLAT_Y  = BB[3];
FLAT_X  = BB[4] - BODY_B_J4_YZ[1];                 // the face the flats rise to, along J5
CUT_ANG = 90 - BB[5];                              // the collar is cut away within this of +X
// The column's 45 deg toe cone, rho = TOE_C - x about J5 (730-002's TOE CLEARANCE).
TOE_C   = BEVEL_INNER[0] - RUN * sqrt(2);
BORE_R  = BAR_R + SLIP;

// --- D1, the dome: the Diff Gear Axle's outline and the rod's end --------------
// (r, z) about J4: the crown's toe and ring on its face cone, the heel cone up to
// the axle's flat back, and the rod standing ROD_END_L past it.
CROWN_R   = BEVEL_HEEL_TIP.x;                      // the ring, sharp: the envelope's outside
TIP_K     = -BEVEL_TIP[1];                         // a crown's face cone: r = TIP_K x d from C
TOE_D     = -BEVEL_INNER_TIP.y;                    // a crown's toe, d from C
AX_BACK   = BEVEL_APEX_AXLE;                       // the axle's flat back
AX_HEEL_R = bevel_r(BEVEL_HEEL, -AX_BACK);         // where its heel cone meets the back
ROD_TOP   = BEVEL_APEX_AXLE + ROD_END_L;
AXLE_2D = [[0, TOE_D], [BEVEL_INNER_TIP.x, TOE_D], [CROWN_R, -BEVEL_HEEL_TIP.y],
           [AX_HEEL_R, AX_BACK], [CF_ROD_D / 2, AX_BACK], [CF_ROD_D / 2, ROD_TOP], [0, ROD_TOP]];
// The dome's underside, RUN under the axle's face cone, as z at radius r: below it,
// out to the band's bore, the cavity takes in the axle's toe and Body B's top.
function face_z(r) = r / TIP_K - RUN * sqrt(1 + 1 / (TIP_K * TIP_K));
FACE_Z  = face_z(BORE_R);
assert(FACE_Z > BAR_TOP, "the axle's face cone comes down to the barrel's end");
DOME_R  = CROWN_R + RUN + COVER_WALL;              // the dome's outside, at the ring
Z_ROOF  = AX_BACK + RUN + COVER_WALL;              // its roof's outside, over the back
// The band's foot: halfway down the barrel, as the user's side sketch has it. The screws stand
// lower (under the front 6703's seat, diff_params.scad), so their bosses hang below it as lugs.
Z_BAND  = 4.5;

// --- The plate, the hub and the Tool Interface ---------------------------------
PLATE   = code_disk_plate();                       // r, thickness, open between r .. r
PLATE_X = BEVEL_APEX_SPLIT - CODE_DISK_FACE;       // its face on the collar, toward C
PLATE_X1 = PLATE_X + PLATE[1];                     // its face toward the tool
HUB_R   = code_disk_hub_r()[1];
TI_X    = BEVEL_APEX_SPLIT - SPLIT_BASE_Z;         // the Tool Interface's face
END_X   = TI_X - RUN;
SNOUT_IN = PLATE[0] + RUN;
SNOUT_R  = SNOUT_IN + COVER_WALL;
WALL_X0  = END_X - COVER_WALL;
TOP_COLLAR_R = 18.990;                             // 710-001's collar, between the heel and the plate

// --- R1, J5's reader (half B) -------------------------------------------------
// The beams' angles about J5 from +Y toward +Z, as #825 B's HD mesh has them
// (Reference/meshes/800-Harness/825_PhotointerrupterShroudRotate_B.stl).
READER_ANG = [-8.150, 7.560];
// The Tool Interface's lobes (assumed, specs/009 DC-22: not modelled) turn with J5
// out to TI_LOBE_R. The +X packages' legs leave their base straight toward the
// tool and must clear that sweep by RUN, so the beams stand out at READER_R.
TI_LOBE_R  = 23.650;
T1_LEAD    = [2.54, 0.50];                         // pitch, section
T1_STACK   = [4.1, 1.0, 4.0];                      // body run, flange, flange Ø
T1_SEAT    = fit_bore(T1_BODY_D, PRESS);
APERTURE   = [0.4, 0.5];                           // depth, width; radial, out to the open window
LEAD_RUN   = 2.0;                                  // the legs run straight this far before they bend
READER_R   = 24.500;
READER_IN  = READER_R - T1_SEAT / 2 - 1.45;
READER_SPAN = 20;                                  // the block, +- this about +Y
assert(sqrt(READER_R * READER_R + T1_LEAD[0] * T1_LEAD[0] / 4) - T1_LEAD[1] / 2 >= TI_LOBE_R + RUN,
       "the +X packages' legs run into the Tool Interface's sweep");
assert(READER_R + T1_SEAT / 2 <= SNOUT_IN, "a T-1 bore breaks out of the reader");
assert(READER_IN >= HUB_R + RUN, "the reader's inner face is inside the hub's running clearance");
assert(PLATE_X1 + RUN + T1_STACK[0] + T1_STACK[1] <= END_X,
       str("the +X packages need ", T1_STACK[0] + T1_STACK[1], " and have ", END_X - PLATE_X1 - RUN));
assert(READER_R - 0.9 >= PLATE[2] && READER_R < PLATE[3], "the beams miss the window the slots open through");
GAP_X   = [PLATE_X - RUN, PLATE_X1 + RUN];
BASE_X  = GAP_X[0] - APERTURE[0] - T1_STACK[0] - T1_STACK[1];   // the -X packages' base
LEAD_X  = [BASE_X - LEAD_RUN - 1.5, BASE_X - LEAD_RUN];         // where their leads turn out
// The block ends at the lead slot, open toward -X: each -X package goes in from
// the half's inside along its beam, and its leads leave through the slot.
READER_X0 = LEAD_X[0];

// --- H1, the hood ---------------------------------------------------------------
// PLAN (x, y): the dome's circle and the disk's full width from the gap's -X face
// to the end, joined by their tangents. The tangents leave the circle at X_S, where
// the hood takes over from the dome; for x < X_S the cover is the dome alone.
PLAN_X0 = GAP_X[0] - COVER_WALL;
PLAN_P  = [PLAN_X0, SNOUT_R];
X_S     = DOME_R * cos(atan2(PLAN_P.y, PLAN_P.x) + acos(DOME_R / norm(PLAN_P)));
// SIDE (x, z): the top straight from the dome's roof at X_S to the disk's rim over
// the end wall; underneath, the band's foot out to the Body B collar's cut edge as
// it shows from the side (CUT_ANG off +X, from the r 18 band's foot to the cone's
// foot), and the cone's foot from there to the end. Below that line nothing stands.
X_STEP  = COLLAR[1][0] * cos(CUT_ANG);
X_FOOT  = COLLAR[2][0] * cos(CUT_ANG);
Z_FOOT  = SKIRT_Z;
SIDE_2D = [[X_S, Z_ROOF], [END_X, SNOUT_R], [END_X, Z_FOOT], [X_FOOT, Z_FOOT],
           [X_STEP, COLLAR[1][1]], [X_STEP, Z_BAND], [X_S, Z_BAND]];
// The same top and end, run down past everything: the cavity, open underneath.
SIDE_TOP_2D = [[X_S, Z_ROOF], [END_X, SNOUT_R], [END_X, -100], [X_S, -100]];

// --- S1, S2: the cover screws (diff_params.scad, DIFF COVER SCREWS) -------------
// Each boss runs from the barrel out to the cover's skin (or BOSS_OUT where the skin
// is the band), the head sunk in a counterbore at cover_screw_head_r().
BOSS_R   = 3.1;
BOSS_OUT = 22.0;
CB_D     = fastener_cbore_d(COVER_SCREW_SIZE);
assert(BOSS_R - CB_D / 2 >= JOINT_MIN_WALL, "a cover screw's counterbore leaves too thin a boss");
assert(COVER_SCREW_Z + BOSS_R >= Z_BAND + COVER_WALL, "a cover screw's lug is not tied into the band");
assert(cover_screw_head_r() + fastener_head_h(COVER_SCREW_SIZE) <= BOSS_OUT, "a cover screw's head stands out of its boss");
function half_screws() = [for (a = COVER_SCREW_ANG) if ((a < 180) == (half() == "B")) a];

PORT = [4.75, 5.5];                                // half width, top
assert(PORT[1] >= 4 + JOINT_MIN_WALL, "the wire port is lower than Body B's Ø8 wire hole");

// --- Shapes ------------------------------------------------------------------
module about_j5(r, x0, x1) translate([x0, 0, 0]) rotate([0, 90, 0]) cylinder(r = r, h = x1 - x0, $fn = REV_FN);
// A sector about J5, angles from +Y toward +Z.
module j5_sector(r0, r1, a0, a1, x0, x1) translate([x0, 0, 0]) rotate([0, 90, 0]) rotate([0, 0, 90])
    linear_extrude(x1 - x0) polygon(concat(
        [for (a = [a0 : (a1 - a0) / 16 : a1]) r1 * [cos(a), sin(a)]],
        [for (a = [a1 : (a0 - a1) / 16 : a0]) r0 * [cos(a), sin(a)]]));
module extrude_y(h = 200) rotate([90, 0, 0]) linear_extrude(h, center = true, convexity = 4) children();
module extrude_z(h = 200) linear_extrude(h, center = true, convexity = 4) children();

// D1 in (r, z): the cavity, and the outside a skin's width beyond it.
module dome_in_2d() union() {
    offset(r = RUN, $fn = 32) polygon(AXLE_2D);
    translate([0, -60]) square([BORE_R, FACE_Z + 60]);
}
module dome_out() rotate_extrude($fn = REV_FN) intersection() {
    offset(r = COVER_WALL, $fn = 32) dome_in_2d();
    translate([0, Z_BAND]) square([100, 100]);
}
module dome_in() rotate_extrude($fn = REV_FN) intersection() {
    dome_in_2d();
    translate([0, -100]) square([100, 200]);
}
// H1: the outside, and the cavity a skin's width inside its top, sides and end.
module plan_2d() hull() {
    circle(r = DOME_R, $fn = 96);
    translate([PLAN_X0, -SNOUT_R]) square([END_X - PLAN_X0, 2 * SNOUT_R]);
}
module hood_out() intersection() {
    extrude_y() polygon(SIDE_2D);
    extrude_z() plan_2d();
    about_j5(SNOUT_R, X_S, END_X);
}
module hood_in() intersection() {
    extrude_y() offset(delta = -COVER_WALL) polygon(SIDE_TOP_2D);
    extrude_z() offset(delta = -COVER_WALL) plan_2d();
    about_j5(SNOUT_IN, X_S + COVER_WALL, WALL_X0);
}
module reader_block() j5_sector(READER_IN, SNOUT_R, -READER_SPAN, READER_SPAN, READER_X0, END_X);

// The bosses, each trimmed to the cover's outside or BOSS_OUT, whichever is further.
module at_half_screws() for (a = half_screws()) rotate(a) translate([0, 0, COVER_SCREW_Z]) children();
module bosses() intersection() {
    at_half_screws() translate([BAR_R - 1, 0, 0]) rotate([0, 90, 0]) cylinder(r = BOSS_R, h = 30, $fn = 32);
    union() { hood_out(); translate([0, 0, -2 * BOSS_R]) hood_out(); cylinder(r = BOSS_OUT, h = 100, center = true, $fn = 96); }
}
module boss_cuts() at_half_screws() {
    translate([BAR_R - 1, 0, 0]) rotate([0, 90, 0]) cylinder(d = fastener_clear_d(COVER_SCREW_SIZE), h = 30, $fn = 24);
    translate([cover_screw_head_r(), 0, 0]) rotate([0, 90, 0]) cylinder(d = CB_D, h = 30, $fn = 32);
}

// What the cover keeps clear of. Body B, grown by SLIP: the collar below the r 18
// face, revolved whole, the chimney between its flats, and the barrel.
module body_b_keepout() {
    rotate_extrude($fn = REV_FN) polygon([[0, SEAT_Z], [COLLAR[0][0] + SLIP, SEAT_Z],
        [COLLAR[0][0] + SLIP, COLLAR[1][1] + SLIP * (sqrt(2) - 1)],
        [COLLAR[2][0] + SLIP, COLLAR[2][1] + SLIP * (sqrt(2) - 1)],
        [COLLAR[3][0] + SLIP, COLLAR[3][1] + SLIP], [COLLAR[4][0] + SLIP, COLLAR[3][1] + SLIP],
        [COLLAR[4][0] + SLIP, FLOOR_Z - 1], [0, FLOOR_Z - 1]]);
    intersection() {
        translate([-1, -(FLAT_Y + SLIP), SEAT_Z - 5]) cube([FLAT_X + SLIP + 1, 2 * (FLAT_Y + SLIP), 30]);
        translate([-1, 0, 0]) rotate([0, 90, 0]) cylinder(r1 = TOE_C + 1 + SLIP * sqrt(2), r2 = TOE_C - FLAT_X - SLIP + SLIP * sqrt(2), h = FLAT_X + 1 + SLIP, $fn = REV_FN);
    }
    translate([0, 0, SEAT_Z - 1]) cylinder(r = BORE_R, h = BAR_TOP - SEAT_Z + 1, $fn = REV_FN);
}
// The parts that turn inside, grown by RUN: the Split Gear about J5 (its crown,
// the Top's collar out to the plate, the plate, and the hub and the Top's base out
// to the Tool Interface's face), and the shaft's crown about J4, below C.
SPLIT_2D = [[0, TOE_D], [BEVEL_INNER_TIP.x, TOE_D], [CROWN_R, -BEVEL_HEEL_TIP.y],
            [TOP_COLLAR_R, bevel_z(BEVEL_HEEL, TOP_COLLAR_R) * -1], [TOP_COLLAR_R, PLATE_X],
            [PLATE[0], PLATE_X], [PLATE[0], PLATE_X1], [HUB_R, PLATE_X1], [HUB_R, TI_X], [0, TI_X]];
module split_keepout() rotate([0, 90, 0]) rotate([0, 0, 90]) rotate_extrude($fn = REV_FN) intersection() {
    offset(r = RUN, $fn = 24) polygon(SPLIT_2D);
    translate([0, -100]) square([100, 200]);
}
module shaft_keepout() rotate_extrude($fn = REV_FN) offset(r = RUN, $fn = 24) polygon(crown_zone());

module wire_port() translate([-DOME_R - 1, -PORT[0], Z_BAND - 1]) cube([DOME_R - BORE_R + 1.5, 2 * PORT[0], PORT[1] - Z_BAND + 1]);

// R1's cuts, made through the whole half: the gap the plate runs in, and per
// beam the -X package (aperture, body, flange, legs), the +X package (body,
// flange, open through the end wall), and the slot through the hood's shell
// that the -X leads leave by.
module reader_cuts() {
    j5_sector(HUB_R, SNOUT_IN, -READER_SPAN - 1, READER_SPAN + 1, GAP_X[0], GAP_X[1]);
    for (a = READER_ANG) {
        p = READER_R * [0, cos(a), sin(a)];
        rotate([a, 0, 0]) translate([GAP_X[0] - APERTURE[0] - JOINT_EPS, READER_R - 0.9, -APERTURE[1] / 2])
            cube([APERTURE[0] + 2 * JOINT_EPS, PLATE[3] - READER_R + 0.9, APERTURE[1]]);
        translate([GAP_X[0] - APERTURE[0], p.y, p.z]) rotate([0, -90, 0]) rotate([0, 0, -a])
            beam_bore([[0, T1_STACK[0], "round", T1_SEAT],
                       [T1_STACK[0], T1_STACK[0] + T1_STACK[1], "flat", T1_STACK[2], 1.5 + PRESS],
                       [T1_STACK[0] + T1_STACK[1], T1_STACK[0] + T1_STACK[1] + LEAD_RUN + 0.5, "round", T1_STACK[2]]], $fn = 48);
        translate([GAP_X[1], p.y, p.z]) rotate([0, 90, 0]) rotate([0, 0, 180 + a])
            beam_bore([[-JOINT_EPS, T1_STACK[0], "round", T1_SEAT],
                       [T1_STACK[0], END_X - GAP_X[1] + 1, "flat", T1_STACK[2], 1.5 + PRESS]], $fn = 48);
    }
    j5_sector(READER_R - 2, SNOUT_R + 3, min(READER_ANG) - 6, max(READER_ANG) + 6, LEAD_X[0], LEAD_X[1]);
}

module cover_whole() difference() {
    union() {
        difference() {
            union() { dome_out(); hood_out(); }
            dome_in();
            hood_in();
        }
        bosses();
        if (half() == "B") reader_block();
    }
    if (half() == "B") reader_cuts();
    body_b_keepout();
    split_keepout();
    shaft_keepout();
    boss_cuts();
    wire_port();
}

module diff_cover_half() intersection() {
    cover_whole();
    translate([-100, half() == "B" ? SPLIT_GAP / 2 : -100 - SPLIT_GAP / 2, -100]) cube([200, 100, 200]);
}

// The four screws and their nuts, tightened, in this frame.
module diff_cover_hardware() cover_screw_hardware();


diff_cover_half();
