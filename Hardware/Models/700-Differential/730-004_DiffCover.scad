// #730-004 Diff Cover — parametric source (CR-3A21). Half A, the -Y half; half B
// (730-004_DiffCover_B.scad) sets $half = "B" and includes this file.
//
// A two-piece shell over the differential's moving gears, screwed to Diff Body B
// (#730-002), so it turns with J4. Half B carries J5's reader: the four T-1
// packages of the Rotate Code Disk (#710-004), which #825 held before it was
// withdrawn. It replaces #825 and the HD design's cover and cap, which this
// repository never modelled (user's G1, review 2026-11-07). Its form follows the
// user's review of 2026-11-09: one smooth glove, level along its top from the
// +X end until it slopes down over the Diff Gear Axle, round about J5 at the
// front, and seated on Body B's shoulder at the back.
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
// through SPLIT_BASE_Z; the rod (C-506), whose end ROD_END_L sets flush with the
// axle's flat back, under the gallery's floor.
//
// THE FORM. One surface, drawn as the profile it cuts in a plane square to J5,
// swept along J5 (form()):
//   MUSHROOM  the profile over the Diff Gear Axle: a cap COVER_WALL outside the
//             axle's outline, RUN off its crown and its heel cone, the cone run on
//             up to the roof over the wire gallery (W), where the top is level;
//             under the cap a stem round Body B's barrel at SLIP. For x <= 0 it is
//             revolved about J4, so the back of the cover is round in plan.
//   CIRCLE    the profile about J5 at the front, R_OUT, through the cap's level
//             top, so the code disk's plate and the wires' room run inside it and
//             the top stays level from the +X end back over the axle (no flat, no
//             button).
//   MORPH     from x = 0 to X_MORPH each profile is a blend of the two, level by
//             level, weighted by a smoothstep in x, so the surface leaves the
//             revolved back and meets the cylinder tangent to both. Each point keeps
//             its height: the cap's rim runs on level to the cylinder, and the stem
//             runs straight out along J5 to it, as the foot does (user, 2026-11-09).
//             From X_MORPH to the end wall it is the cylinder.
// The cavity is the same construction COVER_WALL in, so the skin is one thickness
// everywhere. It is taken CAVITY_LAP further in, so that its faces stand off the cuts
// below that land on them and the cuts finish the bore and the running clearances.
// Then everything that is not the cover's to fill is cut out of it:
//   - Body B, revolved whole about J4 at SLIP (its barrel, the r 18 shoulder, the
//     collar's cone and the rim): the stem stops on the shoulder, which it bears
//     on, and the skin's lower edges come down onto the collar and its cone all
//     round, so no gap is left between the cover and Body B to see the gears
//     through; and the chimney between its flats;
//   - everything that turns inside it, at RUN: the axle and the rod (J4's other
//     input), the Split Gear, the plate and the hub (J5), and the shaft's crown
//     (J4's input B) under the Split Gear, where the cover stays open;
//   - below Z_FOOT, nothing: the cover must clear Diff Body A, the angle shroud
//     (#824) and the L3 tube's end at every J4 angle. Z_FOOT stands just over the
//     cone's foot, so the skin ends on the cone and not on its corner.
//
//   E1  end wall    the cylinder's +X end, RUN short of the Tool Interface's face,
//                   its bore RUN off the disk's hub
//   R1  reader      half B, about +Y: a fork over the plate's rim, the plate running in
//                   a gap RUN wide each side; two T-1 bores each side (READER). The +X
//                   emitters go in from the end face, the -X detectors from the half's
//                   inside, and the detectors' leads leave through a slot to W2
//   W   wires       inside the cover's shape (user, 2026-11-10): a gallery over the
//                   axle's back, where the wires come up the rod's bore, and the
//                   channels from it, each a groove in half B open on the split, which
//                   half A's face closes (user, 2026-11-09), so half A comes off and
//                   leaves every wire in place:
//     W1  tool      back through the cap and down inside the KEEL, the back's profile
//                   filled in under the cap's rim at -X, to Body B's Ø8 wire hole
//     W2  detectors forward along the top, then round about J5 to R1's lead slot
//     W3  emitters  a tunnel in the reader over the plate's rim, from the end face
//                   (under the Reader Cap) back to the slot
//                   Half B carries the gallery's whole floor, which is the rod's stop.
//   S1, S2          per half, two radial M2 socket-head screws through the stem into
//                   M2 nuts in Body B's barrel (diff_params.scad, DIFF COVER SCREWS),
//                   each head seated COVER_SCREW_SINK down in the flush skin, proud of it
//   K   cap         the Reader Cap (#730-005), drawn here, over the emitters past the
//                   end face; its ears lie flush in pads in half B's skin, screwed into
//                   nuts in bosses inside
//   T1  seam        half A's tongue in half B's groove along the seam's top and down
//                   the end wall, in a rib TG_RIB thick inside the skin; see SEAM
//
// No screw crosses the split and nothing clamps: each half is held by its own two
// screws, which draw its stem onto the barrel (user, 2026-11-09), and the tongue
// holds the two halves' tops and front ends in line.
//
// SEAM. The halves meet at SPLIT_GAP, and along the top and the end wall half A's
// tongue runs in half B's groove. A tongue and its groove's two walls take
// TG_RIB, more than the skin, so there the skin carries a rib inside it, the
// rib's width either side of the split. The rib has room only where the cover
// stands clear of what turns inside it and of the wires' channels, so the tongue
// runs from in front of W2's round (TG_X0) to the end wall and down the end wall to
// the hub's bore, except over the plate's rim (TG_SKIP). Elsewhere, over the
// gallery, the cap's slope and down the stem, the halves meet face to face, held by
// the screws.
//
// FITS (../print_fit.scad, through diff_params.scad):
//   - The stem's bore stands SLIP off the barrel, its foot on Body B's shoulder,
//     and the skin's lower edges SLIP off the collar.
//   - Everything that turns inside it stands RUN off.
//   - The tongue stands SLIP inside its groove at both walls and its tip.
//   - Half A stands SLIP off half B's floor, round its rim and over it.
//   - The Reader Cap stands SLIP off the end face, and its ears SLIP inside their pads.
//   - R1's bores take the T-1 bodies at the press class; the flange's
//     counterbore keeps its size and its flat keys the package (photo_shroud.scad).
//
// WALLS. COVER_WALL everywhere it is a skin; the tongue's groove, the gallery's
// floor and drum, the ducts round the channels, the tunnel's floor and roof, and the
// cap's walls and its nuts' bosses have JOINT_MIN_WALL (asserted below where they are
// not that by construction). Body B's side of each screw (the
// nut's pocket in its barrel wall) is asserted in diff_params.scad.
//
// PRINT. Each half stands on its end wall's outer face (x = END_X), the dome up.
// The cylinder's skin, the tongue and the groove then rise as walls, and the T-1
// bores and the emitters' seats are vertical and round. What overhangs: the
// reader's -X prong over the plate's gap, 5.25 mm in from the shell; the cap's
// underside; and the back's crown. Each takes tree supports inside the half, the
// prong's pulled out through the gap's open ends. The screws' counterbores and holes,
// the cap's nuts' slots and the channels' roofs, WIRE_H across, run horizontal and
// bridge; the keel, at the top of the print, needs none.

