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
//     W1  tool      back level under the roof, then straight down the back inside the
//                   KEEL, a bead over it on half B's side that half A's lip closes, its
//                   section a C lofted along the channel and filleted onto the cover; at
//                   the foot its walls turn level into Body B's Ø8 wire hole and its sides
//                   funnel out to it across the split, the bead turning to an O round the
//                   funnel that carries half A's side of it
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
//   T2  keel seam   a tongue on half A's lip in a groove in the keel, beside W1 down
//                   the back's straight run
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
// the hub's bore, except over the plate's rim (TG_SKIP). Down the back, T2 holds half
// A's lip on the keel. Elsewhere, over the gallery, the cap's slope, round the keel's
// turns and down the stem, the halves meet face to face, held by the screws.
//
// FITS (../print_fit.scad, through diff_params.scad):
//   - The stem's bore stands SLIP off the barrel, its foot on Body B's shoulder,
//     and the skin's lower edges SLIP off the collar.
//   - Everything that turns inside it stands RUN off.
//   - Each tongue stands SLIP inside its groove at both walls, its tip and its ends.
//   - Half A stands SLIP off half B's floor, round its rim and over it.
//   - The halves' faces stand PRESS apart (SPLIT_GAP): each half is located by its own stem,
//     not by the other (007.2 § Print fits).
//   - The Reader Cap stands SLIP off the end face, and its ears SLIP inside their pads.
//   - R1's bores take the T-1 bodies at the press class; the flange's
//     counterbore keeps its size and its flat keys the package (photo_shroud.scad).
//
// WALLS. COVER_WALL everywhere it is a skin; the tongue's groove, the gallery's
// floor and drum, the ducts round the channels, the tunnel's floor and roof, the keel's
// groove, and the cap's walls and its nuts' bosses have JOINT_MIN_WALL; the keel round
// W1, KEEL_WALL, its funnel included; half A's lip, KEEL_LIP less half the split
// (asserted below where they are not that by construction). Body B's side of each screw (the
// nut's pocket in its barrel wall) is asserted in diff_params.scad.
//
// PRINT. Each half stands on its end wall's outer face (x = END_X), the dome up.
// The cylinder's skin, the tongue and the groove then rise as walls, and the T-1
// bores and the emitters' seats are vertical and round. What overhangs: the
// reader's -X prong over the plate's gap, 5.25 mm in from the shell; the cap's
// underside; and the back's crown. Each takes tree supports inside the half, the
// prong's pulled out through the gap's open ends. The screws' counterbores and holes,
// the cap's nuts' slots and the channels' roofs, WIRE_H across, run horizontal and
// bridge; the keel, at the top of the print, needs none, and W1's crest side arches over it.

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

SPLIT_GAP  = PRESS;        // between the halves' faces: each half is located by its own stem (007.2 § Print fits)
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
STEM_R  = BORE_R + COVER_WALL;                     // the stem's outside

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
function levels(d, n = N_Z) = let(r = R_OUT - d, a0 = asin(Z_BOT / r)) [for (k = [0 : n - 1]) r * sin(a0 + (90 - a0) * k / n)];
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
// W1, the tool wires (user, 2026-11-10: straighter and wider, along the outside's contour):
// out of the gallery toward -X under the roof, then down inside the KEEL to Body B's Ø8
// wire hole. Along the top it is WIRE_H high; from the top's corner on, W1_H. It is W1_D
// deep into half B.
W1_H      = 5;
W1_D      = 5;
DUCT_HW  = max(CH_D, W1_D) + JOINT_MIN_WALL;       // a duct, either side of the split
// Its path, (x, z) in the plane of the split, stands W1_OFF off the convex hull of the back's
// profile and of the bend: so it runs level under the roof, round W1_TOP_R onto the cap's
// slope, round the rim, and straight down past the cap's underside toward the bend
// (W1_BEND, W1_BEND_R), which sets where that run ends. Each of its turns bends the wires
// gently. Short of the run's foot the mouth takes over (W1_TOP_BZ, W1_FOOT_BZ).
W1_OFF    = W1_H / 2 + 0.25;
W1_TOP_R  = 6;
W1_BEND_R = W1_OFF + 1.25;
W1_BEND   = [STEM_R, W1_BEND_R];                   // (r, z): the path meets J5's height on the stem's skin
W1_HULL_PTS = concat([for (p = MUSH_OUT) if (p.x >= 0 && p.y >= W1_BEND.y) p],
                     [for (k = [0 : 23]) W1_BEND + (W1_BEND_R - W1_OFF) * [cos(15 * k), sin(15 * k)]],
                     [[0, W1_BEND.y]]);
