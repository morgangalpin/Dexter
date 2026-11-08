// #730-004 Diff Cover — parametric source (CR-3A21). Half A, the -Y half; half B
// (730-004_DiffCover_B.scad) sets $half = "B" and includes this file.
//
// A two-piece clamshell over the differential's moving gears, clamped on Diff
// Body B (#730-002), so it turns with J4. Half B carries J5's reader: the four
// T-1 packages of the Rotate code disk (#710-004), which #825 held before it
// was withdrawn. It replaces #825 and the HD design's cover and cap, which this
// repository never modelled (user's G1, review 2026-11-07).
//
//   config = "revised"  — the only configuration: "previous" had no cover.
//
// FRAME: the differential's, moved to its centre C (diff_assembly.scad,
// in_cover()): +Z the J4 axis up through Body B's barrel to the Diff Gear
// Axle, +X the J5 axis out along Body B's column to the tool, at J4 = 0. The
// split between the halves is the plane y = 0.
//
// WHAT IT MEETS. Body B, through body_b_cover_faces() (730-002); the crowns,
// through diff_bevel.scad; the plate, through code_disk_plate() (710-004) and
// CODE_DISK_FACE; the Tool Interface's face, through SPLIT_BASE_Z.
//
//   D1  dome        about J4: outer r DOME_R from the seat (SEAT_Z) to the roof;
//                   inside it the Diff Gear Axle's crown (BEVEL_RING_R) and the rod's
//                   end (ROD_END_L past the axle's back) stand RUN off its inner faces,
//                   whose underside follows the crown's face cone down to the barrel
//   D2  sleeve      the dome's foot: bore r BAR_R + SLIP round Body B's barrel, its
//                   face on Body B's r 18 collar face (the seat), cut away between the
//                   chimney's flats (+X, |y| < FLAT_Y + SLIP) and past the Split Gear's
//                   toe; the flats key the cover against J4
//   S1  snout       about J5: outer r SNOUT_R over the Split Gear and the code disk,
//                   RUN off the plate's rim, to an end wall RUN short of the Tool
//                   Interface's face, its bore RUN off the disk's hub
//   C1  cap         the snout's crown over the Split Gear Top's body (x CAP_X), solid
//                   down to RUN off the Top's collar, for joint J3
//   R1  reader      half B, about +Y: a fork over the plate's rim, the plate running in
//                   a gap RUN wide each side; two T-1 bores each side (READER). The +X
//                   emitters go in from the end face, the -X detectors from the half's
//                   inside, and the detectors' leads leave through a slot in the shell
//   P1  wire port   at -X on the J5 axis, over Body B's wire window
//   J1..J3          three M2 x 10 SHCS across the split, heads in A, nuts in B (JOINTS)
//
// FLOOR. Nothing stands below Body B's rim (FLOOR_Z), which is RUN over Diff
// Body A's top; and below the foot of Body B's cone (SKIRT_Z) only the +X
// wedge within SKIRT_ANG of J5 stays, so that at J4 = +-108.3 deg the cover
// passes over #824 and Body A's arm. The snout is therefore open below the
// plate's rim.
//
// FITS (../print_fit.scad, through diff_params.scad):
//   - D2's bore is a slip fit on the barrel; the halves stand SPLIT_GAP apart,
//     so the three screws close them onto it: the clamp. Its tips stand SLIP
//     off the flats.
//   - Everything that turns inside it stands RUN off: the axle and the rod
//     (J4's other input), the Split Gear, the plate and the hub (J5).
//   - R1's bores take the T-1 bodies at the press class; the flange's
//     counterbore keeps its size and its flat keys the package (photo_shroud.scad).
//
// WALLS. COVER_WALL everywhere it is a skin; asserts below hold each joint's
// trap and channel at JOINT_MIN_WALL or more.
//
// PRINT. Each half on its split face; the dome's and the snout's crowns need
// supports (tree supports, touching the build plate only where they can).

include <diff_bevel.scad>   // diff_params.scad, the fits and joints.scad with it
include <../800-Harness/photo_shroud.scad>
use <730-002_DiffBodyB.scad>
use <710-004_RotateCodeDisk.scad>

assert(config == "revised", "#730-004 exists only in the revised configuration");

/* [Hidden] */
// Which half the file draws: A unless $half says B (joint-design, through-bolt
// and captured nut: the halves are an A/B pair drawn from one file).
function half() = is_undef($half) ? "A" : $half;

COVER_WALL = 1.6;
SPLIT_GAP  = 0.5;          // between the halves: what the clamp closes

