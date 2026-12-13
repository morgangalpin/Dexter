// #300-002 Pivot Code Disk — parametric source.
// J2's encoder wheel. It slides onto the Main Pivot's J2 drum, flat side away
// from the body (008.4 step 5), and the J2 photointerrupter reads its slits.
// Six windows lighten it; pegs stand on its hub side, two in the reference.
//
//   config = "previous" — a faithful recreation of the reference mesh
//                         (../Reference/meshes/300-Pivot/), in that mesh's
//                         frame.
//   config = "revised"  — the same part with its print fit on the bore, four
//                         pegs in place of the two, taking the screws that
//                         fasten it (FASTENING), and its hub lengthened to lift
//                         the disc into J2's reader (LIFT).
//
// FRAME. The axis is on +Z through the origin, the flat face at z = 0 and the
// hub rising from the other face. The first code slit and the first window
// are on +X. The reference mesh is already in this frame.
//
// CONSTRUCTION. The disc is two constant sections, each drawn whole in 2D and
// extruded once, as #100-002's is:
//
//     lower layer   z 0 .. 0.2     disc - bore - windows - holes - underside groove
//     upper layer   z 0.2 .. 1.6   disc - bore - windows - holes - code slits
//
// The slits therefore stay closed across the bottom 0.2, except where the
// groove opens their middle. The hub is one revolved profile and each peg
// another; the holes are cut through the lot. `layer = "lower"` or `"upper"`
// draws that profile in 2D, for verification against the mesh's section
// (scadmesh outline; render.rs --verify does this).
//
// Measured from the reference with scadmesh planes/radial/slice/arcs/pattern
// and profile (the pegs' from the mesh turned 30 deg). The feature IDs are
// those of 300-002_PivotCodeDisk.view.json, which labels each one on the mesh:
//
//     ID  feature                     value
//     D1  outer edge                  Ø95.000
//     F1  top face, F2 flat face      z 1.6, z 0
//     B1  bore                        Ø53.200, through
//     W1  windows, 6 from 0 deg       r 31.5 .. 41.5, between spokes 6.0 wide
//                                     on 30 deg + 60 deg k; R4 corners
//     C1  code slits, 180 from 0 deg  3.8 radial x 0.8, about r 45.0; upper layer only
//     G1  underside groove            Ø87.0 .. Ø93.0, lower layer only
//     H1  hub                         Ø59.0 to z 6.2, then a 45 deg cone out
//                                     to Ø63.0 at the top face, z 3.6 .. 1.6
//     P1  pegs, 2 at 30 and 90 deg    Ø6.0 about r 35.822, z 1.6 .. 6.2; a 45 deg
//                                     flare 1.0 wide at the foot
//     P2  peg holes                   Ø1.0, through the disc and the peg
//
// The slits are centred on the groove's mid-radius.
//
// FITS (../print_fit.scad), revised only:
//
//     B1, on the Main Pivot's Ø53 J2 drum     slip
//     P2, on the M2 screw                      slip: fastener_clear_d()
//     P2's countersink, on its head            slip: csk_seat()
//
// The reference's own bore stands 0.1 off the drum per side.
//
// FASTENING (../joints.scad), revised only. Four pegs, PEG_ANGLES_REVISED, stand
// on the spokes on PEG_REVISED's radius, merged with the hub, in two pairs 60
// deg apart, one pair either side of J2. Each takes an M2 × 25 countersunk
// screw (90 deg head) from the flat face, its head sunk flush in a
// countersink, into an M2 nut trapped in the Main Pivot's +X face (#300-001
// T3). The countersink is widest at the flat face, so the pegs stand as far
// out as it needs to leave a wall to the bore there. The Main Pivot's face
// has room for four screws on that circle only in those two pairs, and on the
// spokes the countersinks keep their walls to the windows, which keep the
// reference's size. The pegs are Ø4.6, not the reference's Ø6.
// The hub's top seats on the face round the drum, so the disk cannot rock,
// and the four screws hold it down on both sides of J2. The reference's pegs,
// at r 35.822, cannot both land on the face at any turn. The pegs set the
// disk's turn about J2: pivot_hardware.scad's PH_DISK, which keeps the screws
// clear of the face's edges and of the pivot's top holes (H8). The 180 slits
// are evenly spaced and the disk carries no index mark, so that turn moves no
// slit off the track's pattern. disk_fastening_walls() asserts the walls each
// hole leaves.
//
// LIFT, revised only. The hub, and the pegs with it, stand HUB_TOP_REVISED
// tall, not 6.2, so that the disc runs centred in the slot of J2's reader,
// between the Arm Body's flap and #822 B: its flat face the standard reader's
// gap off the flap, 19.5 from the Main Pivot's +X face less READER_GAP
// (../800-Harness/photo_reader.scad, ../800-Harness/822_PhotointerrupterShroudPivot_B.scad). The flat
// face runs as near the lower 6810's outer race, which turns over it, as it
// does the flap, so the screws' heads are sunk flush in it (FASTENING). Their
// tails run on past T3's nuts into the solid behind them, where #300-001
// drills for them.

