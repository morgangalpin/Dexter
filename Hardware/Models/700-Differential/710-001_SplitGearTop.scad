// #710-001 Split Gear Top — parametric source (DC-2).
// The differential's output bevel: the outer half of a 20T straight bevel
// crown, carried on a castellated cage whose windows clear the two side gears,
// over a bearing stack and three CF strake slots.
//
// Authored in the reference mesh's own coordinates (z -1.000 .. 24.410), so
// it compares to 710-001_SplitGearTop.stl without alignment.
//
// The reference is TWO unmerged solids (scadmesh segment): a cage body of
// 10895.311 mm³ meshed at 2.52 triangles/mm², and a bevel crown of
// 2844.032 mm³ at 6.69 — never merged, overlapping between z 15.448 and
// 18.100. They are measured separately here and unioned into one solid, which
// is why this file is built body-then-crown-then-cuts. That is also why the
// reference→candidate direction of `dist` is not meaningful against this
// file: it flags every surface buried in the overlap.
//
// That was the reference as exported. It is now the two solids united
// (Hardware/Models/README.md § Known defects), so `dist` reads it both ways,
// 0.045 mm, and gates the part. What follows describes the export as measured,
// which is what the `compare` check's ignore ranges were set against.
//
// Three of the reference's features lie inside that overlap, so the union this
// file renders cannot carry them and the checks report each as a miss. None of
// them is a defect to fix, because a solid has no interior faces:
//   z 15.448  the crown's back face, an annulus r 14.000 .. 14.890 standing
//             inside the cage wall, which runs r 14.000 .. 17.499 there;
//   z 17.840  BEVEL_HEEL_ROOT, where the teeth begin, at Ø36.709 inside the
//             Ø36.997 body; `compare` counts it twice, as a diameter and as a
//             plane;
//   z 18.100  the cage's top face, roofed over by the crown out to r 18.731
//             against the cage's own 18.497. This is the point `dist` reports
//             worst in the reference→candidate direction, and it lies 2.170 mm
//             from the Ø28 bore, the nearest surface this file does have.
//
// Two further "features" of the reference are its mesher's rather than the
// part's. The Ø32.488 band is an intermediate ring along the brad holes' axis,
// at depth |x| = 16.2366 -- 37 vertices on a Ø1.4986 circle centred at
// z 12.2486, which is the hole this file already states. Their distance from
// the part's axis varies across that circle, which spreads them over
// Ø32.473 .. 32.508 and reads as a diameter. The ladder of planes from
// z 18.358 to 20.391 is the tooth flanks' tessellation, which this file has no
// counterpart for: its teeth are ruled through the apex and carry no rings.
//
// `compare` therefore cannot be satisfied here at its default 0.001 mm
// tolerance, and no edit to this file would change that. Run against ITSELF
// with this part's ignore ranges the reference still fails, at 0.024 mm: the
// check bins vertex radii and measures their spacing rather than a dimension.
//
// Built in that order:
//   1. revolve the measured meridional profile   -> the cage, as a full ring
//   2. cut the windows, brad holes and strakes   -> the castellation
//   3. stand the shared crown on its ring        -> the bevel
//
// THE CROWN IS NOT DEFINED HERE. This part carries half of the differential's
// one bevel gear -- #710-002 Split Gear Bottom carries the other half, and the
// two side gears carry whole ones -- so the gear lives in diff_bevel.scad and
// this file supplies only two things: where its apex sits on this axis, and
// which side of the parting cone this half keeps. Sections of this mesh and of
// 720-002's, taken 15.4484 mm apart, agree to 0.0001 mm over 4088 points, which
// is what says the two are the same gear rather than two similar ones.
//
// The parting cone is the 45-degree BEVEL_SPLIT: everything outside it is this
// part, everything inside is 710-002, and the teeth run across it uninterrupted.
// That is why the two halves have to be clocked on assembly by driving brads
// through the four radial holes (008.6 steps 8-9) -- they are one set of teeth.
// In "revised" four cone-point set screws in offset seats clock them and turn
// them apart against the side gears' backlash (diff_params.scad, SPLIT LOCK).
//
// Agreement, candidate→reference: see specs/009-Design-Completion.md § DC-2.