// --- Body B, in this frame ---------------------------------------------------
// Body B's x runs down this frame's z; its column axis crosses at z = 0.
BB      = body_b_cover_faces();
function bz(bx) = BODY_B_COL_XY[0] - bx;
BAR_R   = BB[0];                                   // the barrel
BAR_TOP = bz(BB[1]);                               // where its cylinder ends, toward the axle
COLLAR  = [for (p = BB[2]) [p[0], bz(p[1])]];      // r 18 face, its foot, the cone's foot, r 24's foot, the rim
SEAT_Z  = COLLAR[0][1];                            // the r 18 face: the seat
SKIRT_Z = COLLAR[2][1];                            // the cone's foot
FLOOR_Z = COLLAR[5][1];                            // the rim's face on Diff Body A's side
FLAT_Y  = BB[3];
FLAT_X  = BB[4] - BODY_B_J4_YZ[1];                 // the face the flats rise to, along J5
// The column's 45 deg toe cone, rho = TOE_C - x about J5 (730-002's TOE CLEARANCE).
TOE_C   = BEVEL_INNER[0] - RUN * sqrt(2);
SKIRT_ANG = 38;                                    // 40 left #824 0.17 off the wedge at J4 = +-108.3

// --- The crowns and the rod ---------------------------------------------------
CROWN_R  = BEVEL_RING_R;
TIP_K    = -BEVEL_TIP[1];                          // a crown's face cone: r = TIP_K x d from C
TOE_D    = -BEVEL_INNER_TIP.y;                     // a crown's toe, d from C
ROOF_IN  = BEVEL_APEX_AXLE + ROD_END_L + RUN;      // RUN over the rod's end
ROOF_OUT = ROOF_IN + COVER_WALL;
CAV_R    = CROWN_R + RUN;
DOME_R   = CAV_R + COVER_WALL;
BORE_R   = BAR_R + SLIP;
// The dome's underside, RUN under the axle's face cone, as z at radius r.
function face_z(r) = r / TIP_K - RUN * sqrt(1 + 1 / (TIP_K * TIP_K));
assert(face_z(BORE_R) > BAR_TOP, "the axle's face cone comes down to the barrel's end");

// --- The plate, the hub and the Tool Interface ---------------------------------
PLATE   = code_disk_plate();                       // r, thickness, open between r .. r
PLATE_X = BEVEL_APEX_SPLIT - CODE_DISK_FACE;       // its face on the collar, toward C
PLATE_X1 = PLATE_X + PLATE[1];                     // its face toward the tool
HUB_R   = code_disk_hub_r()[1];
TI_X    = BEVEL_APEX_SPLIT - SPLIT_BASE_Z;         // the Tool Interface's face
END_X   = TI_X - RUN;
SNOUT_IN = PLATE[0] + RUN;
SNOUT_R  = SNOUT_IN + COVER_WALL;
SNOUT_X0 = TOE_D - RUN;                            // RUN short of the Split Gear's toe
WALL_X0  = END_X - COVER_WALL;
WALL_R   = HUB_R + RUN;

// --- C1, the cap over the Split Gear Top ---------------------------------------
// From RUN past the axle's crown to 1 mm short of the reader's gap, down to RUN
// off the Top's Ø37.98 collar.
TOP_COLLAR_R = 18.990;                             // 710-001's collar
CAP_X = [CAV_R, PLATE_X - RUN - JOINT_MIN_WALL];
CAP_Z = TOP_COLLAR_R + RUN;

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

// --- J1..J3 ------------------------------------------------------------------
// [x, z, the head's and the nut's faces |y|, the z span of the flat each face is cut to, or []
// where the joint stands in a lug of that width]. Each M2 x 10 runs along +Y, its head
// seated at y = -JOINT_SEAT in A, its nut at JOINT_SEAT + grip in B.
JOINT_SIZE = "M2";
JOINT_L    = 10;
JOINT_GRIP = JOINT_L - nut_trap_depth(JOINT_SIZE);
JOINT_SEAT = 4.0;
JOINTS = [
    [-24.5, -11.0, 6.1, []],              // J1: a lug under the sleeve at -X
    [-19.5,   9.5, 7.0, [6.6, 12.4]],     // J2: in the sleeve, over the wire port
    [ 27.2,  23.3, 8.0, [20.55, 60]]];    // J3: in the cap, its flats open to the top