include <BOSL2/std.scad>
include <../joints.scad>
include <../encoder_tracks.scad>

/* [Configuration] */
// Parameter set: revised (the default) or previous (reference)
config = "revised"; // [revised, previous]
// What to draw: the part, or one layer's 2D profile
layer = "part"; // [part, lower, upper]

/* [Hidden] */
$fn = 180;
epsilon = 0.01;

// The code track (D1, F1, C1's count, centre radius and length, and G1, which is the band the slits
// open through) is ../encoder_tracks.scad's, which J2's reader shares.
DISC_D    = 2 * track_rim_r("J2");     // D1
HEIGHT    = track_t("J2");             // F1
LOWER_H   = 0.200;                     // the lower layer's top
BORE_D    = 53.200;                    // B1; the drum it slides on is JOURNAL_D
JOURNAL_D = 53.000;
WINDOW    = [31.500, 41.500, 4.000];   // W1: inner radius, outer radius, corner radius
SPOKE_W   = 6.000;                     // between the windows, on 30 deg + 60 deg k
SLIT      = concat(track_slit("J2"), 0.800);   // C1: centre radius, radial length, width
GROOVE_D  = 2 * track_band("J2");      // G1: inner and outer diameter
HUB       = [29.500, 6.200, 3.600];    // H1: outer radius, top z, z of the cone's start
HUB_FOOT  = 31.500;                    // the cone's radius at the top face
PEG       = [35.822, 3.000, 6.200, 1.000, 1.000];   // P1: centre radius, radius, top z, flare, hole Ø

// [count, angle of the first] for each repeated feature.
WINDOWS = [6, 0];
SLITS   = [track_slits("J2"), 0];
PEGS    = [2, 30, 60];                 // count, angle of the first, pitch
PEG_ANGLES_REVISED = [30, 90, 210, 270];   // P1 revised: on spokes, two pairs either side of J2 (FASTENING)
PEG_REVISED  = [29.750, 2.300];        // P1 revised: centre radius, radius; inside W1, clear of the bore
HUB_TOP_REVISED = 19.000;              // H1 and P1 revised: their top z (LIFT)


SLIP = fit_clearances(config)[0];

// Children placed at `n` equal angles from `start`, each on its own +X.
module ring_of(pattern) {
    for (k = [0 : pattern[0] - 1])
        rotate(pattern[1] + 360 * k / pattern[0]) children();
}

// One window, on +X: the annulus between the spokes either side, its corners
// rounded by an opening.
module window_2d() {
    offset(r = WINDOW[2]) offset(delta = -WINDOW[2]) intersection() {
        difference() { circle(r = WINDOW[1]); circle(r = WINDOW[0]); }
        rotate(30)  translate([-100, -100 - SPOKE_W / 2]) square([200, 100]);
        rotate(-30) translate([-100, SPOKE_W / 2]) square([200, 100]);
    }
}

module windows_2d() ring_of(WINDOWS) window_2d();

module slits_2d() {
    ring_of(SLITS) right(SLIT[0]) square([SLIT[1], SLIT[2]], center = true);
}

module groove_2d() {
    difference() {
        circle(d = GROOVE_D[1]);
        circle(d = GROOVE_D[0]);
    }
}

// The bore's radius in this configuration: the reference's, or the drum's plus the slip fit.
function bore_r() = fit_bore(config == "previous" ? BORE_D : JOURNAL_D, SLIP) / 2;

// P1's pattern, centre radius and radius, and P2's Ø, in this configuration: the reference's, or the
// four inside the windows (FASTENING), their holes opened to the M2 screw's slip fit. H1's top, which
// the pegs share: the reference's, or LIFT's.
function hub_top() = config == "previous" ? HUB[1] : HUB_TOP_REVISED;

function peg_r() = config == "previous" ? PEG[0] : PEG_REVISED[0];
function peg_radius() = config == "previous" ? PEG[1] : PEG_REVISED[1];
function peg_hole_d() = config == "previous" ? PEG[4] : fastener_clear_d("M2");
function pattern_angles(p) = [for (k = [0 : p[0] - 1]) p[1] + p[2] * k];
function peg_angles() = config == "previous" ? pattern_angles(PEGS) : PEG_ANGLES_REVISED;