include <diff_bevel.scad>   // diff_params.scad, the fits and joints.scad with it
include <../800-Harness/photo_shroud.scad>
use <730-002_DiffBodyB.scad>
use <710-004_RotateCodeDisk.scad>
use <720-001_DiffGearShaft.scad>

assert(config == "revised", "#730-004 exists only in the revised configuration");

/* [Hidden] */
// Which half the file draws: A unless $half says B (joint-design, through-bolt
// and captured nut: the halves are an A/B pair drawn from one file), or "cap" for
// the Reader Cap (#730-005).
function half() = is_undef($half) ? "A" : $half;

SPLIT_GAP  = SLIP;         // between the halves' faces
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
SEAT_Z  = COLLAR[0][1];                            // the r 18 face: the shoulder the stem stands on
SKIRT_Z = COLLAR[2][1];                            // the cone's foot
FLOOR_Z = COLLAR[5][1];                            // the rim's face on Diff Body A's side
FLAT_Y  = BB[3];
FLAT_X  = BB[4] - BODY_B_J4_YZ[1];                 // the face the flats rise to, along J5
// The column's 45 deg toe cone, rho = TOE_C - x about J5 (730-002's TOE CLEARANCE).
TOE_C   = BEVEL_INNER[0] - RUN * sqrt(2);
BORE_R  = BAR_R + SLIP;

// --- The Diff Gear Axle and the rod's end ----------------------------------------
// (r, z) about J4: the crown's toe and ring on its face cone, and the heel cone up to
// the axle's flat back, which the rod's end is flush with.
CROWN_R   = BEVEL_HEEL_TIP.x;                      // the ring, sharp: the envelope's outside
RING_Z    = -BEVEL_HEEL_TIP.y;
TIP_K     = -BEVEL_TIP[1];                         // a crown's face cone: r = TIP_K x d from C
TOE_D     = -BEVEL_INNER_TIP.y;                    // a crown's toe, d from C
AX_BACK   = BEVEL_APEX_AXLE;                       // the axle's flat back
AX_HEEL_R = bevel_r(BEVEL_HEEL, -AX_BACK);         // where its heel cone meets the back
assert(ROD_END_L == 0, "the wire gallery's floor stands RUN over the axle's back: the rod must be cut flush with it");
AXLE_2D = [[0, TOE_D], [BEVEL_INNER_TIP.x, TOE_D], [CROWN_R, RING_Z], [AX_HEEL_R, AX_BACK], [0, AX_BACK]];
// The heel cone's radius at height z, run on up past the back.
function heel_r(z) = CROWN_R + (z - RING_Z) * (AX_HEEL_R - CROWN_R) / (AX_BACK - RING_Z);
// The cap's underside, RUN under the axle's face cone, as z at radius r; it meets the stem's
// bore at FACE_Z.
function face_z(r) = r / TIP_K - RUN * sqrt(1 + 1 / (TIP_K * TIP_K));
FACE_Z  = face_z(BORE_R);
assert(FACE_Z > BAR_TOP, "the axle's face cone comes down to the barrel's end");

// --- The plate, the hub and the Tool Interface ---------------------------------
PLATE   = code_disk_plate();                       // r, thickness, open between r .. r
PLATE_X = BEVEL_APEX_SPLIT - CODE_DISK_FACE;       // its face on the collar, toward C
PLATE_X1 = PLATE_X + PLATE[1];                     // its face toward the tool
HUB_R   = code_disk_hub_r()[1];
TI_X    = BEVEL_APEX_SPLIT - SPLIT_BASE_Z;         // the Tool Interface's face
END_X   = TI_X - RUN;
TOP_COLLAR_R = 18.990;                             // 710-001's collar, between the heel and the plate

// --- The roof: one height over the wire gallery and round the plate ----------------
// Over the axle's back the cover holds the wire gallery (W): a floor GAL_FLOOR thick
// standing RUN over the back and the rod's end, and WIRE_H of room over the floor for
// the wires to turn in. The cavity's top stands on that room, or RUN over the plate's
// rim if that is higher, and the cylinder about J5 takes the same radius: that is
// what keeps the top level from the end wall back over the axle.
GAL_FLOOR = JOINT_MIN_WALL;
WIRE_H    = 3.5;                                   // the wires' room: the gallery's and each channel's height
GAL_Z     = [AX_BACK + RUN, AX_BACK + RUN + GAL_FLOOR];
Z_TOP_IN = max(GAL_Z[1] + WIRE_H, PLATE[0] + RUN);
R_OUT    = Z_TOP_IN + COVER_WALL;                  // the cylinder, and the top's height
Z_FOOT   = SKIRT_Z + 0.5;                          // nothing of the cover below this
CAVITY_LAP = 0.05;                                 // the cavity's faces stand this far off the cuts