assert(JOINT_SEAT - SPLIT_GAP / 2 >= 2 && JOINT_GRIP - JOINT_SEAT - SPLIT_GAP / 2 >= 2,
       "a half holds too little of the grip");
for (j = JOINTS) assert(j[2] >= JOINT_GRIP - JOINT_SEAT + fastener_nut_h(JOINT_SIZE) + JOINT_EPS,
       "a nut stands out of its half");
J1_LUG = [[-28.0, -BORE_R], [-14.5, SEAT_Z]];      // x, z
HEX_R  = joint_hex_r(nut_trap_af(JOINT_SIZE));
HEX_H  = nut_trap_af(JOINT_SIZE) / 2;
assert(-J1_LUG[0][0] - (-JOINTS[0][0] + HEX_R) >= JOINT_MIN_WALL, "J1's trap breaks out of its lug's end");
assert(JOINTS[0][1] - HEX_H - J1_LUG[1][0] >= JOINT_MIN_WALL, "J1's trap breaks out of its lug's foot");
assert(SNOUT_R - norm([JOINTS[2][2], JOINTS[2][1] + HEX_H]) >= JOINT_MIN_WALL, "J3's nut channel breaks out of the snout");
assert(JOINTS[2][1] - HEX_H - CAP_Z >= JOINT_MIN_WALL, "J3's trap is too near the cap's underside");
assert(JOINTS[2][0] - HEX_R - CAP_X[0] >= JOINT_MIN_WALL && CAP_X[1] - JOINTS[2][0] - HEX_R >= JOINT_MIN_WALL,
       "J3's trap is too near the cap's ends");
PORT = [4.75, 5.5];                                // half width, half height
assert(JOINTS[1][1] - HEX_H - PORT[1] >= JOINT_MIN_WALL, "J2's trap is too near the wire port");

// The joints' sites, for the clash manifest and the hardware.
function diff_cover_joints() = JOINTS;

// --- Shapes ------------------------------------------------------------------
module about_j5(r, x0, x1) translate([x0, 0, 0]) rotate([0, 90, 0]) cylinder(r = r, h = x1 - x0);
// A sector about J5, angles from +Y toward +Z.
module j5_sector(r0, r1, a0, a1, x0, x1) translate([x0, 0, 0]) rotate([0, 90, 0]) rotate([0, 0, 90])
    linear_extrude(x1 - x0) polygon(concat(
        [for (a = [a0 : (a1 - a0) / 16 : a1]) r1 * [cos(a), sin(a)]],
        [for (a = [a1 : (a0 - a1) / 16 : a0]) r0 * [cos(a), sin(a)]]));

module dome() rotate_extrude() difference() {
    polygon([[BORE_R, SEAT_Z], [DOME_R, SEAT_Z], [DOME_R, ROOF_OUT], [0, ROOF_OUT], [0, BAR_TOP], [BORE_R, BAR_TOP]]);
    polygon([[0, BAR_TOP - JOINT_EPS], [BORE_R, BAR_TOP - JOINT_EPS], [BORE_R, face_z(BORE_R)],
             [CAV_R, face_z(CAV_R)], [CAV_R, ROOF_IN], [0, ROOF_IN]]);
}
module snout() difference() {
    about_j5(SNOUT_R, 0, END_X);
    about_j5(SNOUT_IN, SNOUT_X0, WALL_X0);
    about_j5(WALL_R, WALL_X0 - 1, END_X + 1);
}
module cap() intersection() {
    translate([CAP_X[0], -SNOUT_R, CAP_Z]) cube([CAP_X[1] - CAP_X[0], 2 * SNOUT_R, SNOUT_R]);
    about_j5(SNOUT_R, CAP_X[0], CAP_X[1]);
}
module j1_lug() translate([J1_LUG[0][0], -JOINTS[0][2], J1_LUG[1][0]])
    cube([J1_LUG[0][1] - J1_LUG[0][0], 2 * JOINTS[0][2], J1_LUG[1][1] - J1_LUG[1][0] + JOINT_EPS]);
module reader_block() j5_sector(READER_IN, SNOUT_R, -READER_SPAN, READER_SPAN, READER_X0, END_X);

// The places a key or a nut goes in: a flat at each joint's |y|, so the head's
// counterbore and the nut's channel open square to a face.
module joint_faces() for (j = JOINTS) if (len(j[3]) == 2) for (s = [-1, 1])
    translate([j[0] - 3.0, s > 0 ? j[2] : -50, j[3][0]]) cube([6.0, 50 - j[2], j[3][1] - j[3][0]]);