W1_OUT  = offset([for (i = hull2d_path(W1_HULL_PTS)) W1_HULL_PTS[i]], r = W1_OFF, closed = true, $fn = 144);
W1_ARC  = concat([[-half_w(W1_OUT, WIRE_ZC), WIRE_ZC]],
                 [for (p = reverse(sort([for (q = W1_OUT) if (q.x > W1_BEND.x - 0.01 && q.y > -0.01 && q.y < WIRE_ZC) q], idx = 1))) [-p.x, p.y]]);
W1_RAW  = round_corners(concat([[-(GAL_R - 2), WIRE_ZC]], W1_ARC, [[-(BORE_R - 1), 0]]),
                        radius = concat([0, W1_TOP_R], [for (p = W1_ARC) 0]), closed = false, $fn = 144);
// The straight run down the back: W1_RAW's segment that falls more than 1 mm, from its top to
// its foot; the way down it, and the normal out from the cover.
W1_RUN_I = max([for (i = [0 : len(W1_RAW) - 2]) if (W1_RAW[i + 1].y < W1_RAW[i].y - 1) i]);
W1_RUN   = [W1_RAW[W1_RUN_I], W1_RAW[W1_RUN_I + 1]];
W1_DN    = unit(W1_RUN[1] - W1_RUN[0]);
W1_RUN_N = [W1_DN.y, -W1_DN.x];
// The mouth (user, 2026-11-10): seen from -Y, each of the channel's walls runs on level out of
// Body B's wire hole, a circle W1_MOUTH_R about J5, from its top and from its foot, and turns
// up into its own wall of the run: the top's late and tightly, the foot's early and gently,
// tightening until it meets the run. Each is a cubic from the hole's edge at the stem's bore,
// level, to its wall of the run W1_Q_UP above the run's foot, along the run; its arms are how
// far it holds level and how late it meets the run.
W1_MOUTH_R = BODY_B_WIRE_R;
W1_Q_UP    = 3;
W1_Q       = W1_RUN[1] - W1_Q_UP * W1_DN;
// s: -1 the top, the cover's side; 1 the foot, outside.
function w1_wall_bz(s, arms) = let(q = W1_Q + s * W1_H / 2 * W1_RUN_N)
    [[-BORE_R, -s * W1_MOUTH_R], [-BORE_R - arms[0], -s * W1_MOUTH_R], q + arms[1] * W1_DN, q];
W1_TOP_BZ  = w1_wall_bz(-1, [2, 1.5]);
W1_FOOT_BZ = w1_wall_bz(1, [6, 4]);
W1_N_M     = 40;                                   // the mouth's stations
// The path the channel and the keel are swept along to the mouth: the same, taken every
// W1_STEP, so the sweep turns evenly round the bends (user, 2026-11-10: smooth inside and out).
W1_STEP = 0.4;
W1_PATH = resample_path(concat([for (i = [0 : W1_RUN_I]) W1_RAW[i]], [W1_Q]), spacing = W1_STEP, closed = false);
W1_LEN  = path_length(W1_PATH);
W1_S    = W1_LEN * path_length_fractions(W1_PATH, closed = false);   // each point's distance along it
// Its unit tangent at each point, and its normal out from the cover.
function w1_t(j) = let(n = len(W1_PATH)) unit(W1_PATH[min(j + 1, n - 1)] - W1_PATH[max(j - 1, 0)]);
function w1_n(j) = let(t = w1_t(j)) [t.y, -t.x];
// Its height: WIRE_H along the top, rising to W1_H round the top's corner over W1_RAMP,
// and never so high that the roof over it is thinner than COVER_WALL.
W1_RAMP  = W1_TOP_R;
W1_S_TOP = max([for (j = [0 : len(W1_PATH) - 1]) if (W1_PATH[j].y > WIRE_ZC - 0.01) W1_S[j]]);
function w1_ramp(j) = smooth(min(1, max(0, (W1_S[j] - W1_S_TOP) / W1_RAMP)));
function w1_h(j) = let(n = w1_n(j), roof = n.y > 0.01 ? 2 * (R_OUT - COVER_WALL - W1_PATH[j].y) / n.y : W1_H)
    min(W1_H, roof, WIRE_H + (W1_H - WIRE_H) * w1_ramp(j));