// --- THE FORM ------------------------------------------------------------------
N_Z     = 96;              // the levels each profile is taken at, per side
X_MORPH = 20;              // the blend's length along J5, from x = 0
N_MORPH = 20;              // its stations
FILLET  = 3;               // the outside's round where the cap's underside meets the stem
Z_LOW   = -40;             // the stem's profile runs down past everything; Body B's cut stops it
Z_BOT   = Z_FOOT - 1;      // the profiles start under the foot, which cuts them
// The axle's envelope, both sides of J4: the toe, the ring, and the heel cone run on up past
// the axle's back to RUN under the roof, where it is level.
ENV_TOP  = Z_TOP_IN - RUN;
AXLE_ENV = [[-BEVEL_INNER_TIP.x, TOE_D], [BEVEL_INNER_TIP.x, TOE_D], [CROWN_R, RING_Z],
            [heel_r(ENV_TOP), ENV_TOP], [-heel_r(ENV_TOP), ENV_TOP], [-CROWN_R, RING_Z]];
// MUSHROOM's inside, its outside, and its outside's offset d in.
MUSH_IN  = union([offset(AXLE_ENV, r = RUN, closed = true, $fn = 48)],
                 [[[-BORE_R, Z_LOW], [BORE_R, Z_LOW], [BORE_R, FACE_Z + 0.5], [-BORE_R, FACE_Z + 0.5]]])[0];
MUSH_OUT = offset(offset(offset(MUSH_IN, r = COVER_WALL, closed = true, $fn = 48),
                         r = FILLET, closed = true, $fn = 48), r = -FILLET, closed = true, $fn = 48);
function mush(d) = d == 0 ? MUSH_OUT : offset(MUSH_OUT, r = -d, closed = true, $fn = 48);
assert(Z_TOP_IN + COVER_WALL - max([for (p = MUSH_OUT) p.y]) < 0.01, "the cap's top is not the cylinder's");

// Each profile is taken as its half width, level by level, and each point of the blend keeps
// its level: the cap's rim, the stem and the foot each run straight out along J5 to the
// cylinder, so seen from the side every line of the blend is level, as the top is.
// The levels, d in: even in angle on the circle, so its top is drawn finely; the top
// itself is one point on the split.
function levels(d) = let(r = R_OUT - d, a0 = asin(Z_BOT / r)) [for (k = [0 : N_Z - 1]) r * sin(a0 + (90 - a0) * k / N_Z)];
// A closed path's half width at height z: the farthest out it crosses that level.
function half_w(path, z) = let(n = len(path)) max(concat([0], [for (i = [0 : n - 1])
    let(a = path[i], b = path[(i + 1) % n]) if ((a.y - z) * (b.y - z) <= 0 && a.y != b.y)
        a.x + (z - a.y) * (b.x - a.x) / (b.y - a.y)]));
function circle_w(r, z) = sqrt(max(0, r * r - z * z));
function smooth(t) = t * t * (3 - 2 * t);
function smooth_dt(t) = 6 * t * (1 - t);
// The blend's half width at blend fraction t, for the outside; and for the form d in, where
// each level z also stands in by the outside's slope along J5 there, so that the skin keeps
// its thickness square to the surface where the blend swells or narrows fastest. The cap's
// rim narrows to the cylinder while the stem below it swells, so in plan the cover draws in
// a little between the rim and the cylinder's side.
function blend_w(wm, wc, t) = (1 - smooth(t)) * wm + smooth(t) * wc;
function slope_in(z, t, d) = let(m = (circle_w(R_OUT, z) - half_w(MUSH_OUT, z)) * smooth_dt(t) / X_MORPH)
    d * (sqrt(1 + m * m) - 1);

// The form d in from the outside: the back revolved, the blend and the cylinder as one swept
// surface, its end d short of END_X. Each profile is a loop: up the +Y side, over the top on
// the split, and down the -Y side; its levels below the foot are cut away.
function loop(w, zs, top) = concat([for (k = [0 : N_Z - 1]) [w[k], zs[k]]], [[0, top]],
                                  [for (k = [N_Z - 1 : -1 : 0]) [-w[k], zs[k]]]);
module form(d) let(r = R_OUT - d, zs = levels(d), m = mush(d),
                   wm = [for (z = zs) half_w(m, z)], wc = [for (z = zs) circle_w(r, z)]) {
    rows = concat(
        [for (i = [0 : N_MORPH]) let(t = i / N_MORPH, x = i == 0 ? -JOINT_EPS : X_MORPH * t,
                                     w = [for (k = [0 : N_Z - 1]) max(0, blend_w(wm[k], wc[k], t) - slope_in(zs[k], t, d))])
            [for (p = loop(w, zs, r)) [x, p.x, p.y]]],
        [[for (p = loop(wc, zs, r)) [END_X - d, p.x, p.y]]]);
    vnf_polyhedron(vnf_vertex_array(rows, col_wrap = true, caps = true, reverse = true));
    rotate(90) rotate_extrude(angle = 180, $fn = REV_FN)
        polygon(concat([[0, zs[0]]], [for (k = [0 : N_Z - 1]) [wm[k], zs[k]]], [[0, r]]));
}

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
assert(READER_R + T1_SEAT / 2 <= Z_TOP_IN, "a T-1 bore breaks out of the reader");
assert(READER_IN >= HUB_R + RUN, "the reader's inner face is inside the hub's running clearance");
assert(END_X - COVER_WALL >= PLATE_X1 + RUN, "the end wall stands in the plate's running clearance");
assert(PLATE_X1 + RUN + T1_STACK[0] + T1_STACK[1] <= END_X,
       str("the +X packages need ", T1_STACK[0] + T1_STACK[1], " and have ", END_X - PLATE_X1 - RUN));