module joint_cuts() for (j = JOINTS)
    translate([j[0], -j[2], j[1]]) rotate([90, 0, 0])
        bolted_joint(JOINT_SIZE, JOINT_GRIP, head_cbore = j[2] - JOINT_SEAT,
                     nut_depth = j[2] - JOINT_GRIP + JOINT_SEAT, $fn = 32);

// What the cover keeps clear of on Body B, grown by SLIP: the collar below the
// seat, revolved whole, and the chimney between its flats.
module body_b_keepout() {
    rotate_extrude() polygon([[0, SEAT_Z], [COLLAR[0][0] + SLIP, SEAT_Z],
        [COLLAR[0][0] + SLIP, COLLAR[1][1] + SLIP * (sqrt(2) - 1)],
        [COLLAR[2][0] + SLIP, COLLAR[2][1] + SLIP * (sqrt(2) - 1)],
        [COLLAR[3][0] + SLIP, COLLAR[3][1] + SLIP], [COLLAR[4][0] + SLIP, COLLAR[3][1] + SLIP],
        [COLLAR[4][0] + SLIP, FLOOR_Z - 1], [0, FLOOR_Z - 1]]);
    intersection() {
        translate([-1, -(FLAT_Y + SLIP), SEAT_Z - 5]) cube([FLAT_X + SLIP + 1, 2 * (FLAT_Y + SLIP), 30]);
        translate([-1, 0, 0]) rotate([0, 90, 0]) cylinder(r1 = TOE_C + 1 + SLIP * sqrt(2), r2 = TOE_C - FLAT_X - SLIP + SLIP * sqrt(2), h = FLAT_X + 1 + SLIP);
    }
    translate([0, 0, SEAT_Z - 1]) cylinder(r = BORE_R, h = BAR_TOP - SEAT_Z + 1);
}
// Below the floor nothing, and below the skirt only the +X wedge.
module floor_cut() {
    translate([-100, -100, FLOOR_Z - 100]) cube([200, 200, 100]);
    difference() {
        translate([-100, -100, FLOOR_Z - 1]) cube([200, 200, SKIRT_Z - FLOOR_Z + 1]);
        translate([0, 0, FLOOR_Z - 2]) linear_extrude(SKIRT_Z - FLOOR_Z + 4)
            polygon([[0, 0], 100 * [cos(SKIRT_ANG), -sin(SKIRT_ANG)], [100, 0], 100 * [cos(SKIRT_ANG), sin(SKIRT_ANG)]]);
    }
}
module wire_port() translate([-DOME_R - 1, -PORT[0], -PORT[1]]) cube([DOME_R - BORE_R + 2, 2 * PORT[0], 2 * PORT[1]]);

// R1's cuts, made through the whole half: the gap the plate runs in, and per
// beam the -X package (aperture, body, flange, legs), the +X package (body,
// flange, open through the end wall), and the slot through the snout's shell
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
    j5_sector(READER_R - 2, SNOUT_R + 1, min(READER_ANG) - 6, max(READER_ANG) + 6, LEAD_X[0], LEAD_X[1]);
}

module cover_whole() difference() {
    union() {
        difference() { union() { dome(); snout(); j1_lug(); } about_j5(SNOUT_IN, SNOUT_X0, WALL_X0); }
        difference() { cap(); about_j5(CAP_Z, CAP_X[0] - 1, CAP_X[1] + 1); }
        if (half() == "B") reader_block();
    }
    if (half() == "B") reader_cuts();
    rotate_extrude() polygon([[0, BAR_TOP - JOINT_EPS], [BORE_R, BAR_TOP - JOINT_EPS], [BORE_R, face_z(BORE_R)],
                              [CAV_R, face_z(CAV_R)], [CAV_R, ROOF_IN], [0, ROOF_IN]]);
    body_b_keepout();
    floor_cut();
    wire_port();
    joint_faces();
    joint_cuts();
}

module diff_cover_half() intersection() {
    cover_whole();
    translate([-100, half() == "B" ? SPLIT_GAP / 2 : -100 - SPLIT_GAP / 2, -100]) cube([200, 100, 200]);
}

// The three screws and their nuts, tightened, in this frame.
module diff_cover_hardware() for (j = JOINTS)
    translate([j[0], -j[2], j[1]]) rotate([90, 0, 0])
        bolted_joint_hardware(JOINT_SIZE, JOINT_GRIP, JOINT_L, head_cbore = j[2] - JOINT_SEAT, $fn = 24);

diff_cover_half();