assert(W1_OFF - W1_H / 2 > 0, "the tool wires' channel runs into the cap's skin");
assert(WIRE_ZC + WIRE_H / 2 + COVER_WALL <= R_OUT + 1e-9, "the tool wires' channel has too little roof along the top");
// The KEEL: what carries W1 outside the cover's shape, a bead round the channel, the channel
// being the bead less its wall (user, 2026-11-11: the channel and its bead as sections lofted
// along the path and filleted onto the cover). In each station's plane, (u, y), u out across
// the channel's walls from its middle and y into half B, the bead is a box open toward the
// cover, its outer corners rounded (keel_d()):
//   C  down the path, round the channel: on half B's side KEEL_WALL beside and over it, and on
//      half A's side a lip, KEEL_LIP, that closes the channel's open side (user, 2026-11-10),
//      KEEL_HW either side of KEEL_YC. Its crest stands KEEL_T off the path; along the top it
//      is the cover's top, KEEL_T_TOP off, and its corners are rounded only KEEL_RR_TOP, so
//      that the cap's flat top runs out level onto it; round the top's corner they round to
//      KEEL_HW, a half round, as it turns down the back (user, 2026-11-10).
//   O  round the funnel, KEEL_O_HW either side of the split, so that the bead carries half A's
//      side of the funnel and is round either side of the split there (user, 2026-11-11); its
//      corners rounded KEEL_RR_O.
// It turns from C to O from KEEL_O_LEAD ahead of the funnel to the hole (w1_g). The bead and the
// cover are joined by the smooth minimum of their distances, which fillets the one onto the
// other the same on both halves, KEEL_K wide at most; along the top it narrows with the height
// each side of the bead stands out of the cover, so that it runs on from the cap's rounded edge
// (user, 2026-11-12: no steep walls, and no notch at the top); toward the stem's foot to KEEL_K_FOOT,
// which reaches from the bead's underside down to the stem's foot and no lower, so that nothing
// of it stands below the stem (user, 2026-11-11). Nothing stands over the top. Built level by
// level about J4 (keel()).
KEEL_WALL = JOINT_MIN_WALL + 0.2;
KEEL_LIP  = COVER_WALL;
KEEL_T    = W1_H / 2 + KEEL_WALL;
KEEL_T_TOP = R_OUT - WIRE_ZC;
KEEL_Y    = [-KEEL_LIP, W1_D + KEEL_WALL];
KEEL_YC   = (KEEL_Y[0] + KEEL_Y[1]) / 2;
KEEL_HW   = (KEEL_Y[1] - KEEL_Y[0]) / 2;
KEEL_RR_TOP = 1;
KEEL_O_HW = W1_MOUTH_R + KEEL_WALL;
KEEL_RR_O = 3.5;
KEEL_O_LEAD = 4;
KEEL_K    = 6;                                     // the fillet's width
KEEL_UNDER = -(W1_MOUTH_R + KEEL_WALL);            // the bead's underside, under the mouth's foot
KEEL_K_FOOT = KEEL_UNDER - SEAT_Z - 0.3;
KEEL_K_RISE = 8;                                   // over which it widens to KEEL_K, up from the underside
KEEL_PSI  = 55;                                    // its stations about J4, +- this from -X
KEEL_N    = 280;
KEEL_EPS  = 0.05;                                  // its outside stands this far inside the smooth minimum's
// The stations W1 is swept through, each [its wall on the cover's side, its wall outside, the
// keel's crest's offset from the middle]: along W1_PATH, the crest rising from the top's to
// KEEL_T as the channel grows round the top's corner; then up the mouth's two walls in step;
// and on 1 into the hole. W1_BORE_J is the station at the hole's edge.
W1_ST = concat(
    [for (j = [0 : len(W1_PATH) - 1]) let(n = w1_n(j), h = w1_h(j))
        [W1_PATH[j] - h / 2 * n, W1_PATH[j] + h / 2 * n, KEEL_T_TOP + (KEEL_T - KEEL_T_TOP) * w1_ramp(j)]],
    [for (k = [1 : W1_N_M]) let(t = 1 - k / W1_N_M, i = bezier_points(W1_TOP_BZ, t), o = bezier_points(W1_FOOT_BZ, t))
        [i, o, norm(o - i) / 2 + KEEL_WALL]],
    [[[-(BORE_R - 1), W1_MOUTH_R], [-(BORE_R - 1), -W1_MOUTH_R], W1_MOUTH_R + KEEL_WALL]]);
W1_BORE_J = len(W1_ST) - 2;
W1_C      = [for (st = W1_ST) (st[0] + st[1]) / 2];
W1_CS     = path_length(W1_C) * path_length_fractions(W1_C, closed = false);
// The funnel (user, 2026-11-10: 45 deg, not shallow): over the last W1_MOUTH_R + W1_FUNNEL_K
// along the middle the channel opens out to the hole. Its side in half A falls away from the
// split to the hole's edge, W1_MOUTH_R, at 45 deg, its foot eased onto the split over
// W1_FUNNEL_K either side; its side in half B comes in 1 to the hole's. f is how far open it is.
W1_FUNNEL_K = 1.5;
function w1_f(j) = let(x = W1_MOUTH_R - max(0, W1_CS[W1_BORE_J] - W1_CS[j]))
    (x >= W1_FUNNEL_K ? x : x <= -W1_FUNNEL_K ? 0 : (x + W1_FUNNEL_K) ^ 2 / (4 * W1_FUNNEL_K)) / W1_MOUTH_R;