include <diff_bevel.scad>

/* [Hidden] */
Z_BASE = -1.000;    // base face, in the reference frame
Z_CAGE =  18.100;   // top face of the cage

// Where the gear's apex sits on this part's axis. Every conical surface of the
// crown follows from this one number and diff_bevel.scad; 710-002 states the
// same apex, which is what keeps the two halves on one cone -- so it is stated
// once, beside the gear, and read from there by both halves and the assembly.
BEVEL_APEX_Z = BEVEL_APEX_SPLIT;

function cone_pt(cone, z) = [bevel_r(cone, z - BEVEL_APEX_Z), z];
function bevel_pt(p)      = [p.x, p.y + BEVEL_APEX_Z];

// Meridional outline of the cage, measured (scadmesh profile), taken as a full
// ring: the windows are cut in step 2 rather than carried here. The profile
// arrives as two loops because its cutting plane is fixed on the x-z plane and
// a brad hole sits there, so the cage is severed at that angle between
// z 11.500 and 12.999; the two loops are rejoined along r = 14.000 and
// r = 17.500, which is what the sections either side of the gap measure.
//
// The two bearing seats take the PRESS clearance (diff_params.scad) in
// "revised", and the web the MR128 bears on is bored to shoulder_bore(), so
// that it bears on the outer race alone; the reference's Ø8.5 reaches the
// inner race. The rest of the profile is as measured.
WEB_R = config == "previous" ? 4.241 : shoulder_bore(BRG_MR128) / 2;
BODY_PROFILE = [
    [ 5.994 + PRESS, -1.000],   // Ø12 MR128 seat, from the base
    [ 6.000 + PRESS,  3.000],
    [ WEB_R,  3.000],   // step in to the through-bore, Ø8.5 / Ø10
    [ WEB_R,  4.000],
    [11.500 + PRESS,  4.000],   // step out to the Ø23 6703 seat
    // The reference's pocket narrows to Ø22.98 at its mouth; "revised" bores it
    // straight, so the whole 6703 sits at the press clearance.
    [(config == "previous" ? 11.490 : 11.500) + PRESS,  8.750],
    [11.942,  8.750],   // chamfer up into the Ø28 core cavity
    [11.977,  8.782],
    [12.100,  8.866],
    [12.235,  8.931],
    [12.377,  8.975],
    [12.525,  8.997],
    [13.998,  9.000],
    [14.000, 11.500],   // Ø28 cavity, straight to the top face
    [13.999, 18.100],
    [18.497, 18.100],   // cage top face
    [18.498, 17.000],
    [18.490, 17.000],
    [17.490, 16.010],   // chamfer down to the cage tube
    [17.500, 12.999],
    [17.500, 11.500],   // Ø35 cage tube, through the window band
    [17.490,  9.990],
    [18.490,  9.000],   // chamfer out to the code-disk stop collar
    [18.500,  9.000],
    [18.500,  8.000],
    [18.990,  8.000],   // Ø37.98 collar, its face at CODE_DISK_FACE: z 7 as measured,
    [18.990, CODE_DISK_FACE],   //   z 6.5 in "revised", where the flipped code disk's plate bears
    [TOP_BODY_D / 2, CODE_DISK_FACE],
    [TOP_BODY_D / 2, -1.000],   // Ø37 body, down to the base
];
assert(TOP_BODY_D / 2 == 18.500, "TOP_BODY_D is the Ø37 body as measured");