module peg_places() {
    for (a = peg_angles()) rotate(a) right(peg_r()) children();
}

// The walls the revised pegs' holes leave, each to be at least JOINT_MIN_WALL: from the hole to the
// bore, round the hole in its peg, and from the countersink, at the flat face where it is widest, to
// the bore and to the windows' nearest corners, either side of the spoke. And the margin, to be at
// least 0: the peg clear of those corners, so it does not overhang a window. A spoke's window corner
// stands WINDOW[2] in from the window's inner radius and the spoke's edge.
function revised_bore_r() = fit_bore(JOURNAL_D, fit_clearances("revised")[0]) / 2;
function corner_gap(r) = let (k = SPOKE_W / 2 + WINDOW[2])
    norm([sqrt((WINDOW[0] + WINDOW[2]) ^ 2 - k * k) - r, k]) - WINDOW[2];
function disk_fastening_walls() = let (r = PEG_REVISED[0], h = fastener_clear_d("M2") / 2, c = csk_seat_r("M2"))
    [["hole to the bore", r - h - revised_bore_r()], ["peg round its hole", PEG_REVISED[1] - h],
     ["countersink to the bore", r - c - revised_bore_r()], ["countersink to the windows", corner_gap(r) - c]];
function disk_peg_margins() = [corner_gap(PEG_REVISED[0]) - PEG_REVISED[1]];

module peg_holes_2d() peg_places() circle(d = peg_hole_d(), $fn = 48);

module lower_2d() {
    difference() {
        circle(d = DISC_D);
        circle(r = bore_r());
        windows_2d();
        groove_2d();
        peg_holes_2d();
    }
}

module upper_2d() {
    difference() {
        circle(d = DISC_D);
        circle(r = bore_r());
        windows_2d();
        slits_2d();
        peg_holes_2d();
    }
}

module hub() {
    rotate_extrude() polygon([[bore_r(), HEIGHT - epsilon], [bore_r(), hub_top()], [HUB[0], hub_top()],
                              [HUB[0], HUB[2]], [HUB_FOOT, HEIGHT], [HUB_FOOT, HEIGHT - epsilon]]);
}

// A peg's cylinder.
module peg() cylinder(r = peg_radius(), h = hub_top() - HEIGHT + epsilon, $fn = 90);

// A peg's flare: a 45 deg cone from the top face out to PEG[3] past the
// cylinder, which the spoke, or the windows' inner edge, clips to the disc.
module peg_flare() let (r = peg_radius()) {
    rotate_extrude() polygon([[0, HEIGHT - epsilon], [r + PEG[3], HEIGHT - epsilon],
                              [r + PEG[3], HEIGHT], [r, HEIGHT + PEG[3]], [0, HEIGHT + PEG[3]]]);
}

// The pegs, and their flares kept to the material of the top face: the revised pegs' run in toward the
// bore.
module pegs() {
    up(HEIGHT - epsilon) peg_places() peg();
    intersection() {
        peg_places() peg_flare();
        translate([0, 0, HEIGHT - 1]) linear_extrude(3) difference() { circle(d = DISC_D); circle(r = bore_r()); windows_2d(); }
    }
}

// What the Main Pivot's T3 traps (#300-001) are placed from: the revised pegs' radius, their angles in
// this frame, and the hub's height, which the pegs' tops share.
function code_disk_peg_r() = PEG_REVISED[0];
function code_disk_peg_angles() = PEG_ANGLES_REVISED;
function code_disk_hub_h() = HUB_TOP_REVISED;

module pivot_code_disk() {
    if (config == "revised") {
        for (w = disk_fastening_walls()) assert(w[1] >= JOINT_MIN_WALL, str("the code disk's ", w[0], " wall is ", w[1]));
        for (m = disk_peg_margins()) assert(m >= 0, str("a peg stands ", -m, " over the windows"));
        for (a = PEG_ANGLES_REVISED) assert((a - 30) % 60 == 0, str("the peg at ", a, " deg is off its spoke"));
    }
    difference() {
        union() {
            linear_extrude(LOWER_H) lower_2d();
            up(LOWER_H - epsilon) linear_extrude(HEIGHT - LOWER_H + epsilon) upper_2d();
            hub();
            pegs();
        }
        peg_places() down(1) cylinder(d = peg_hole_d(), h = hub_top() + 2, $fn = 48);
        if (config == "revised") peg_places() mirror([0, 0, 1]) csk_seat("M2", $fn = 48);
    }
}

if (layer == "lower") lower_2d();
else if (layer == "upper") upper_2d();
else pivot_code_disk();