assert(W1_CS[W1_BORE_J] - W1_CS[len(W1_PATH) - 1] >= W1_MOUTH_R + W1_FUNNEL_K, "the funnel runs back past the mouth into the run");
// How far the bead has turned from C to O at station j.
function w1_g(j) = let(s0 = W1_CS[W1_BORE_J] - W1_MOUTH_R - W1_FUNNEL_K - KEEL_O_LEAD)
    smooth(min(1, max(0, (W1_CS[j] - s0) / (W1_CS[W1_BORE_J] - s0))));
assert(KEEL_LIP - SPLIT_GAP / 2 >= JOINT_MIN_WALL, "half A's lip over the tool wires' channel is too thin");
assert(KEEL_K_FOOT > 0, "the bead's underside stands on the stem's foot");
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
// T2, the keel's seam: half A's lip carries a tongue in a groove in half B, on the cover's side
// of the channel, along the path's straight run down the back (W1_RUN), where the groove clears
// the cap's skin, and no lower than where the mouth's top wall leaves the run; its ends square
// to the run.
KEEL_TG_U = [-(W1_H / 2 + JOINT_MIN_WALL), -(W1_H / 2 + JOINT_MIN_WALL + TG_W + 2 * SLIP)];   // the groove's edges
KEEL_TG_P = W1_RUN;
KEEL_TG_N = W1_RUN_N;
KEEL_TG_S = let(ok = [for (k = [0 : 100]) let(p = KEEL_TG_P[0] + k / 100 * (KEEL_TG_P[1] - KEEL_TG_P[0]))
                      if (point_in_polygon(p + KEEL_TG_U[1] * KEEL_TG_N, MUSH_OUT) < 0) k / 100])
            [min(ok), min(max(ok), 1 - W1_Q_UP / norm(KEEL_TG_P[1] - KEEL_TG_P[0]))];
assert(norm(KEEL_TG_P[1] - KEEL_TG_P[0]) * (KEEL_TG_S[1] - KEEL_TG_S[0]) >= 5, "the keel's tongue is too short to hold the lip");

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
// The sections at each station: [the middle, (x, z); the way out, square to the line of the
// middles; the channel's height, h; the bead's crest, kt; how far the funnel is open, f; how far
// the bead has turned to O, g; its corners' rounding as C]. Between stations each is taken
// pro rata, so a point's station is where it lies along the line of the middles (w1_at()).
W1_SD = let(n = len(W1_ST)) [for (j = [0 : n - 1]) let(t = W1_C[min(j + 1, n - 1)] - W1_C[max(j - 1, 0)])
    [W1_C[j], unit([t.y, -t.x]), norm(W1_ST[j][1] - W1_ST[j][0]), W1_ST[j][2], w1_f(j), w1_g(j),
     j < len(W1_PATH) ? KEEL_RR_TOP + (KEEL_HW - KEEL_RR_TOP) * w1_ramp(j) : KEEL_HW]];
function w1_sd(s) = let(j = min(floor(s), len(W1_SD) - 2), t = s - j, a = W1_SD[j], b = W1_SD[j + 1])
    [for (i = [0 : 6]) i == 1 ? unit(a[1] + t * (b[1] - a[1])) : a[i] + t * (b[i] - a[i])];
// A box's distance at (u, y): its crest at u = kt, open toward -u, hw either side of yc, its two
// outer corners rounded rr.
function rbox_d(u, y, kt, yc, hw, rr) = let(q = [u - (kt - rr), abs(y - yc) - (hw - rr)])
    norm([max(q.x, 0), max(q.y, 0)]) + min(max(q.x, q.y), 0) - rr;
// The bead's distance in the section sd: C turned g of the way to O (by default, the section's).
function keel_d(u, y, sd, g = undef) = let(g = is_undef(g) ? sd[5] : g)
    rbox_d(u, y, sd[3], (1 - g) * KEEL_YC, KEEL_HW + g * (KEEL_O_HW - KEEL_HW), sd[6] + g * (KEEL_RR_O - sd[6]));
// An ellipse's distance about (0, 0), a across u and b across y: near enough by its edge.
function ellipse_d(u, y, a, b) = let(e = (u / a) ^ 2 + (y / b) ^ 2 - 1, g = 2 * norm([u / (a * a), y / (b * b)]))
    e / max(g, 2 / max(a, b));