assert(READER_R - 0.9 >= PLATE[2] && READER_R < PLATE[3], "the beams miss the window the slots open through");
GAP_X   = [PLATE_X - RUN, PLATE_X1 + RUN];
BASE_X  = GAP_X[0] - APERTURE[0] - T1_STACK[0] - T1_STACK[1];   // the -X packages' base
LEAD_X  = [BASE_X - LEAD_RUN - 1.5, BASE_X - LEAD_RUN];         // where their leads turn out
// The block ends at the lead slot, open toward -X: each -X package goes in from
// the half's inside along its beam, and its leads leave through the slot.
READER_X0 = LEAD_X[0];
assert(READER_X0 >= X_MORPH, "the reader stands in the blend, not the cylinder");

// --- W, the wire gallery and its channels -------------------------------------------
// The gallery: a drum about J4 over the axle's back, GAL_R inside, on the floor.
GAL_R    = 8;
GAL_HOLE = CF_ROD_ID + 0.5;                        // the floor's hole over the rod's bore
CH_D     = 4.5;                                    // each channel's depth into half B from the split
WIRE_ZC  = GAL_Z[1] + WIRE_H / 2;                // the channels' centre height along the top
// Each channel is WIRE_H high and CH_D deep, open on the split: half B's groove, which
// half A's face closes. The ducts inside the cover that carry them have JOINT_MIN_WALL
// walls and floors.
DUCT_HW  = CH_D + JOINT_MIN_WALL;                  // a duct, either side of the split
// W1, the tool wires: out of the gallery toward -X, through the cap, and down inside the
// KEEL to Body B's Ø8 wire hole. The channel's path stands SP_OFF off the mushroom's
// profile, its inside corners rounded by SP_ROUND: over the cap's back, round the rim, in
// under it and down the stem.
SP_OFF   = WIRE_H / 2 + 0.25;
SP_ROUND = 3;
SP_PATH  = offset(offset(offset(MUSH_OUT, r = SP_OFF, closed = true, $fn = 48),
                         r = SP_ROUND, closed = true, $fn = 48), r = -SP_ROUND, closed = true, $fn = 48);
// (x, z) in the plane of the split. SP_ARC runs down that path from WIRE_ZC to J5's height;
// W1_PATH, the channel, comes to it out of the gallery through the cap at WIRE_ZC and
// leaves it in through the stem to the wire hole.
SP_ARC  = concat([[-half_w(SP_PATH, WIRE_ZC), WIRE_ZC]],
                 [for (p = reverse(sort([for (q = SP_PATH) if (q.x > 0 && q.y > 0 && q.y < WIRE_ZC) q], idx = 1))) [-p.x, p.y]],
                 [[-half_w(SP_PATH, 0), 0]]);
W1_PATH = concat([[-(GAL_R - 2), WIRE_ZC]], SP_ARC, [[-(BORE_R - 1), 0]]);
// The KEEL: the back's profile, at -X, grown to the convex hull of the mushroom and of the
// channel KEEL_ENC round (no higher than the top), down to a 45 deg foot onto the stem
// under the channel's turn, so it fills in under the cap's rim. Revolved at -X, it is
// the hull out to KEEL_A[0] each side, and blends back level by level to the mushroom by
// KEEL_A[1], as the front blends to the cylinder (user, 2026-11-10: the wires inside the
// cover's shape, not on it). KEEL_ENC holds a wall round the channel and a second where
// the round keel's sides fall off the split, CH_D out.
KEEL_ENC = WIRE_H / 2 + 2 * JOINT_MIN_WALL;
KEEL_A   = [20, 34];
KEEL_N   = 68;                                     // its stations about J4
KEEL_EPS = 0.05;                                   // its edges stand this far inside the form
KEEL_ENC_PTS = [for (p = SP_ARC, k = [0 : 15]) let(q = [-p.x, p.y] + KEEL_ENC * [cos(22.5 * k), sin(22.5 * k)]) [q.x, min(q.y, R_OUT)]];
KEEL_Z0  = SP_ARC[len(SP_ARC) - 1].y - KEEL_ENC - (-SP_ARC[len(SP_ARC) - 1].x + KEEL_ENC - (BORE_R + COVER_WALL));
KEEL_PTS = concat(KEEL_ENC_PTS, [for (p = MUSH_OUT) if (p.x >= 0 && p.y >= KEEL_Z0) p],
                  [[BORE_R + COVER_WALL, KEEL_Z0], [0, KEEL_Z0], [0, R_OUT]]);
KEEL_2D  = [for (i = hull2d_path(KEEL_PTS)) KEEL_PTS[i]];
assert(max([for (p = KEEL_2D) p.y]) <= R_OUT + 1e-9, "the keel stands over the top");
assert(SP_OFF - WIRE_H / 2 > 0, "the tool wires' channel runs into the cap's skin");
assert(asin((CH_D + JOINT_MIN_WALL) / (BORE_R + COVER_WALL)) <= KEEL_A[0], "the keel's full width does not cover the channel");
assert(KEEL_A[1] <= 180 - max([for (a = COVER_SCREW_ANG) if (a < 180) a]) - 6, "the keel's blend runs into a cover screw");
// W2, the detectors' leads: out of the gallery toward +X along the top, then round the
// inside of the cylinder about J5, in the plane x = SENSE_X, down to the reader's lead slot.
SENSE_X  = READER_X0 + 0.5 - WIRE_H / 2;           // the round's channel overlaps the lead slot by 0.5
SENSE_A  = [0, 90];                                // the round, from +Y toward +Z
assert(SENSE_X - WIRE_H / 2 - JOINT_MIN_WALL >= X_MORPH - 0.5, "the sensor wires' round about J5 starts in the blend");
// W3, the emitters' leads: from under the Reader Cap at the end face back along a TUNNEL in
// half B's reader, over the plate's rim and under the skin, to the lead slot. The plate's
// gap stops RUN over its rim, so the tunnel has a floor, JOINT_MIN_WALL, under it.
TUN_R    = [PLATE[0] + RUN + JOINT_MIN_WALL, R_OUT - JOINT_MIN_WALL];
TUN_A    = 4;                                      // +- about +Y, between the beams
assert(TUN_R[1] - TUN_R[0] >= 1.5, "the emitters' tunnel is too low for their leads");
// Each beam's widest bore (the flange's) stands JOINT_MIN_WALL off the tunnel's nearest corner.
for (a = READER_ANG) let(c = READER_R * [cos(a), sin(a)], s = a < 0 ? -1 : 1, p = TUN_R[0] * [cos(s * TUN_A), sin(s * TUN_A)])
    assert(norm(p - c) - T1_STACK[2] / 2 >= JOINT_MIN_WALL, "the emitters' tunnel runs too near a T-1 bore");

