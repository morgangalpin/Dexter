// The Belt Director: a shouldered sleeve, shared by the two lengths of it, and the cap that presses in
// behind it.
//
//     210-004_SmallBeltDirector.scad   S1 17.000 long, revised 17.200
//     210-005_LargeBeltDirector.scad   S1 27.000 long, revised 27.300
//     210-001_BeltDirectorCap.scad     the cap, for either
//
// Two MR128s press onto S1, whose Ø8.000 is their bore, and their Ø12 outer races press into the Arm
// Body's plate pockets, so the director turns with the inner races and the belt rides on S1 between the
// plates; the directors push through the Arm Body's lug columns front to back and a cap screws in behind
// (specs/008.5 step 7). Measured from both references with scadmesh profile/slice/radial; they agree
// to 0.002, and their only difference is S1's length. The feature IDs are those of each part's
// .view.json:
//
//     ID  feature   value                       z span
//     H1  head      Ø11.000, solid              -0.500 .. 0
//     S1  shank     Ø8.000                      0 .. length
//     B1  core      Ø4.700, blind to H1         0 .. length
//     T1  thread    revised: THREAD, female     length - CAP_THREAD .. length
//
// The z rows a histogram reports along S1 (5.667, 11.333 on the Small; 5.4, 6.75, ... on the Large)
// are tessellation rows, not faces. FRAME: the axis on +Z through the origin, H1's top at z = 0.
//
// THE DISCS. The head bears on the bearing at the front and the cap's disc on the one at the back, and a
// disc that reaches the outer race brakes the bearing it locates, since the disc turns with the shank and
// the inner race while the plate's pocket holds the outer race still. `revised` therefore draws both discs at DISC_D, one diameter, between S1's Ø8 and
// the Ø10 halfway line across the MR128's section (700-Differential/diff_params.scad, shoulder_bore), so
// each touches the inner race alone and clears the outer race, DISC_T thick for strength, with the outer
// face's edge rounded DISC_FILLET to be comfortable to handle. The bearing-side edge stays sharp: a round
// there would take the flat the inner race bears on. `previous` keeps the reference head's Ø11 x 0.5.
//
// THE CAP. A threaded plug, CAP_PLUG long, under a disc of the head's size, with a screwdriver slot across
// the disc's outer face. FRAME: the disc's underside at z = 0, the plug below it. The cap's disc sits on
// the inner race of the bearing behind the shank: `revised` S1 is the span between a column's outer bearings
// (the Arm Body draws B and C 17.2 apart, A 27.3), so it ends flush with the bearing behind it and the disc bears
// on the race and the shank both. S1's `previous` length is the reference's.
//
// THE THREAD (CR-3A21, specs/004.1 row 36a), revised only. The cap screws into T1, a female thread at
// THREAD's diameter and pitch cut into the top CAP_THREAD of B1, and clamps the two inner races between
// the head and its disc. The diameter is the largest that leaves JOINT_MIN_WALL of S1 outside the
// female's root; the pitch is the finest whose depth (0.3 x pitch) still engages 0.2 past FIT_THREAD
// (joints.scad, thread_fit). Both threads are drawn in the cap's frame, the female translated up the
// shank's length, so they mate on either director.
//   Hand: right. The director turns: its inner races are pressed on S1, its outer races stand still in
//   the plate pockets, and the belt, which runs both ways, rides on S1. The cap turns with the shank and
//   the inner race its disc bears on, so no torque crosses the thread in either sense, and no hand is
//   tightened or loosened by the drive.
//   Lock: preload. The disc seats on the shank's end, a hard stop, and is tightened against it; no
//   positive lock fits, since T1's wall is JOINT_MIN_WALL and thread_lock_screw needs a nut's depth plus
//   two walls, and a cross-pin under the bearing could not be fitted after it.
//
// FITS (print_fit.scad), revised only: S1 on the MR128's Ø8 bore at the press clearance, and T1 at the
// thread clearance. S1 in the Arm Body's Ø9 holes is settled there.
//
// Used, not included: each part file calls belt_director(length) or belt_director_cap(), and the Idler
// Plug solid_revolve().

include <../joints.scad>