// The channel's distance: KEEL_WALL inside the bead, h high between its walls and open on the
// split, its corners rounded W1_ROUND; and through the funnel, f of the way open, an ellipse
// across the split, h high and W1_MOUTH_R either side, which is the hole itself where the walls
// reach its top and foot.
W1_ROUND = 0.75;
function w1_d(u, y, sd) = let(h = sd[2], f = sd[4], c = max(smax(keel_d(u, y, sd) + KEEL_WALL, abs(u) - h / 2, W1_ROUND), -y))
    (1 - f) * c + f * ellipse_d(u, y, h / 2, W1_MOUTH_R);
// The smooth maximum of two distances, and the smooth minimum, k wide.
function smax(a, b, k) = let(h = max(k - abs(a - b), 0) / k) max(a, b) + h * h * k / 4;
function smin(a, b, k) = let(h = max(k - abs(a - b), 0) / k) min(a, b) - h * h * k / 4;
// Where fn changes sign between lo (<= 0) and hi (> 0).
function root(fn, lo, hi, n = 24) = n == 0 ? (lo + hi) / 2 :
    let(m = (lo + hi) / 2) fn(m) > 0 ? root(fn, lo, m, n - 1) : root(fn, m, hi, n - 1);
// The channel's section at station j, as W1_N points, so that the points of one section pair
// with the next's and the channel is one swept solid. (A union of hulls between thin slabs left
// faces a float apart, which tore the exported mesh.) Two are where it crosses the split, at
// u+ and u-; W1_NB from the one to the other on half B's side, where its distance is 0 on rays
// at even angles from a point inside it; and the rest on half A's side, below the split at
// even steps between them, flat on it until the funnel opens. Pinned to the split, its
// crossings run straight from station to station: by rays alone, a ray fell on either side of
// a crossing as the funnel turned the outline from C to O, and the swept surface zig-zagged
// across the split, which left the seam's edge ragged. In place, it lies in the plane through
// the station's walls and across the split.
W1_N = 48;
W1_NB = 32;
function w1_station(j) = let(st = W1_ST[j], c = W1_C[j], n = unit(st[1] - st[0]), sd = W1_SD[j], c0 = [0, W1_D / 2],
                             up = root(function(t) w1_d(t, 0, sd), 0, 10), um = -root(function(t) w1_d(-t, 0, sd), 0, 10),
                             a0 = atan2(-c0.y, up - c0.x), a1 = atan2(-c0.y, um - c0.x) + 360,
                             qb = [for (k = [1 : W1_NB - 2]) let(a = a0 + (a1 - a0) * k / (W1_NB - 1), u = [cos(a), sin(a)])
                                       c0 + root(function(t) w1_d(c0.x + t * u.x, c0.y + t * u.y, sd), 0, 10) * u],
                             qa = [for (k = [1 : W1_N - W1_NB]) let(u = um + (up - um) * k / (W1_N - W1_NB + 1))
                                       [u, -root(function(t) w1_d(u, -t, sd), 0, 10)]])
    [for (q = concat([[up, 0]], qb, [[um, 0]], qa)) [c.x + q.x * n.x, q.y, c.y + q.x * n.y]];
assert(max([for (j = [0 : len(W1_ST) - 1]) min([for (p = w1_station(j)) p.y])]) < SPLIT_GAP / 2,
       "W1 stops short of half B's face, which leaves a film over its open side");
// W1 swept through its stations.
function w1_vnf() = vnf_vertex_array([for (j = [0 : len(W1_ST) - 1]) w1_station(j)], col_wrap = true, caps = true, reverse = true);
module w1_channel() vnf_polyhedron(w1_vnf());

// The keel's outside is where the smooth minimum of the cover's distance and the bead's is 0,
// KEEL_EPS inside it, and nowhere over the top. The cover's distance is taken in the plane
// through J4 to the back's profile as form() draws it (KEEL_PROF), its sign by its half width.
KEEL_PROF = concat([for (z = levels(0)) [half_w(MUSH_OUT, z), z]], [[0, R_OUT]]);
KEEL_WM   = [for (p = KEEL_PROF) if (p.x > 0) [p.y, p.x]];
function seg_d(p, a, b) = let(t = max(0, min(1, (p - a) * (b - a) / ((b - a) * (b - a))))) norm(a + t * (b - a) - p);
function prof_d(r, z, ks) = let(d = min([for (k = ks) seg_d([r, z], KEEL_PROF[k], KEEL_PROF[k + 1])]))
    z < R_OUT && r < lookup(z, KEEL_WM) ? -d : d;
// A point's station, from where it lies in the plane through J4, (-r, z), and the line of the
// middles' segments js. (Taken by (x, z), a point on the stem's flank lay past the mouth's
// end; by r, a ray's stations go with r alone.)
function w1_at(p, js) = let(d = [for (j = js) seg_d(p, W1_C[j], W1_C[j + 1])], j = js[min_index(d)], a = W1_C[j], b = W1_C[j + 1])
    j + max(0, min(1, (p - a) * (b - a) / ((b - a) * (b - a))));