// --- S1, S2: the cover screws (diff_params.scad, DIFF COVER SCREWS) -------------
// Each socket head seats COVER_SCREW_SINK down in the stem's skin, which stays flush.
STEM_R  = BORE_R + COVER_WALL;
assert(cover_screw_face_r() == STEM_R - COVER_SCREW_SINK, "the cover screws' heads are not seated in the stem's skin");
function half_screws() = [for (a = COVER_SCREW_ANG) if ((a < 180) == (half() == "B")) a];

// --- K, the Reader Cap (#730-005, 730-005_ReaderCap.scad) ------------------------------
// The emitters' legs leave half B's end face and stand past it, outside the Tool
// Interface's sweep, before they bend into the tunnel (W3). The cap covers them and the
// end face's bores (user, 2026-11-10): a sector about +Y, CAP_L past the end face, its
// outside the cylinder's and open underneath over the Tool Interface's sweep. Two ears
// run back from its skin into pads let into half B's skin, flush, each held by an M2
// socket-head screw, radial, into a nut slid into a boss inside half B.
CAP_L     = 3.5;
CAP_R0    = TI_LOBE_R + RUN;
EAR_A     = READER_SPAN + 3;                       // the ears, +- about +Y
EAR_T     = 1.2;                                   // an ear's thickness, and its pad's depth less SLIP
EAR_HA    = 3 / R_OUT * 180 / PI;                  // an ear's half width, as an angle
CAP_A     = EAR_A + EAR_HA;                        // the cap's edges, +- about +Y
CAP_SIDE  = JOINT_MIN_WALL / CAP_R0 * 180 / PI;    // its side walls, as an angle at their inside
CAP_SCREW = ["M2", 4];
// Each head seats on a flat spot-faced into its ear, CAP_SEAT under the outside on the
// screw's axis, deep enough that the head's counterbore is flat all round.
CAP_SEAT  = 0.1;
assert(R_OUT - sqrt(R_OUT ^ 2 - fastener_cbore_d(CAP_SCREW[0]) ^ 2 / 4) <= CAP_SEAT, "a cap screw's spot face is not flat all round");
assert(EAR_T - CAP_SEAT >= JOINT_MIN_WALL, "an ear is too thin under its screw's head");
// Each screw's axis along J5: its nut, flats along J5, JOINT_MIN_WALL inside the end face.
EAR_X     = END_X - JOINT_MIN_WALL - nut_trap_af(CAP_SCREW[0]) / 2;
EAR_X0    = EAR_X - fastener_cbore_d(CAP_SCREW[0]) / 2 - JOINT_MIN_WALL;   // an ear's -X end
PAD_R     = R_OUT - EAR_T - SLIP;                  // a pad's floor
// The nut's pocket, radially: JOINT_MIN_WALL under the pad; the screw's head on the ear.
CAP_NUT_R = [PAD_R - JOINT_MIN_WALL - nut_trap_depth(CAP_SCREW[0]), PAD_R - JOINT_MIN_WALL];
CAP_BOSS_HA = 9;                                   // a boss, +- this about its ear
assert(R_OUT - CAP_SEAT - CAP_SCREW[1] >= CAP_NUT_R[0] - JOINT_MIN_WALL / 2, "a cap screw's point runs past its hole in the boss's floor");
assert(CAP_NUT_R[1] - (R_OUT - CAP_SEAT - CAP_SCREW[1]) >= 0.8 * fastener_nut_h(CAP_SCREW[0]), "a cap screw engages too little of its nut");
assert(EAR_X - nut_trap_af(CAP_SCREW[0]) / 2 >= GAP_X[1], "a cap nut stands in the plate's running clearance");
assert((EAR_A - joint_hex_r(nut_trap_af(CAP_SCREW[0])) / CAP_NUT_R[0] * 180 / PI
        - max([for (a = READER_ANG) abs(a)]) - T1_STACK[2] / 2 / READER_R * 180 / PI) * PI / 180 * READER_R >= JOINT_MIN_WALL,
       "a cap nut stands too near a T-1 bore");

// --- T1, the seam ------------------------------------------------------------------
TG_RIB    = 3.4;           // the skin's thickness under the tongue
TG_W      = 1.0;           // the tongue's thickness, across the skin
TG_L      = 1.5;           // how far it stands out of half A's face
TG_RIB_HW = 3.0;           // the rib, either side of the split
TG_X0     = SENSE_X + WIRE_H / 2 + JOINT_MIN_WALL + 1;   // in front of the sensor wires' duct
// Where the tongue does not run, along J5: over the plate's rim.
TG_SKIP   = [[PLATE_X - RUN - 1, PLATE_X1 + RUN + 1]];
assert((TG_RIB - TG_W) / 2 - SLIP >= JOINT_MIN_WALL, "the tongue's groove leaves its walls too thin");
assert(TG_RIB_HW >= SPLIT_GAP / 2 + TG_L + SLIP + JOINT_MIN_WALL, "the groove runs out of the rib");
assert(R_OUT - TG_RIB >= AX_BACK + RUN, "the seam's rib stands in the axle's running clearance");