BELT_DIRECTOR_HEAD  = [5.500, 0.500];   // previous: radius, thickness
BELT_DIRECTOR_SHANK = 4.000;            // radius
function belt_director_r() = BELT_DIRECTOR_SHANK;   // S1, which the belt runs on, for the robot's belts
BELT_DIRECTOR_CORE  = 2.350;            // radius
DISC_D              = 9.500;            // revised: both discs
DISC_T              = 2.000;            // revised: both discs' thickness
DISC_FILLET         = 1.000;            // revised: the round on each disc's outer edge
CAP_PLUG            = 5.000;            // the plug's length: past the bearing's 3.5
THREAD              = [5.400, 1.500];   // revised: T1 and the cap's plug, diameter and pitch, right hand
CAP_THREAD          = 5.500;            // revised: T1's length, 0.5 past the plug's end
CAP_SLOT            = [1.000, 0.800];   // revised: the disc's screwdriver slot, width and depth
function belt_director_cap_slot() = CAP_SLOT;   // the Idler Plug's head takes the same slot

// T1's wall: S1's radius outside the female's root.
function thread_wall(cfg = "revised") = fit_pin(2 * BELT_DIRECTOR_SHANK, fit_clearances(cfg)[1]) / 2 - (THREAD[0] / 2 + FIT_THREAD);
assert(thread_wall() >= JOINT_MIN_WALL, str("T1 leaves ", thread_wall(), " of S1's wall"));
assert(DISC_T - CAP_SLOT[1] >= JOINT_MIN_WALL, str("the cap's slot leaves ", DISC_T - CAP_SLOT[1], " of disc"));

// The quarter circle of radius r about c, from angle a0 to a1.
function quarter(c, r, a0, a1, n = 12) = [for (i = [0 : n]) c + r * [cos(a0 + (a1 - a0) * i / n), sin(a0 + (a1 - a0) * i / n)]];

// The solid of revolution of an [r, z] profile with an edge on the axis, clipped to a box 1 mm clear of
// it so that the export carries no zero-area facets along the axis (README.md, "A revolve with an edge
// on the axis"). The Idler Plug uses it too.
module solid_revolve(profile)
    let(r = max([for (p = profile) p.x]) + 1, z0 = min([for (p = profile) p.y]) - 1, z1 = max([for (p = profile) p.y]) + 1)
    intersection() {
        rotate_extrude() polygon(profile);
        translate([-r, -r, z0]) cube([2 * r, 2 * r, z1 - z0]);
    }

module belt_director(length, cfg = "previous")
    let(t = cfg == "previous" ? BELT_DIRECTOR_HEAD[1] : DISC_T,
        r = cfg == "previous" ? BELT_DIRECTOR_HEAD[0] : DISC_D / 2,
        s = cfg == "previous" ? BELT_DIRECTOR_SHANK : fit_pin(2 * BELT_DIRECTOR_SHANK, fit_clearances(cfg)[1]) / 2,
        f = cfg == "previous" ? 0 : DISC_FILLET)
    difference() {
        solid_revolve(concat(
            [[0, -t]],
            f > 0 ? quarter([r - f, -t + f], f, -90, 0) : [[r, -t]],
            [[r, 0], [s, 0], [s, length], [BELT_DIRECTOR_CORE, length], [BELT_DIRECTOR_CORE, 0], [0, 0]]));
        if (cfg != "previous") translate([0, 0, length]) cap_thread(true);
    }

// The cap's thread in its frame: the plug's male, or T1's cutter.
module cap_thread(internal = false)
    let(l = internal ? CAP_THREAD : CAP_PLUG)
    thread_fit(THREAD[0], THREAD[1], l, internal = internal, hand = "right", at = -l);

module belt_director_cap(cfg = "revised")
    let(r = DISC_D / 2, f = DISC_FILLET)
    difference() {
        union() {
            solid_revolve(concat([[0, 0], [r, 0]], quarter([r - f, DISC_T - f], f, 0, 90), [[0, DISC_T]]));
            translate([0, 0, JOINT_LAP]) cap_thread();
        }
        translate([-r - 1, -CAP_SLOT[0] / 2, DISC_T - CAP_SLOT[1]]) cube([2 * r + 2, CAP_SLOT[0], CAP_SLOT[1] + 1]);
    }