// How far the bead has turned from C to O at height z: as far as its section has where the
// channel's floor, and KEEL_WALL under it, lie at that height, so that no point round the
// channel turns further than its own section (O stands less far into half B than C). The bend
// into the mouth has its centre at the stem's flank, near which every section of the bend
// passes, so a point there fell to one station or another from level to level, and took its
// sides from whichever it fell to: by station, the turn left a stepped crease and a speckled
// flank. By height, every point of a level turns alike.
function w1_floor_z(j) = let(sd = W1_SD[j]) sd[0].y + sd[1].y * (sd[2] / 2 + KEEL_WALL);
KEEL_GZ = [for (j = [len(W1_SD) - 2 : -1 : 0]) if (W1_SD[j + 1][5] > 0 && w1_floor_z(j) > w1_floor_z(j + 1)) [w1_floor_z(j), W1_SD[j][5]]];
function keel_gz(z) = lookup(z, KEEL_GZ);
// The bead's distance at p, (x, y, z), its station s: in its section there, turned to O by its
// height, and capped square to the line of the middles at its far end and, along the top, at
// KEEL_X0, where half B's side of it, the further from J4, comes in over the cap's flat top, so
// that the end lies wholly within the cover. (Capped 2 further out, half B's side stood 0.9 out
// of the cap's rounded edge, and its end was a notch in the fillet.)
KEEL_X0 = -sqrt(KEEL_PROF[len(KEEL_PROF) - 2].x ^ 2 - KEEL_Y[1] ^ 2);
assert(atan2(KEEL_Y[1], -KEEL_X0) < KEEL_PSI, "the bead's end along the top lies past the keel's end");
function keel_at(p, s, sd) = let(q = [p.x, p.z] - sd[0], n = sd[1], v = q * [-n.y, n.x],
                                 d = max(keel_d(q * n, p.y, sd, keel_gz(p.z)), p.x - KEEL_X0))
    s >= len(W1_SD) - 1 ? max(d, v) : d;
// The fillet's width at height z, at station s, and at y across the bead, turned g to O:
// KEEL_K_PER_H of the height the bead's side has stood out of the cover by then (the corner of
// its crest on that side, its distance outside the cover, the most of it from the top down to
// s), up to KEEL_K; over the bead, from the one side's to the other's. So along the top, where
// the crest is the top, the fillet narrows to nothing as each side sinks into the cover, and
// does not swell the smooth minimum over the top's flat; wherever a side stands out, it is as
// wide as that side is tall, and runs on from the cap's rounded edge as the side rises out of
// it. (Narrowed by path length instead, it stayed 1 wide where the sides already stood out over
// the cap's rim, which left them steep walls; by the crest's middle, it was too narrow on half
// B's side, which stands out of the cap's rounded edge first.)
KEEL_K_PER_H = 1;
KEEL_K_MIN = 0.05;                                 // the narrowest, to keep smin() defined
function keel_side_y(g, side) = (1 - g) * KEEL_YC + side * (KEEL_HW + g * (KEEL_O_HW - KEEL_HW));
KEEL_HP = [for (side = [-1, 1]) let(hs = [for (sd = W1_SD) let(c = sd[0] + sd[3] * sd[1])
                                          max(0, prof_d(norm([c.x, keel_side_y(sd[5], side)]), c.y, [0 : len(KEEL_PROF) - 2]))])
    [for (j = [0 : len(hs) - 1]) [j, max([for (i = [0 : j]) hs[i]])]]];
function keel_kz(z) = KEEL_K_FOOT + (KEEL_K - KEEL_K_FOOT) * smooth(min(1, max(0, (z - KEEL_UNDER) / KEEL_K_RISE)));
function keel_k(kz, s, y, g) = let(y0 = keel_side_y(g, -1), t = smooth(min(1, max(0, (y - y0) / (keel_side_y(g, 1) - y0)))),
                                   a = lookup(s, KEEL_HP[0]))
    min(kz, max(KEEL_K_MIN, KEEL_K_PER_H * (a + t * (lookup(s, KEEL_HP[1]) - a))));
// The outside's distance at p, where the cover's is db and its station s.
function keel_fs(p, db, kz, s) = max(smin(db, keel_at(p, s, w1_sd(s)), keel_k(kz, s, p.y, keel_gz(p.z))), p.z - R_OUT);
function keel_f(p) = keel_fs(p, prof_d(norm([p.x, p.y]), p.z, [0 : len(KEEL_PROF) - 2]), keel_kz(p.z),
                             w1_at([-norm([p.x, p.y]), p.z], [for (j = [0 : len(W1_C) - 2]) j]));