// The blank the teeth stand on. Only its Ø28 core is this part's own: the
// other three sides are the gear's heel, root and parting cones, so they are
// taken from diff_bevel.scad rather than restated as coordinates.
//
// Its back face at z 15.448 sits 24.129 mm below the apex -- the same plane, in
// the gear's frame, as 720-002's bottom face. The gear blank is the same on
// both parts; only what is hung under it differs.
CROWN_BACK_Z  = 15.448;
CROWN_CORE_R  = 14.000;     // Ø28 core cavity, carried up from BODY_PROFILE
CROWN_SPLIT_Z = bevel_z(BEVEL_SPLIT, CROWN_CORE_R) + BEVEL_APEX_Z;  // 21.000
CROWN_RING = [
    [CROWN_CORE_R, CROWN_BACK_Z],
    cone_pt(BEVEL_HEEL, CROWN_BACK_Z),      // out to the heel cone
    bevel_pt(BEVEL_HEEL_ROOT),              // up the heel to where teeth begin
    bevel_pt(BEVEL_SPLIT_ROOT),             // down the root to the parting cone
    [CROWN_CORE_R, CROWN_SPLIT_Z],          // in along the parting cone to Ø28
];

// Castellation, all measured. The windows are STRAIGHT SLOTS, not sectors:
// their walls run parallel to the slot centreline, 3.500 mm either side of it,
// which a radial wall does not do. Reading them as sectors put the wall 0.7 mm
// out at the bore. Width is a constant 7.000 mm at every height sampled
// between z 11.6 and 14.0, so the ends are square, and the top face sits
// between the sections at 14.48 (open) and 14.52 (closed).
WINDOW_W   = 7.000;
WINDOW_ANG = [45, 135, 225, 315];
WINDOW_Z   = [11.500, 14.500];

// The four narrow openings on the quadrants are not slots at all: they are the
// brad holes, drilled radially. Their width through the band is a circular
// chord -- 0.745, 1.193, 1.494, 1.017 mm at z 11.60, 11.80, 12.20, 12.80 --
// which fits a Ø1.497 hole on an axis at z = 12.250 to within 0.003 mm, with
// the cage floor at z = 11.500 tangent to them.
//
// The AXIS is not this part's to choose. A brad has to pass through this hole
// and land in 710-002's, so the two halves drill to one line, and 710-002's
// reference puts that line 0.500 mm higher. Which line both halves use is
// BRAD_Z_TOP in diff_params.scad, where the disagreement is set out: it holds
// the 12.250 measured here under config = "previous" and joins 710-002's axis
// under "revised". The diameter stays this part's own, and is named
// BRAD_HOLE_D as it is in 710-002 -- BRAD_D is the nail, not the hole.
BRAD_HOLE_D = 1.497;
BRAD_ANG    = [0, 90, 180, 270];

// #710-005 CF strakes, slotted from the base. The reference's slots are
// 5.6 x 2.5 on inner and outer faces at r 13.000 and 15.500. The strake is
// C-502's strip (diff_params.scad's STRAKE_25), so in "revised" each slot is the strip's
// section plus the PRESS clearance per side, about the same centre, which
// lets the strip slide in for its pinch. The reference's 2.5 already clears the strip's
// 2.337 by more than that, so it keeps its 2.5.
STRIP     = [STRAKE_25[1], STRAKE_25[2]];
SLOT_REF  = [5.6, 2.5];
STRAKE    = config == "previous" ? SLOT_REF
          : [for (i = [0, 1]) max(SLOT_REF[i], fit_bore(STRIP[i], PRESS))];
STRAKE_RC = 14.250;             // the slot's centre radius
STRAKE_R  = [STRAKE_RC - STRAKE[1] / 2, STRAKE_RC + STRAKE[1] / 2];   // inner and outer faces
// The slots' angles, STRAKE_ANG, are diff_params.scad's: the code disk's tabs sit on them too.
STRAKE_TOP = 8.000;