// --- Shapes ------------------------------------------------------------------
module about_j5(r, x0, x1) translate([x0, 0, 0]) rotate([0, 90, 0]) cylinder(r = r, h = x1 - x0, $fn = REV_FN);
// A sector about J5, angles from +Y toward +Z.
module j5_sector(r0, r1, a0, a1, x0, x1) translate([x0, 0, 0]) rotate([0, 90, 0]) rotate([0, 0, 90])
    linear_extrude(x1 - x0) polygon(concat(
        [for (a = [a0 : (a1 - a0) / 16 : a1]) r1 * [cos(a), sin(a)]],
        [for (a = [a1 : (a0 - a1) / 16 : a0]) r0 * [cos(a), sin(a)]]));
// It stops inside the shell's skin, so it shares no face with it.
module reader_block() j5_sector(READER_IN, R_OUT - COVER_WALL / 2, -READER_SPAN, READER_SPAN, READER_X0, END_X - COVER_WALL / 2);

// What the cover keeps clear of. Body B, grown by SLIP and revolved whole about J4, as if
// its collar were not cut back on the column's side (that side is the gears' to turn in):
// the barrel, the shoulder the stem stands on, the collar, its cone and the rim, and
// everything below; and the chimney between its flats. The barrel's runs on up to the
// cap's underside, so the stem's bore stays SLIP off the barrel's top edge too.
module body_b_keepout() {
    rotate_extrude($fn = REV_FN) polygon([[0, FACE_Z], [BORE_R, FACE_Z], [BORE_R, SEAT_Z],
        [COLLAR[0][0] + SLIP, SEAT_Z],
        [COLLAR[0][0] + SLIP, COLLAR[1][1] + SLIP * (sqrt(2) - 1)],
        [COLLAR[2][0] + SLIP, COLLAR[2][1] + SLIP * (sqrt(2) - 1)],
        [COLLAR[3][0] + SLIP, COLLAR[3][1] + SLIP], [COLLAR[4][0] + SLIP, COLLAR[3][1] + SLIP],
        [COLLAR[4][0] + SLIP, FLOOR_Z - 1], [60, FLOOR_Z - 1], [60, -100], [0, -100]]);
    intersection() {
        translate([-1, -(FLAT_Y + SLIP), SEAT_Z - 5]) cube([FLAT_X + SLIP + 1, 2 * (FLAT_Y + SLIP), 30]);
        translate([-1, 0, 0]) rotate([0, 90, 0]) cylinder(r1 = TOE_C + 1 + SLIP * sqrt(2), r2 = TOE_C - FLAT_X - SLIP + SLIP * sqrt(2), h = FLAT_X + 1 + SLIP, $fn = REV_FN);
    }
}
// The parts that turn inside, grown by RUN: the axle and the rod about J4; the Split Gear
// about J5 (its crown, the Top's collar out to the plate, the plate, and the hub and the
// Top's base out to the Tool Interface's face); and the shaft's crown about J4, below C.
SPLIT_2D = [[0, TOE_D], [BEVEL_INNER_TIP.x, TOE_D], [CROWN_R, RING_Z],
            [TOP_COLLAR_R, bevel_z(BEVEL_HEEL, TOP_COLLAR_R) * -1], [TOP_COLLAR_R, PLATE_X],
            [PLATE[0], PLATE_X], [PLATE[0], PLATE_X1], [HUB_R, PLATE_X1], [HUB_R, TI_X], [0, TI_X]];
module axle_keepout() rotate_extrude($fn = REV_FN) intersection() {
    offset(r = RUN, $fn = 24) polygon(AXLE_2D);
    translate([0, -100]) square([100, 200]);
}
module split_keepout() rotate([0, 90, 0]) rotate([0, 0, 90]) rotate_extrude($fn = REV_FN) intersection() {
    offset(r = RUN, $fn = 24) polygon(SPLIT_2D);
    translate([0, -100]) square([100, 200]);
}
module shaft_keepout() rotate_extrude($fn = REV_FN) offset(r = RUN, $fn = 24) polygon(crown_zone());

// W: what the gallery and the channels inside the cover are cut from, both halves, kept to
// the skin's inner half: the drum about J4; the ducts along the split, back through the
// cap and forward to SENSE_X; and the round about J5 there, down to the reader. Each
// stands from the floor's underside, CAVITY_LAP under it so that the axle's cut makes it.
module wire_block() let(z0 = GAL_Z[0] - CAVITY_LAP, x_back = -half_w(MUSH_OUT, WIRE_ZC) - 1,
                        x_front = SENSE_X + WIRE_H / 2 + JOINT_MIN_WALL) intersection() {
    form(COVER_WALL / 2);
    union() {
        translate([0, 0, z0]) cylinder(r = GAL_R + JOINT_MIN_WALL, h = R_OUT - z0, $fn = REV_FN);
        translate([x_back, -DUCT_HW, z0]) cube([x_front - x_back, 2 * DUCT_HW, R_OUT - z0]);
        j5_sector(GAL_Z[0], R_OUT, SENSE_A[0] - 4, SENSE_A[1], SENSE_X - WIRE_H / 2 - JOINT_MIN_WALL, x_front);
    }
}
// A path in the plane of the split, (x, z), swept as a hull of shapes from point to point.
module along(path) for (i = [0 : len(path) - 2]) hull() {
    translate([path[i].x, 0, path[i].y]) children();
    translate([path[i + 1].x, 0, path[i + 1].y]) children();
}
// The channel's section: WIRE_H high, open on the split and rounded at its floor CH_D in.
module channel_section() hull() {
    rotate([-90, 0, 0]) cylinder(d = WIRE_H, h = CH_D - WIRE_H / 2, $fn = 24);
    translate([0, CH_D - WIRE_H / 2, 0]) sphere(d = WIRE_H, $fn = 24);
}
// The keel, as a shell from KEEL_EPS inside the form's outside out to the keel's: per
// station about J4 a loop up the outside, level by level, and back down COVER_WALL / 2
// inside the form, within the skin. Where the blend has run out, the loop lies in the skin.
function keel_s(a) = let(f = abs(a - 180)) f <= KEEL_A[0] ? 1 : f >= KEEL_A[1] ? 0
    : 1 - smooth((f - KEEL_A[0]) / (KEEL_A[1] - KEEL_A[0]));