// Level z, for keel(): [z, the cover's half width, and by r out to KEEL_REACH past it, its
// distance and the station (none where the bead is too far off to matter), the fillet's
// width]. The distance runs as far as the rays: over the cap's slope it grows by little more
// than half of r, and cut off KEEL_K out, its last value, under KEEL_K, blended the bead
// with a cover that was not there.
KEEL_NZ  = 3 * N_Z;                                // the keel's levels: finer than the form's
KEEL_REACH = 14;                                   // how far out of the cover the bead stands, at most
function keel_level(z) = let(wm = lookup(z, KEEL_WM), rk = KEEL_REACH + 1,
                             ks = [for (k = [0 : len(KEEL_PROF) - 2]) if (min(KEEL_PROF[k].y, KEEL_PROF[k + 1].y) < z + rk
                                                                         && max(KEEL_PROF[k].y, KEEL_PROF[k + 1].y) > z - rk) k],
                             js = z < KEEL_UNDER - KEEL_K_FOOT - 1 ? [] :
                                  [for (j = [0 : len(W1_C) - 2]) if (min(W1_C[j].y, W1_C[j + 1].y) < z + KEEL_O_HW + KEEL_K + 1
                                                                    && max(W1_C[j].y, W1_C[j + 1].y) > z - KEEL_O_HW - KEEL_K - 1) j])
    [z, wm, [for (r = [max(0, wm - 1) : 0.25 : wm + KEEL_REACH]) [r, prof_d(r, z, ks)]],
     len(js) == 0 ? [] : [for (r = [max(0, wm - 1) : 0.25 : wm + KEEL_REACH]) [r, w1_at([-r, z], js)]], keel_kz(z)];
// The outside's distance on level lv, at r along the ray at psi from -X (toward half B when
// positive).
function keel_lf(lv, psi, r) = let(a = 180 - psi, p = [r * cos(a), r * sin(a), lv[0]])
    keel_fs(p, lookup(r, lv[2]), lv[4], lookup(r, lv[3]));
// The keel's outside along the ray: from r, outside it, stepping in by the distance until near
// it; then bracketed, and found by false position (keel_rf()). A ray that grazes the bead's
// flank changes its distance slowly, so a step test alone left each ray's outside a few
// hundredths off its neighbours', which speckled the surface.
function keel_out(psi, lv, r = undef, n = 0, rp = undef, fp = undef) = len(lv[3]) == 0 ? lv[1] - KEEL_EPS :
    let(r0 = is_undef(r) ? lv[1] + KEEL_REACH : r, f = keel_lf(lv, psi, r0))
    assert(!is_undef(r) || f > 0, "the bead stands further out of the cover than KEEL_REACH")
    f <= 0 ?(is_undef(rp) ? r0 : keel_rf(psi, lv, r0, f, rp, fp)) - KEEL_EPS :
    f < 0.02 || n >= 80 ? keel_br(psi, lv, r0, f) - KEEL_EPS : keel_out(psi, lv, r0 - 0.95 * f, n + 1, r0, f);
// Inward from b, outside, by steps doubling from 0.02 until inside; then the outside between.
function keel_br(psi, lv, b, fb, d = 0.02, n = 0) = let(a = b - d, fa = keel_lf(lv, psi, a))
    fa <= 0 ? keel_rf(psi, lv, a, fa, b, fb) : n >= 12 ? a : keel_br(psi, lv, a, fa, 2 * d, n + 1);
// The outside between a, inside, and b, outside, by false position, halving the end kept twice
// running (the Illinois rule).
function keel_rf(psi, lv, a, fa, b, fb, n = 0, s = 0) = let(c = (a * fb - b * fa) / (fb - fa), fc = keel_lf(lv, psi, c))
    abs(fc) < 1e-6 || n >= 20 ? c :
    fc > 0 ? keel_rf(psi, lv, a, s == 1 ? fa / 2 : fa, c, fc, n + 1, 1)
           : keel_rf(psi, lv, c, fc, b, s == -1 ? fb / 2 : fb, n + 1, -1);
// The level's rays, each starting 1 outside the last's outside, or from KEEL_REACH out where
// that is not outside it.
function keel_row(lv, i = 0, prev = undef, acc = []) = i > KEEL_N ? acc :
    let(psi = KEEL_PSI - 2 * KEEL_PSI * i / KEEL_N, r1 = is_undef(prev) ? undef : prev + 1,
        r = keel_out(psi, lv, is_undef(r1) || len(lv[3]) == 0 || keel_lf(lv, psi, r1) <= 0.5 ? undef : r1))
    keel_row(lv, i + 1, r, concat(acc, [r]));