// Where the slots are, for diff_assembly.scad, which seats a strake in each
// against the slot's end and reaches this file with `use`.
function strake_rc()  = STRAKE_RC;
function strake_ang() = STRAKE_ANG;
function strake_top() = STRAKE_TOP;
// A strake's outer face, from the axis, as diff_assembly.scad seats it (centred on STRAKE_RC): what the
// Tool Interface Body's pinch bolts bear on (../900-ToolInterface/tool_assembly.scad's ti_bolts).
function strake_face_r() = STRAKE_RC + STRIP[1] / 2;

// STRAKE PINCH ("revised", 004.1 row 24). The strakes key the Tool Interface
// Body (#900-001), so they carry J5's torque and the tool's pull, and nothing
// may bond them. Each is held by joints.scad's strake_pinch(): an M2 nut,
// dropped down the empty slot on edge and pushed outward into its trap on the
// slot's outer face, and an M2 x 4 set screw driven radially in from outside,
// which presses the strake onto the slot's inner face. The pinch has no
// pad: the 4.25 from the strake's centre to the body's face holds the nut and
// its 1 mm wall with 0.13 to spare, less than a pad's printable thickness.
// It sits at z 3.0 (PINCH_Z, diff_params.scad), not lower: the trap's lead-in
// reaches PINCH_Z - 2.94, and that must stay a wall's width above the base
// face. The screw stands out of the Ø37 body on purpose: it is driven first
// through a tap pilot in one of the code disk's three tabs (710-004), which
// lie over the body there, so the same three screws clock and hold the disk
// (004.1 row 24). The assembly asserts that each one's end stays inside its tab.
PINCH_SIZE  = "M2";
PINCH_FACE  = TOP_BODY_D / 2 - STRAKE_RC;   // the Ø37 body, from the slot's centre
PINCH_SCREW = 4;   // M2 x 4 set screw, ISO 4026 flat point
PINCH_SECTION = [STRIP[0], STRIP[1]];
PINCH_PAD   = [nut_trap_af(PINCH_SIZE) + 0.6, 0];   // the nut's way out of the slot; no pad

function pinch_lead_in_floor() =
    PINCH_Z - joint_hex_r(nut_trap_af(PINCH_SIZE) + 2 * JOINT_LEAD_IN) - Z_BASE;
assert(config == "previous" || pinch_lead_in_floor() >= JOINT_MIN_WALL,
       str("the strake pinch's nut trap leaves ", pinch_lead_in_floor(), " over the base face"));
assert(config == "previous" || PINCH_SECTION[1] / 2 + PINCH_SCREW > PINCH_FACE,
       "the pinch's set screw does not reach out of the body into the code disk's tab");
// The screw's drive end, from the Split Gear's axis, as drawn (the strake centred in its slot).
function pinch_screw_end_r() = STRAKE_RC + PINCH_SECTION[1] / 2 + PINCH_SCREW;

// One pinch, in the slot frame strake_pinch() works in: the strake's centre on
// the origin, its thickness along +X (outward), its width along Y.
module at_pinches() for (a = STRAKE_ANG) zrot(a) translate([STRAKE_RC, 0, PINCH_Z]) children();
module strake_pinch_cuts()
    at_pinches() strake_pinch(PINCH_SECTION, PINCH_SIZE, PINCH_PAD, PINCH_FACE, 0, "cut");

// The three pinches' nuts and set screws, in this part's frame, for an
// assembly's clash check: the screw drawn from the strake's face out, as it
// sits once tightened.
module strake_pinch_hardware() at_pinches() {
    x = strake_pad_back(PINCH_SECTION, PINCH_PAD);
    translate([x, 0, 0]) rotate([0, 90, 0]) nut(PINCH_SIZE, ribbed = true);
    translate([PINCH_SECTION[1] / 2 + PINCH_SCREW, 0, 0]) rotate([0, 90, 0]) set_screw(PINCH_SIZE, PINCH_SCREW);
}