module keel() let(zs = levels(0), wm = [for (z = zs) half_w(MUSH_OUT, z)], wk = [for (z = zs) half_w(KEEL_2D, z)])
    vnf_polyhedron(vnf_vertex_array([for (i = [0 : KEEL_N]) let(a = 180 - KEEL_A[1] + 2 * KEEL_A[1] * i / KEEL_N, s = keel_s(a))
        [for (p = concat([for (k = [0 : N_Z - 1]) [wm[k] - KEEL_EPS + s * max(0, wk[k] - wm[k] + KEEL_EPS), zs[k]]],
                         [for (k = [N_Z - 1 : -1 : 0]) [max(JOINT_MIN_WALL, wm[k] - COVER_WALL / 2), zs[k]]]))
            [p.x * cos(a), p.x * sin(a), p.y]]], col_wrap = true, caps = true));
// The gallery's room and the floor's hole over the rod's bore; W1 down the keel; W2 along
// the top and round to the lead slot; and (half B) W3's tunnel, from the end face to the
// slot.
module wire_cuts() {
    translate([0, 0, GAL_Z[1]]) cylinder(r = GAL_R, h = WIRE_H, $fn = REV_FN);
    translate([0, 0, GAL_Z[0] - 1]) cylinder(d = GAL_HOLE, h = GAL_FLOOR + 1 + JOINT_LAP, $fn = 32);
    along(W1_PATH) channel_section();
    translate([GAL_R - 2, 0, GAL_Z[1]]) cube([SENSE_X + WIRE_H / 2 - (GAL_R - 2), CH_D, WIRE_H]);
    j5_sector(GAL_Z[1], Z_TOP_IN, SENSE_A[0], SENSE_A[1], SENSE_X - WIRE_H / 2, SENSE_X + WIRE_H / 2);
    if (half() == "B") j5_sector(TUN_R[0], TUN_R[1], -TUN_A, TUN_A, LEAD_X[0], END_X + 1);
}

// K on half B: each ear's pad, let into the skin SLIP round the ear; and inside, under the
// pad, each ear's boss, with its nut's pocket, the nut slid in from the boss's far side
// (away from the reader), and the screw's hole on down past the nut.
function ear_sl() = SLIP / R_OUT * 180 / PI;
module ear_pads() for (s = [-1, 1])
    j5_sector(PAD_R, R_OUT + 1, s * EAR_A - EAR_HA - ear_sl(), s * EAR_A + EAR_HA + ear_sl(), EAR_X0 - SLIP, END_X + 1);
module ear_bosses() for (s = [-1, 1])
    j5_sector(CAP_NUT_R[0] - JOINT_MIN_WALL, R_OUT - COVER_WALL / 2, s * EAR_A - CAP_BOSS_HA, s * EAR_A + CAP_BOSS_HA,
              EAR_X0 - SLIP - JOINT_MIN_WALL, END_X - COVER_WALL / 2);
module ear_screw_hole(r0) for (s = [-1, 1]) rotate([s * EAR_A, 0, 0]) translate([EAR_X, R_OUT + 1, 0]) rotate([90, 0, 0])
    cylinder(d = fastener_clear_d(CAP_SCREW[0]), h = R_OUT + 1 - r0, $fn = 24);
module ear_cuts() {
    ear_pads();
    ear_screw_hole(CAP_NUT_R[0] - JOINT_MIN_WALL / 2);
    for (s = [-1, 1]) rotate([s * EAR_A, 0, 0]) translate([EAR_X, CAP_NUT_R[1], 0]) rotate([-90, 0, 0]) rotate(-90 * s)
        nut_trap(CAP_SCREW[0], side_slot = CAP_BOSS_HA * PI / 180 * CAP_NUT_R[1] + 1);
}

// The Reader Cap (#730-005), in this frame: the sector past the end face, SLIP off it, with
// its skin, end wall and side walls round the open cavity; and its ears, back over the
// pads, each with its screw's hole and spot face.
module reader_cap() difference() {
    union() {
        j5_sector(CAP_R0, R_OUT, -CAP_A, CAP_A, END_X + SLIP, END_X + CAP_L);
        for (s = [-1, 1]) j5_sector(R_OUT - EAR_T, R_OUT, s * EAR_A - EAR_HA, s * EAR_A + EAR_HA, EAR_X0, END_X + SLIP + JOINT_LAP);
    }
    j5_sector(CAP_R0 - 1, R_OUT - COVER_WALL, -CAP_A + CAP_SIDE, CAP_A - CAP_SIDE, END_X, END_X + CAP_L - JOINT_MIN_WALL);
    ear_screw_hole(R_OUT - EAR_T - 1);
    for (s = [-1, 1]) rotate([s * EAR_A, 0, 0]) translate([EAR_X, R_OUT - CAP_SEAT, 0]) rotate([-90, 0, 0])
        cylinder(d = fastener_cbore_d(CAP_SCREW[0]), h = 1, $fn = 32);
}
// Its two screws, tightened, and their nuts, drawn up onto their pockets' outer faces.
module reader_cap_hardware() for (s = [-1, 1]) rotate([s * EAR_A, 0, 0]) {
    translate([EAR_X, R_OUT - CAP_SEAT, 0]) rotate([-90, 0, 0]) screw(CAP_SCREW[0], CAP_SCREW[1], "socket", $fn = 24);
    translate([EAR_X, CAP_NUT_R[1], 0]) rotate([90, 0, 0]) rotate(90) nut(CAP_SCREW[0]);
}
// Half B carries the gallery's whole floor, so that half A comes off and leaves the wires
// on it: the floor runs on across the split under half A's drum, slotted toward -Y over
// the rod's bore so that half B slides on and off past the wires, and half A is cut back
// SLIP off it.
module floor_room() translate([0, 0, GAL_Z[0] - 1])
    cylinder(r = GAL_R + JOINT_MIN_WALL + SLIP, h = GAL_FLOOR + 1 + SLIP, $fn = REV_FN);