// As a shell from the keel's outside down to COVER_WALL / 2 inside the form, within the skin:
// per station about J4 a loop up the outside, level by level, and back down the inside. Where
// the bead does not reach, the outside lies KEEL_EPS inside the form's; so it does at either
// end, KEEL_PSI off -X.
module keel() let(zs = levels(0, KEEL_NZ), lvs = [for (z = zs) keel_level(z)], out = [for (lv = lvs) keel_row(lv)]) {
    assert(max([for (k = [0 : KEEL_NZ - 1]) max(out[k][0], out[k][KEEL_N]) - lvs[k][1]]) < -KEEL_EPS / 2,
           "the keel's fillet runs out past its ends");
    vnf_polyhedron(vnf_vertex_array([for (i = [0 : KEEL_N]) let(a = 180 - (KEEL_PSI - 2 * KEEL_PSI * i / KEEL_N))
        [for (p = concat([for (k = [0 : KEEL_NZ - 1]) [out[k][i], zs[k]]],
                         [for (k = [KEEL_NZ - 1 : -1 : 0]) [max(JOINT_MIN_WALL, lvs[k][1] - COVER_WALL / 2), zs[k]]]))
            [p.x * cos(a), p.x * sin(a), p.y]]], col_wrap = true, caps = true, style = "min_edge"));
}
// Every wall round W1 stands JOINT_MIN_WALL thick at least, to the outside: over its crest, beside
// it, and half A's side of the funnel.
function w1_wall() = min([for (j = [0 : len(W1_ST) - 1]) for (p = w1_station(j)) -keel_f(p)]);
assert(w1_wall() >= JOINT_MIN_WALL, "a wall round the tool wires' channel is too thin");
// Nothing of the keel stands out of the stem at the stem's foot, nor does its fillet reach the
// cover screws' counterbores.
assert(let(lv = keel_level(SEAT_Z)) max([for (i = [0 : 40]) keel_out(KEEL_PSI - 2 * KEEL_PSI * i / 40, lv) - lv[1]]) <= 0,
       "the keel stands out of the stem at its foot");
assert(let(lv = keel_level(COVER_SCREW_Z), e = asin(fastener_cbore_d(COVER_SCREW_SIZE) / 2 / STEM_R))
       max(concat([-1], [for (a = COVER_SCREW_ANG, s = [-1, 1]) let(p0 = 180 - a + s * e, psi = p0 > 180 ? p0 - 360 : p0)
                             if (abs(psi) <= KEEL_PSI) keel_out(psi, lv) - lv[1]])) <= 0,
       "the keel's fillet runs into a cover screw");
// T2 in the plane y = 0, (x, z): the groove, TG_W wide at SLIP each side, beside the channel
// along the straight run, clear of the cap's skin; the tongue, SLIP inside it all round.
module keel_groove_2d() let(p = [for (s = KEEL_TG_S) KEEL_TG_P[0] + s * (KEEL_TG_P[1] - KEEL_TG_P[0])])
    polygon([p[0] + KEEL_TG_U[0] * KEEL_TG_N, p[0] + KEEL_TG_U[1] * KEEL_TG_N,
             p[1] + KEEL_TG_U[1] * KEEL_TG_N, p[1] + KEEL_TG_U[0] * KEEL_TG_N]);
module keel_tongue() seam_extrude(-SPLIT_GAP / 2 - 1, -SPLIT_GAP / 2 + TG_L) offset(delta = -SLIP) keel_groove_2d();
module keel_groove() seam_extrude(SPLIT_GAP / 2 - 1, -SPLIT_GAP / 2 + TG_L + SLIP) keel_groove_2d();
// The gallery's room and the floor's hole over the rod's bore; W1 down the keel; W2 along
// the top and round to the lead slot; and (half B) W3's tunnel, from the end face to the
// slot.
module wire_cuts() {
    translate([0, 0, GAL_Z[1]]) cylinder(r = GAL_R, h = WIRE_H, $fn = REV_FN);
    translate([0, 0, GAL_Z[0] - 1]) cylinder(d = GAL_HOLE, h = GAL_FLOOR + 1 + JOINT_LAP, $fn = 32);
    w1_channel();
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
    if (half() == "A") difference() { union() { tongue(); keel_tongue(); } cover_cuts(); }
    else floor_b();
}

// Half B's groove is cut after the split: it is the one cut that differs by half.
module diff_cover_part() if (half() == "B") difference() { diff_cover_half(); groove(); keel_groove(); } else diff_cover_half();

// The cover's four screws and the Reader Cap's two, and their nuts, tightened, in this frame.
module diff_cover_hardware() { cover_screw_hardware(); reader_cap_hardware(); }


if (half() == "cap") reader_cap(); else diff_cover_part();