// The bevel: the ring, plus this half's twenty teeth. BEVEL_ENVELOPE_OUTER is
// the whole-gear envelope with its toe-side face replaced by the parting cone,
// so what it keeps is exactly what 710-002's envelope does not.
module crown_ring() rotate_extrude() polygon(CROWN_RING);
module crown_teeth() up(BEVEL_APEX_Z) bevel_crown(BEVEL_ENVELOPE_OUTER);

// The castellation, the brad holes and the strake slots, and in "revised" the
// strake pinches and the split lock. These never cut the teeth: the windows
// stop at z = 14.500 and the strakes at 8.000, while the crown ring starts at
// 15.448; only the split lock's nut traps reach into that ring, to 16.55.
//
// Every tool here is a single primitive. Nothing in this module may be a
// module that is internally boolean -- BOSL2's pie_slice() and any of its
// rounded/chamfered relatives are. A difference nested inside a subtrahend
// cannot be normalized away: A - (B - C) becomes (A - B) | (A & C), so each
// one doubles the preview tree, and eight of them is 2^8. That is what was
// pushing this file past the normalizer's limit and emptying the preview,
// which is a GUI-only failure the F6 render never shows.
module cage_cuts() {
    for (a = WINDOW_ANG)
        zrot(a) up(WINDOW_Z[0])
            translate([12, -WINDOW_W / 2, 0])
                cube([9, WINDOW_W, WINDOW_Z[1] - WINDOW_Z[0]]);
    if (config == "previous") for (a = BRAD_ANG)
        zrot(a) up(BRAD_Z_TOP) yrot(90)
            cylinder(d = BRAD_HOLE_D, h = 21);
    for (a = STRAKE_ANG)
        zrot(a - 90) up(Z_BASE - epsilon)
            translate([-STRAKE[0] / 2, STRAKE_R[0], 0])
                cube([STRAKE[0],
                      STRAKE_R[1] - STRAKE_R[0],
                      STRAKE_TOP - Z_BASE + epsilon]);
    if (config != "previous") { strake_pinch_cuts(); split_lock_cuts(); }
}

// The split lock (diff_params.scad, SPLIT LOCK): at each quadrant the thin
// nut's trap opens on the Ø28 bore face, its flats along Z, and the screw's
// clearance runs out through the cage band. The nuts go in from the bore
// before the Bottom does, each held there by its screw run in from outside
// until the point is flush with the bore. The Top is the same for the wedge's
// cone points as it was for flat points: only the Bottom's seats are offset.
module split_lock_cuts() at_split_locks() {
    translate([SPLIT_LOCK_BORE, 0, 0]) rotate([0, -90, 0]) rotate(30)
        nut_trap(SPLIT_LOCK_SIZE, nut_trap_depth(SPLIT_LOCK_SIZE, true));
    translate([BODY_PROFILE[len(BODY_PROFILE) - 1].x + 1, 0, 0]) rotate([0, 90, 0])
        bolt_hole(SPLIT_LOCK_SIZE, BODY_PROFILE[len(BODY_PROFILE) - 1].x + 1 - SPLIT_LOCK_BORE + 0.5, head = "none");   // 0.5 past the faceted bore
}

// Cut the cage BEFORE unioning the crown on, not after. Cutting afterwards is
// what the shape reads like and it renders correctly, but it will not preview:
// OpenCSG normalization distributes each cut across every term of the union,
// and the crown alone is twenty teeth, so the tree passes 200000 elements,
// normalization aborts, and the part disappears from the GUI until a full F6.
// Cutting the cage while it is still revolved solids keeps the difference at
// two terms and leaves a plain union on top. The crown's ring is one of them:
// the split lock's nut traps reach 1.1 into it (SPLIT LOCK, diff_params.scad),
// and it stands at least 4 thick over them, up to the parting cone.
module split_gear_top() {
    union() {
        difference() {
            union() {
                rotate_extrude() polygon(BODY_PROFILE);
                crown_ring();
            }
            cage_cuts();
        }
        crown_teeth();
    }
}

split_gear_top();