module floor_b() difference() {
    intersection() {
        translate([0, 0, GAL_Z[0]]) cylinder(r = GAL_R + JOINT_MIN_WALL, h = GAL_FLOOR, $fn = REV_FN);
        translate([-50, -50, GAL_Z[0] - 1]) cube([100, 50 + SPLIT_GAP / 2 + 0.2, GAL_FLOOR + 2]);
    }
    hull() for (y = [0, -(GAL_R + 2)]) translate([0, y, GAL_Z[0] - 1]) cylinder(d = GAL_HOLE, h = GAL_FLOOR + 2, $fn = 32);
}

// S: each screw's counterbore, from its seat COVER_SCREW_SINK down in the skin, run on out
// past anything of the blend's swell so the key reaches the head; and its clearance hole
// through the skin.
module screw_cuts() for (a = half_screws()) rotate(a) translate([STEM_R + 6, 0, COVER_SCREW_Z]) rotate([0, 90, 0])
    bolt_hole(COVER_SCREW_SIZE, 6 + COVER_WALL + 1, COVER_SCREW_HEAD, cbore_depth = 6 + COVER_SCREW_SINK, $fn = 32);

// R1's cuts, made through the whole half: the gap the plate runs in, up to RUN over its
// rim, and per beam the -X package (aperture, body, flange, legs), the +X package (body,
// flange, open through the end wall); and the slot behind the -X packages, inside the
// skin, that their leads and W3's turn up in to W2.
module reader_cuts() {
    j5_sector(HUB_R, PLATE[0] + RUN, -READER_SPAN - 1, READER_SPAN + 1, GAP_X[0], GAP_X[1]);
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
    j5_sector(READER_R - 2, Z_TOP_IN, min(READER_ANG) - 6, max(READER_ANG) + 6, LEAD_X[0], LEAD_X[1]);
}

// T1 in the plane y = 0, (x, z): the form's outside there (the back's half profile at
// x <= 0, the level top and the end wall beyond), a band of it `d0` to `d1` in from the
// outside, and where along the seam the tongue runs, `e` short at each end.
module seam_out_2d() union() {
    polygon([for (p = MUSH_OUT) if (p.x <= 0) p]);
    translate([-JOINT_EPS, Z_FOOT]) square([END_X + JOINT_EPS, R_OUT - Z_FOOT]);
}
module seam_band_2d(d0, d1, e = 0) intersection() {
    difference() {
        offset(delta = -d0) seam_out_2d();
        offset(delta = -d1) seam_out_2d();
    }
    difference() {
        translate([TG_X0 + e, 0]) square([END_X - TG_X0 - e, 100]);
        for (s = TG_SKIP) translate([s[0] - e, -1]) square([s[1] - s[0] + 2 * e, 101]);
    }
}
module seam_extrude(y0, y1) translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0, convexity = 4) children();
module seam_rib() seam_extrude(-TG_RIB_HW, TG_RIB_HW) seam_band_2d(COVER_WALL - JOINT_LAP, TG_RIB);
// The tongue stops SLIP short of the groove's ends.
module tongue() seam_extrude(-SPLIT_GAP / 2 - 1, -SPLIT_GAP / 2 + TG_L)
    seam_band_2d((TG_RIB - TG_W) / 2, (TG_RIB + TG_W) / 2, SLIP);
module groove() seam_extrude(SPLIT_GAP / 2 - 1, -SPLIT_GAP / 2 + TG_L + SLIP)
    seam_band_2d((TG_RIB - TG_W) / 2 - SLIP, (TG_RIB + TG_W) / 2 + SLIP);

// Everything cut from the cover, both halves.
module cover_cuts() {
    body_b_keepout();
    axle_keepout();
    split_keepout();
    shaft_keepout();
    wire_cuts();
    screw_cuts();
    if (half() == "B") { reader_cuts(); ear_cuts(); }
}

module cover_whole() difference() {
    union() {
        difference() {
            intersection() {
                union() { form(0); keel(); }
                translate([-100, -100, Z_FOOT]) cube([200, 200, 100]);
            }
            form(COVER_WALL + CAVITY_LAP);
        }
        seam_rib();
        wire_block();
        if (half() == "B") { reader_block(); ear_bosses(); }
    }
    cover_cuts();
}

module diff_cover_half() {
    difference() {
        intersection() {
            cover_whole();
            translate([-100, half() == "B" ? SPLIT_GAP / 2 : -100 - SPLIT_GAP / 2, -100]) cube([200, 100, 200]);
        }
        if (half() == "A") floor_room();
    }
    if (half() == "A") difference() { tongue(); cover_cuts(); }
    else floor_b();
}

// Half B's groove is cut after the split: it is the one cut that differs by half.
module diff_cover_part() if (half() == "B") difference() { diff_cover_half(); groove(); } else diff_cover_half();

// The cover's four screws and the Reader Cap's two, and their nuts, tightened, in this frame.
module diff_cover_hardware() { cover_screw_hardware(); reader_cap_hardware(); }


if (half() == "cap") reader_cap(); else diff_cover_part();
