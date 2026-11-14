// 930-ClawGripper — the claw's design parameters, and the outlines its parts share.
// The single owner of the claw's dimensions: its parts include this file, and its assemblies use it.
//
// THE CLAW. Two curved fingers turn about two pivots along the span axis's direction, set symmetrically
// about the roll axis above the span XL-320, so that their straight shanks lean outward and their tips meet
// on the roll axis. Each finger's hub is toothed where it meets the other's, so that the drive finger
// (#930-001) turns the follower finger (#930-007) 1:1, equal and opposite. Each pivot has the same Claw
// Axle (#930-006), a hex seat between two Ø8 journals, the follower's turned 60 deg on its hex, so that one
// line of cross holes serves both pivots. The Claw Gear (#930-002), a toothed sector on a hex bore, is
// pinned on the drive axle, and the Claw Pinion (#930-004), one piece with the sleeve on the servo's spline,
// drives it at claw_ratio() : 1. Each axle runs in an MR128 in the Claw Body's rear wall (#930-003) and
// another in the Claw Cap (#930-005), the body's lid; the pinion runs on the servo's spline and in a third
// MR128 in the cap. A finger's closed hub, a hex bore, slides over its axle's seat, and one set screw passes
// in from the hub's far side, through the seat, and on into the hub's other side; the gear's the same, in
// from its web's far side.
//
// FRAME. The grip frame (../900-ToolInterface/span_socket.scad): the roll axis on +Z, every axis along +Y.
// A finger, a gear and the pinion are each drawn in their own frame, whose origin is on its axis, whose y
// is the grip frame's, and whose (x, z) is the grip frame's about that axis with the claw closed; the
// drive pivot is the one on +X. Their 2D sections are drawn in that (x, z) and stacked along y by AXIS_Y.
// Angles in (x, z) are polar, from +X toward +Z.
//
// THE MIRROR. The follower's finger is the drive's mirrored about x = 0, as its motion is, but for its
// hub's teeth: two gears mesh along the line between their pivots where a tooth of the drive at 180 + e
// meets a gap of the follower at -e, which is where the mirror image of the drive's tooth would stand. So
// the follower's teeth stand half a pitch off the drive's mirror image (claw_hub_tooth0()), and the two
// fingers are two parts. Its set screw's line is the drive's mirrored, which is the drive's turned 60 deg,
// a step of the hex, so the two axles are one part.
//
// MOTION. OPEN, deg: the drive pivot turns +OPEN about +Y (polar -OPEN), the follower -OPEN and the
// pinion -claw_ratio() * OPEN; 0 is closed, the tips meeting on x = 0, and claw_open_max() is fully open.

include <../joints.scad>
use <../900-ToolInterface/span_socket.scad>
use <../c102_servo.scad>
use <../920-ParallelGripper/grip_tube.scad>

// Sections in (x, z) stacked along y: sends 2D y to z and extrusion z to y.
AXIS_Y = [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]];

// --- Gears ------------------------------------------------------------------------------------------
// A module-1.25 pinion of 10 teeth, profile-shifted against undercut, on the span axis, driving a sector
// cut from a 34-tooth gear on the drive pivot; and the fingers' hubs, each toothed as a 16-tooth gear,
// meshing on the roll axis's plane. The gears' geometry is computed here by the standard involute
// relations, so that the assemblies can use this file without BOSL2, whose core overrides a `use` would
// carry; claw_gears.scad draws the teeth with BOSL2 and asserts that it agrees.

MOD        = 1.250;
PA         = 20;
PINION_N   = 10;
SECTOR_N   = 34;
HUB_N      = 16;
MARGIN     = 2;                                   // the sector's teeth past the travel, pitches
HUB_MARGIN = 1;                                   // the hubs' teeth past the travel, pitches

function claw_mod() = MOD;
function claw_pa() = PA;
function claw_pinion_n() = PINION_N;
function claw_sector_n() = SECTOR_N;
function claw_hub_n() = HUB_N;
function claw_ratio() = SECTOR_N / PINION_N;
function claw_open_max() = 25;                    // deg, at the fingers
// Each gear's teeth thinned so that a flank stands FIT_SLIP off its mate's, normal to it, at the pitch
// circle: half of each gear's circular backlash per flank, times cos of the pressure angle, twice.
function claw_gear_backlash(cfg) = fit_clearances(cfg)[0] / cos(PA);
// The pinion's profile shift: the least that clears undercut, 1 - z sin^2(a) / 2 (BOSL2's "auto").
function claw_pinion_shift() = 1 - PINION_N * sin(PA) ^ 2 / 2;
// The involute function, and its inverse by Newton's method, deg.
function inv(a) = tan(a) - a * PI / 180;
function inv_of(c, a = 20, i = 0) = i == 8 ? a : inv_of(c, a - (inv(a) - c) / tan(a) ^ 2 * 180 / PI, i + 1);
// The pinion's working centre distance to the sector: its shift opens the pressure angle at the mesh.
function claw_pinion_dist() = let(z = PINION_N + SECTOR_N,
                                  aw = inv_of(2 * tan(PA) * claw_pinion_shift() / z + inv(PA)))
    MOD * z / 2 * cos(PA) / cos(aw);
// The pinion's tips shortened by what the shift adds beyond the distance opened, so that they keep the
// root clearance in the sector.
function claw_pinion_shorten() = claw_pinion_shift() - (claw_pinion_dist() - MOD * (PINION_N + SECTOR_N) / 2) / MOD;

// The pivots: the hubs' centre distance apart about the roll axis, unshifted, the drive's at the pinion's
// centre distance from the span axis. The drive pivot is (x, z); the follower is at -x.
function claw_pinion_axis() = span_axis();
function claw_pivot() = let(s = span_axis(), p = MOD * HUB_N / 2, d = claw_pinion_dist())
    [p, s.y + sqrt(d ^ 2 - (p - s.x) ^ 2)];
// From the drive pivot toward the pinion, and back, polar deg.
function claw_pinion_dir() = let(d = span_axis() - claw_pivot()) atan2(d.y, d.x) + 360;
function claw_pivot_dir() = claw_pinion_dir() - 180;

function claw_sector_pitch() = 360 / SECTOR_N;
function claw_hub_pitch() = 360 / HUB_N;
// A run of teeth of pitch p, a tooth on t0, over [lo, hi] polar: each end moved out to a gap's middle.
function gap_arc(t0, p, lo, hi) = let(g = t0 + p / 2) [g + p * floor((lo - g) / p), g + p * ceil((hi - g) / p)];
// The sector's teeth, polar in its gear's own frame: a tooth on a quarter pitch, and what the sector meets
// the pinion through over the travel (the drive turns polar -OPEN, so its mesh point runs to +OPEN in its
// frame), MARGIN pitches past each end, so that the pinion cannot run off it.
function claw_sector_tooth0() = claw_sector_pitch() / 4;
function claw_sector_arc() = let(p = claw_sector_pitch(), d = claw_pinion_dir())
    gap_arc(claw_sector_tooth0(), p, d - MARGIN * p, d + claw_open_max() + MARGIN * p);
// The hubs' teeth, polar in each finger's own frame: s = 1 the drive's, -1 the follower's. The drive's,
// a tooth on a quarter pitch, meet the follower's at polar 180 + OPEN in its frame, HUB_MARGIN pitches
// past each end; the follower's are the drive's mirrored about x = 0 and moved half a pitch onto its own
// gaps (THE MIRROR).
function claw_hub_tooth0(s = 1) = let(t = claw_hub_pitch() / 4) s > 0 ? t : 180 - t + claw_hub_pitch() / 2;
function claw_hub_arc(s = 1) = let(p = claw_hub_pitch(), m = HUB_MARGIN * p)
    s > 0 ? gap_arc(claw_hub_tooth0(), p, 180 - m, 180 + claw_open_max() + m)
          : let(a = claw_hub_arc(1)) [180 - a[1] + p / 2, 180 - a[0] + p / 2];
// The pinion's teeth against the sector's: where the sector has a tooth at the pinion's line + e, the
// pinion has a gap at its own line - ratio * e.
function claw_pinion_tooth0() = let(e = claw_sector_tooth0() - claw_pinion_dir())
    claw_pivot_dir() - claw_ratio() * e + 180 / PINION_N;
// BOSL2 draws a tooth on +Y, which AXIS_Y sends to +Z (polar 90).
function claw_sector_spin() = claw_sector_tooth0() - 90;
function claw_hub_spin(s = 1) = claw_hub_tooth0(s) - 90;
function claw_pinion_spin() = claw_pinion_tooth0() - 90;

// Tip and root radii: the pitch radius, one module out, and 1.25 modules in (BOSL2's root clearance), the
// pinion's tips out by its shift less the shortening.
function claw_sector_tip_r() = MOD * (SECTOR_N / 2 + 1);
function claw_hub_tip_r() = MOD * (HUB_N / 2 + 1);
function claw_hub_root_r() = MOD * (HUB_N / 2 - 1.25);
function claw_pinion_tip_r() = MOD * (PINION_N / 2 + 1 + claw_pinion_shift() - claw_pinion_shorten());
// The sector's tip land, deg either side of its tooth's centre: the involute's half-angle at the tip circle,
// the tooth thinned by the backlash along the pitch circle, as BOSL2 thins it.
function claw_sector_land(cfg) = let(rp = MOD * SECTOR_N / 2, aa = acos(rp * cos(PA) / claw_sector_tip_r()))
    90 / SECTOR_N - claw_gear_backlash(cfg) / (2 * rp) * 180 / PI + (inv(PA) - inv(aa)) * 180 / PI;
// How near the sector's tips come to the span axis with the claw closed, the pose the pinion goes in at: the
// tooth nearest the line of centres, at its land's nearest point to that line; where the land spans the line,
// as it does here, the centre distance less the tip radius.
function claw_sector_reach(cfg) = let(p = claw_sector_pitch(), d = claw_pinion_dir(), t = claw_sector_tooth0(),
                                      e = abs(t + p * round((d - t) / p) - d), off = max(0, e - claw_sector_land(cfg)),
                                      c = claw_pinion_dist(), r = claw_sector_tip_r())
    sqrt(c ^ 2 + r ^ 2 - 2 * c * r * cos(off));

// A wedge from the origin over the polar arc a, out to r: what a run of teeth is cut to.
module claw_wedge_2d(a, r) let(n = ceil((a[1] - a[0]) / 2))
    polygon(concat([[0, 0]], [for (i = [0 : n]) let(t = a[0] + (a[1] - a[0]) * i / n) r * [cos(t), sin(t)]]));

// --- Along y (the grip frame's) ---------------------------------------------------------------------
// The rear wall's MR128, the fingers over the seats, the sleeve's front wall round the Span Mount's column,
// the sector and the pinion's teeth in front of it, the seam between the body and the cap, and the cap's
// MR128s against it; each axle's collars bear on its MR128s' inner races. The fingers stand on the roll
// axis, so the sleeve's wall sets how far forward the sector does.

MR128      = [8.000, 12.000, 3.500];             // C-405: bore, OD, width
MR128_RING = [9.200, 10.800];                    // inner ring OD, outer ring ID: the race model
FINGER_T   = 10.000;                             // a finger's hub, along y
GEAR_T     = 8.000;                              // the teeth's face width
COLLAR_T   = 0.500;
KEEL_WALL  = 1.000;                              // the keel's wall in front of the column's socket

function y_span(y0, t) = [y0, y0 + t];
// The build: two fingers or four. A 4-finger part or assembly sets $claw_fingers = 4; a special variable,
// because the assemblies use this file, and use carries no plain variable over.
function claw_fingers() = is_undef($claw_fingers) ? 2 : $claw_fingers;
// The keel's front face: the column's socket, its corner's round included, and the wall in front of it.
function claw_keel_front() = span_column_reach("revised") + KEEL_WALL;
function claw_teeth_y() = y_span(claw_keel_front() + FIT_RUN, GEAR_T);
// The gear's mid-plane, where its set screw stands; the gear is the same part in both builds.
function claw_gear_y() = let(t = claw_teeth_y()) (t[0] + t[1]) / 2;
// A finger's hub along y, in its own frame: flush with the blade's rear face, on which the finger prints, and
// all of its extra thickness forward of the blade.
function claw_hub_y() = y_span(-BLADE_T / 2, FINGER_T);
// Each pair of blades' mid-plane, rear to front: on the roll axis with two fingers. With four, about it,
// so that the grip stays centred on the roll, the front pair being the rear pair turned 180 deg about the roll
// axis: each pivot takes the other's finger, each hub's flush face is outward, and each hub's extra thickness
// inward. The front pair's hubs stand in front of the sector, which the column keeps forward, by as much as the
// 2-finger's stand behind it.
function claw_pair_y() = let(t = claw_teeth_y(), y = t[0] + t[1]) claw_fingers() == 2 ? [0] : [-y, y];
// The fingers' span along y, the blades' outer faces with four.
function claw_finger_y() = let(p = claw_pair_y(), h = claw_hub_y()) claw_fingers() == 2 ? h : [p[0] + h[0], p[1] - h[0]];
function claw_seat_y() = [claw_finger_y()[0] - FIT_RUN, claw_seat_front()];
// Where the axle's seat ends and its front collar stands: at the gear's front face, or FIT_RUN in front of the
// front pair's hubs.
function claw_seat_front() = claw_fingers() == 2 ? claw_teeth_y()[1] : claw_finger_y()[1] + FIT_RUN;
// Collar A behind the seat; collar B in front of it, FIT_RUN between it and the cap.
function claw_collar_y(b = false) = b ? y_span(claw_seat_front(), COLLAR_T) : y_span(claw_seat_y()[0] - COLLAR_T, COLLAR_T);
// The MR128s: the rear wall's behind collar A, the cap's in front of collar B.
function claw_rear_bearing_y() = y_span(claw_collar_y()[0] - MR128[2], MR128[2]);
function claw_front_bearing_y() = y_span(claw_collar_y(true)[1], MR128[2]);
function claw_journal_y(b = false) = b ? claw_front_bearing_y() : claw_rear_bearing_y();
// The two flat plates, the lid and the container's rear wall: each an MR128's width and a floor beyond it,
// a relief off the inner rings, and a cover over them. The cap's rear face is the seam.
CAP_FLOOR = 1.500;
COVER_T   = 1.000;
function claw_cap_y() = [claw_front_bearing_y()[0], claw_front_bearing_y()[1] + CAP_FLOOR];
function claw_cheek_y() = [claw_rear_bearing_y()[0] - CAP_FLOOR, claw_rear_bearing_y()[1]];
function claw_cover_t() = COVER_T;
// The blade's slot through the wall, y ±: FIT_RUN off the blade's faces.
function claw_slot_y() = BLADE_T / 2 + FIT_RUN;
// The Claw Finger Wall (#930-008), from the body's wall behind the blades to the seam, and the length of the
// lip on each of its ends: the rim's section, shallower than the rim, into a groove in an upper pillar's blend.
WALL_LIP = 1.500;
function claw_wall_y() = [claw_pair_y()[0] - claw_slot_y(), claw_cap_y()[0]];
function claw_wall_lip_l() = WALL_LIP;

// A shoulder on a race: on the inner alone, halfway across its ring; on the outer alone, bored to the
// running clearance off the inner ring (700-Differential/diff_params.scad's rule, an MR128's ring being
// too narrow to bore it halfway).
function claw_collar_d() = (MR128[0] + MR128_RING[0]) / 2;
function claw_floor_bore() = MR128_RING[0] + 2 * FIT_RUN;
function claw_mr128() = MR128;
function claw_mr128_ring() = MR128_RING;
// An MR128's seat, pressed.
function claw_seat_d(cfg) = fit_bore(MR128[1], fit_clearances(cfg)[1]);
// The cap's four M3 bolts, (x, z) on the seam, each in a pillar. The fingers' torque about
// their axes reaches the housing as forces in the seam's plane on the three MR128s, so the bolts stand
// round those, wide apart and close to them: outboard of each pivot, beside the pinion, and mirrored, so that
// the span bolts' heads (span_socket.scad's S4) have a clear line in from the front.
//
// THE NUTS (CR-3A21, specs/004.1 row 36a). Each bolt passes its pillar at the slip clearance and ends in an
// M3 nut, so the cap comes off and goes back without wearing a thread in the print:
//   - the upper pair run right through the pillar and the upper plate U1 into a nut in an axial trap with
//     crush ribs, open on U1's rear face (claw_cheek_y()[0]), where the rear MR128 seats leave room; the
//     trap runs in to JOINT_MIN_WALL short of U1's front face, so the nut sits as deep as U1 allows and
//     the 4-finger's M3 x 60, the longest the run takes, still ends past it;
//   - the lower pair end in a nut in a side-slot trap with crush ribs (../joints.scad, nut_trap), in a
//     boss on the pillar behind the gear plane, claw_trap_y(); the slot runs up into the cavity, so the
//     nut goes in before the pivots, and its flats face the pinion.
// The pillars are R2.65, so the Ø3.3 holes leave JOINT_MIN_WALL; the upper pair stand 0.1 and the lower
// pair 0.2 further out than the tapped design's, which keeps each pillar's margin off what turns past it.
BOLT = [3.000, 5.500, 3.000];                    // ISO 4762 M3: d, head d, head h
BOLT_SINK = 0.200;                               // the head under the cap's front face
PILLAR_R  = 2.650;                               // a bolt's pillar, round its clearance hole
function claw_cap_bolt() = BOLT;
function claw_cap_bolts() = [[21.8, 42], [-21.8, 42], [23.9, 23.2], [-23.9, 23.2]];
function claw_pillar_r() = PILLAR_R;
// Bolt i's length: the upper pair (i < 2) through U1 and their nut, the lower pair through their nut.
function claw_bolt_upper(i) = i < 2;
function claw_cap_bolt_l(i) = claw_fingers() == 2 ? (claw_bolt_upper(i) ? 30 : 16) : (claw_bolt_upper(i) ? 60 : 30);
// Where a bolt's head seats in its recess, and where bolt i's end stands in the body.
function claw_bolt_seat_y() = claw_cap_y()[1] - BOLT[2] - BOLT_SINK;
function claw_bolt_end_y(i) = claw_bolt_seat_y() - claw_cap_bolt_l(i);
function claw_bolt_recess_d() = fit_bore(BOLT[1], FIT_SLIP);
// The lower pair's traps along y: behind the gear plane by FIT_RUN and a wall; the nut bears on the +y end.
function claw_trap_y() = let(y1 = claw_teeth_y()[0] - FIT_RUN - JOINT_MIN_WALL) [y1 - nut_trap_depth("M3"), y1];
// The upper pair's nut traps open on U1's rear face and run in to a wall short of its front face, the nut
// bearing on the trap's floor.
function claw_rear_trap_y() = [claw_cheek_y()[0], claw_cheek_y()[1] - JOINT_MIN_WALL];
// The lower boss's radius round its bolt: the trap's vertex and a wall.
function claw_trap_boss_r() = joint_hex_r(nut_trap_af("M3")) + JOINT_MIN_WALL;
// The wall's rim, in a groove in the cap, each as a pair of faces at their distances in from the outline,
// along y from the seam: the cap's lip outside the groove, 1 thick at the mouth; the rim's two faces, each
// tapering `RIM[2]` over its length; and the groove's, FIT_SLIP off them.
RIM = [1.000, 2.500, 0.150];                     // the lip, the rim's length, each face's taper
function claw_rim_fit() = FIT_SLIP;
function claw_rim_l() = RIM[1];
function claw_rim_outer(t) = RIM[0] + claw_rim_fit() + RIM[2] * t;   // t 0 at the seam, 1 at the rim's end
function claw_rim_inner(t) = SHELL_WALL - RIM[2] * t;
function claw_groove_outer(t) = RIM[0] + RIM[2] * t;
function claw_groove_inner(t) = SHELL_WALL + claw_rim_fit() - RIM[2] * t;
// The Claw Body's floor, the outline's level bottom, the wall under the pinion's room, from which the Span
// Mount's socket is cut.
function claw_floor() = span_axis().y - claw_pinion_tip_r() - FIT_RUN - SHELL_WALL;
// The fillet on the housing's exposed edges, the wall all round its inside, and the fillet that blends a
// pillar into that wall.
function claw_edge_r() = 1.500;
SHELL_WALL = 2.500;
function claw_shell_wall() = SHELL_WALL;
// The +X side's arc's centre, the -X side's being its mirror: where the arc, drawn round all that the wall keeps,
// stands as near both bolts as their bosses allow, its end on the hub's wall.
function claw_shell_centre() = [3.750, 30.600];
function claw_blend_r() = 5.000;
// The housing's top: the wall over where the hubs' teeth reach, FIT_RUN off their swept tips, which stand
// higher than the hubs' rounds, to z 54.871 as measured from the teeth at full travel.
function claw_shell_top() = 54.900 + SHELL_WALL;
// How far the housing stands from a bolt: the head's recess, 1 of cap, and the groove outside that.
function claw_bolt_boss() = claw_bolt_recess_d() / 2 + 1.0 + claw_groove_inner(0);
// The pinion's tunnel through the body, about the span axis, and the room round its teeth: FIT_RUN off each.
function claw_shank_tunnel_r() = claw_shank_d() / 2 + FIT_RUN;
function claw_teeth_tunnel_r() = claw_pinion_tip_r() + FIT_RUN;

// --- Seats and journals -----------------------------------------------------------------------------

HEX_AF  = 10.000;                                // the seats, across flats; a vertex on +Z
JOURNAL = MR128[0];                              // in the MR128s, at FIT_PRESS

function claw_hex_af() = HEX_AF;
// The pinion's, off its teeth, and the widest of it that passes the sector on the way in: FIT_SLIP inside
// the sector's nearest tip (claw_sector_reach()), rounded down to 0.1.
function claw_shank_d() = floor(20 * (claw_sector_reach("revised") - FIT_SLIP)) / 10;
function claw_journal_d(cfg) = fit_pin(JOURNAL, fit_clearances(cfg)[1]);
// The hex across flats, grown by c on every face; its flats face ±X.
module claw_hex_2d(c = 0) rotate(30) circle(r = (HEX_AF / 2 + c) / cos(30), $fn = 6);

// --- Finger -----------------------------------------------------------------------------------------
// The blade follows the legacy claw finger's curve (Reference/superseded/ClawFinger_published-920-002.stl,
// at y 0): a straight shank off the hub, tangent into an arc whose grip face is R20.277 over 66.4 deg,
// ended in a full round. The shank's base stands inward of the pivot, toward the other finger, as far as
// the follower's teeth allow, its root's fillet ending where they end; so the shank is off the pivot's
// radial line, and the space between the closed fingers is a diamond. The shank's length keeps the
// pivot-to-tip length of the claw's first design, and its lean, outward, puts the closed tips' rounds
// touching on x = 0. The hub is round but for its teeth (claw_hub_arc()), and its set screw's line runs
// from under the blade, where its hole stops, to the hub's far side.

HUB_R    = 9.000;                                // the hub off its teeth
BLADE_T  = 7.000;                                // the blade, along y, about the mid-plane
BLADE_W  = 7.000;                                // the blade's width in its plane
GRIP_R   = 20.277;                               // the arc's grip face: 920-002's
GRIP_ARC = 66.400;                               // the arc's span: 920-002's
TIP_L    = 77.300;                               // pivot to the tip round's centre
ROOT_R   = 2.000;                                // the blade's fillet onto the hub
BLADE_F  = 1.000;                                // the fillet on the blade's edges, where it is handled
SCREW    = [3.000, 16.000];                    // M3 x 16 set screw (DIN 916): d, length, through
                                                 // the hub and the seat, in from the hub's far side
SCREW_A  = 120.000;                              // its line, polar in the drive finger's frame:
                                                 // through two of the hex's flats

function claw_hub_r() = HUB_R;
function claw_blade_t() = BLADE_T;
function claw_blade_w() = BLADE_W;
function claw_root_r() = ROOT_R;
function claw_blade_fillet() = BLADE_F;
function claw_screw() = SCREW;
function claw_screw_dir(s = 1) = s > 0 ? SCREW_A : 180 - SCREW_A;
// THE SET SCREW'S NUT (CR-3A21, specs/004.1 row 36b). The screw's thread is an M3 nut captured in the seat,
// in a blind side-slot trap across each cross hole (../joints.scad, nut_trap), its axis on the screw's
// line and centred on the pivot, its slot running out of the seat square to that line, so the nut drops
// in before the hub or the gear slides on and closes it. The hub's and the gear's holes pass the screw at
// the slip clearance on both sides, and it pins them in shear there. The screw stands SCREW_SHIFT toward
// its way in, so the hole's stop under the blade, 0.5 past its end, leaves JOINT_MIN_WALL with the
// clearance hole.
SCREW_SHIFT = 0.500;
function claw_screw_shift() = SCREW_SHIFT;
// The nut trap's slot, from the pivot out past the seat's vertex on that side.
function claw_screw_slot() = claw_hex_af() / 2 / cos(30) + 0.5;
// Where the set screw's hole stops under the blade, from the pivot: 0.5 past the screw's end, so that the
// wall it leaves to the shank's inner edge holds.
function claw_screw_stop() = SCREW[1] / 2 - SCREW_SHIFT + 0.500;

// The centreline's arc radius, and the tip's centre with the shank upright, its centreline at x = e:
// (e - Rc (1 - cos A), Ls + Rc sin A).
function rc() = GRIP_R + BLADE_W / 2;
function tip0_x(e = claw_base()) = e - rc() * (1 - cos(GRIP_ARC));
function claw_shank_l(e = claw_base()) = sqrt(TIP_L ^ 2 - tip0_x(e) ^ 2) - rc() * sin(GRIP_ARC);
function tip0(e = claw_base()) = [tip0_x(e), claw_shank_l(e) + rc() * sin(GRIP_ARC)];
// The lean, deg toward the roll axis (negative: outward), that puts the drive's tip round tangent to x = 0.
function claw_lean_at(e) = let(t = tip0(e)) acos((BLADE_W / 2 - claw_pivot().x) / norm(t)) - atan2(t.y, t.x);
// Where the follower's teeth end, polar in the drive's frame: the blade's root's fillet ends on the hub here.
function claw_root_dir() = 180 - claw_hub_arc(-1)[1];
// The shank's centreline off the pivot, negative: inward, so that the fillet, tangent to the hub at
// claw_root_dir(), is tangent to the shank's inner edge. The lean depends on it, so it is iterated.
function claw_base(i = 0, e = 0) = let(l = claw_lean_at(e), a = claw_root_dir())
    i == 6 ? e : claw_base(i + 1, (HUB_R + ROOT_R) * cos(a - l) + BLADE_W / 2 + ROOT_R);
function claw_lean() = claw_lean_at(claw_base());
// The tip round's centre, in the drive finger's own (x, z), with the claw closed.
function claw_tip() = let(t = tip0(), l = claw_lean())
    [t.x * cos(l) - t.y * sin(l), t.x * sin(l) + t.y * cos(l)];

// The blade upright, as a path: up the shank's +X side from the pivot's height, round the arc about
// (e - Rc, Ls) on its outer edge, over the tip's round, back along the arc's inner edge, and down the
// shank's -X side.
function blade_upright_path(n = 48) = let(e = claw_base(), l = claw_shank_l(), r = rc(), w = BLADE_W / 2, c = [e - r, l],
                                          t = c + r * [cos(GRIP_ARC), sin(GRIP_ARC)])
    concat([[e + w, 0]],
           [for (i = [0 : n]) let(a = GRIP_ARC * i / n) c + (r + w) * [cos(a), sin(a)]],
           [for (i = [1 : n / 2 - 1]) let(a = GRIP_ARC + 360 * i / n) t + w * [cos(a), sin(a)]],
           [for (i = [n : -1 : 0]) let(a = GRIP_ARC * i / n) c + (r - w) * [cos(a), sin(a)]],
           [[e - w, 0]]);


// --- Grip tubes ------------------------------------------------------------------------------------
// GRIP TUBES (CR-3A21, specs/004.1 rows 35 and 36). Each finger takes a length of silicone tubing
// (../920-ParallelGripper/grip_tube.scad owns its size and the grooves' section), pulled on over the tip
// round to end where the round begins, and running back along the blade's centreline over the whole arc and
// down the shank for the rest of its length, so that it covers the blade almost to where it leaves the
// housing. A groove round the blade, GRIP_GROOVE_IN in from each of the tube's ends, takes it in: the tip
// end's on the arc, the lower end's on the shank. The tube's lower end stands over the housing's top at every
// opening, nearest at full open, where the finger leans furthest out: TUBE_CLEAR or more (claw_tube_clear()).
GRIP_GROOVE_IN = 3.000;                          // each groove's centre in from the tube's end, on the centreline
TUBE_CLEAR     = 1.000;                          // the least the tube's lower end stands over the housing's top
function claw_arc_l() = rc() * GRIP_ARC * PI / 180;
// The tube's span on the shank, along it from the pivot's level (blade_upright_path()), the arc being all
// covered; and its grooves' centres, the lower end's along the shank, the tip end's in deg about the arc's centre.
function claw_tube_shank() = [claw_shank_l() - (grip_tube_claw()[2] - claw_arc_l()), claw_shank_l()];
function claw_groove_shank() = claw_tube_shank()[0] + GRIP_GROOVE_IN;
function claw_groove_arc() = GRIP_ARC - GRIP_GROOVE_IN / rc() * 180 / PI;
// The least that the tube's lower end, at its outer face, stands over the housing's top over the travel.
function claw_tube_clear() = let(p = claw_pivot(), e = claw_base(), s = claw_tube_shank()[0],
                                 w = BLADE_W / 2 + grip_tube_wall(grip_tube_claw()))
    min([for (o = [0 : claw_open_max()], x = [e - w, e + w]) let(t = claw_lean() - o)
        p.y + x * sin(t) + s * cos(t)]) - claw_shell_top();
// The blade's section across the arc, in (radius about the arc's centre, y), its edges R1, grown by r.
module claw_blade_section_2d(r = 0) translate([rc(), 0])
    offset(r = BLADE_F + r) square([BLADE_W - 2 * BLADE_F, BLADE_T - 2 * BLADE_F], center = true);
// Finger s's own frame moved to the arc's centre and turned with the lean: the shank's end on +X, the shank
// along -Z under it.
module claw_arc_centre(s = 1) let(l = claw_lean(), c0 = [claw_base() - rc(), claw_shank_l()],
                                  c = [c0.x * cos(l) - c0.y * sin(l), c0.x * sin(l) + c0.y * cos(l)])
    mirror([s > 0 ? 0 : 1, 0, 0]) translate([c.x, 0, c.y]) rotate([0, -l, 0]) children();
// Children, a section in (radius, y), swept about the arc's centre from a[0] to a[1] deg, in finger s's own frame.
module claw_on_arc(a, s = 1) claw_arc_centre(s) rotate([0, -a[0], 0]) rotate([90, 0, 0])
    rotate_extrude(angle = a[1] - a[0], $fn = 360) children();
// Children, the same section, run along the shank from z[0] to z[1] along it.
module claw_on_shank(z, s = 1) claw_arc_centre(s) translate([0, 0, z[0] - claw_shank_l()]) linear_extrude(z[1] - z[0]) children();
// The grooves, to subtract from finger s, and the tube on it, its inside 0.02 off the blade, its shank's part
// 0.01 into its arc's.
module claw_groove_2d() difference() { claw_blade_section_2d(1); claw_blade_section_2d(-grip_groove()[0]); }
module claw_grip_grooves(s = 1) let(h = grip_groove()[1] / 2, g = claw_groove_shank(), a = claw_groove_arc(), w = h / rc() * 180 / PI) {
    claw_on_shank([g - h, g + h], s) claw_groove_2d();
    claw_on_arc([a - w, a + w], s) claw_groove_2d();
}
module claw_tube_2d() difference() { claw_blade_section_2d(grip_tube_wall(grip_tube_claw())); claw_blade_section_2d(0.02); }
module claw_grip_tube(s = 1) {
    claw_on_shank(claw_tube_shank() + [0, 0.01], s) claw_tube_2d();
    claw_on_arc([0, GRIP_ARC], s) claw_tube_2d();
}

// --- Checks -----------------------------------------------------------------------------------------

// The tips' gap at an opening, deg: twice the drive's tip round's inner edge off x = 0.
function claw_tip_gap(open) = let(p = claw_pivot(), t = claw_tip())
    2 * (p.x + t.x * cos(open) + t.y * sin(open) - BLADE_W / 2);
// The pinion's journal's wall about its bolt's access bore.
function claw_pinion_wall(cfg) = (claw_journal_d(cfg) - fit_bore(5.5, fit_clearances(cfg)[0])) / 2;
// The finger's hub, at its teeth's root, over the hex's vertex.
function claw_hub_wall(cfg) = claw_hub_root_r() - (HEX_AF / 2 + fit_clearances(cfg)[0]) / cos(30);
// How far the hubs' teeth stand over the span XL-320's case top and pads (span_socket.scad's S3 step).
function claw_hub_over_servo() = claw_pivot().y - claw_hub_tip_r() - (span_axis().y + c102_case_dims()[0] + c102_pads()[0]);
// The set screw's hole, the seat's cross hole at its widest, off the drive hub's teeth, deg at the hub's
// face: the least of the two ends' margins.
function claw_screw_off_teeth() = let(a = claw_hub_arc(), h = asin(fit_bore(SCREW[0], FIT_SLIP) / 2 / HUB_R))
    min(a[0] - (SCREW_A + h), SCREW_A + 180 - h - a[1]);

// The wall from the set screw's hole's stop, at its corner on the teeth's side, to the shank's inner edge.
function claw_screw_wall() = let(a = SCREW_A, l = claw_lean(), c = claw_screw_stop() * [cos(a), sin(a)] - fastener_clear_d("M3") / 2 * [sin(a), -cos(a)])
    c.x * cos(l) + c.y * sin(l) - (claw_base() - BLADE_W / 2);

// How far each pillar stands off what turns past it: the upper +X one off the sector's end, past which
// it stands, and off the hub's room; the lower +X one off the teeth's room and the sector's tips.
function claw_pillar_sector_end() = let(d = claw_cap_bolts()[0] - claw_pivot(), a = atan2(d.y, d.x) + 360 - claw_sector_arc()[1])
    norm(d) * sin(a) - FIT_RUN - PILLAR_R;
function claw_pillar_hub() = norm(claw_cap_bolts()[0] - claw_pivot()) - claw_hub_r() - FIT_RUN - PILLAR_R;
function claw_pillar_teeth() = norm(claw_cap_bolts()[2] - span_axis()) - PILLAR_R - claw_teeth_tunnel_r();
function claw_pillar_tips() = norm(claw_cap_bolts()[2] - claw_pivot()) - PILLAR_R - claw_sector_tip_r() - FIT_RUN;
// The pillar's wall round its clearance hole, and the rim's width at its end.
function claw_pillar_wall() = PILLAR_R - fastener_clear_d("M3") / 2;
// The lower boss off the pinion's tunnel, and how far each bolt ends past its nut's far face.
function claw_trap_boss_shank() = norm(claw_cap_bolts()[2] - span_axis()) - claw_trap_boss_r() - claw_shank_tunnel_r();
function claw_bolt_past_nut(i) = (claw_bolt_upper(i) ? claw_rear_trap_y()[1] : claw_trap_y()[1]) - fastener_nut_h("M3") - claw_bolt_end_y(i);
function claw_rim_tip() = claw_rim_inner(1) - claw_rim_outer(1);

assert(claw_fingers() == 4 || claw_keel_front() >= claw_finger_y()[1], "the sleeve's front stands behind the fingers' front");
assert(claw_pillar_sector_end() >= 0, str("the upper pillar stands ", claw_pillar_sector_end(), " off the sector's end"));
assert(claw_pillar_hub() >= 0, str("the upper pillar stands ", claw_pillar_hub(), " off the hub's room"));
assert(claw_pillar_teeth() >= 0, str("the lower pillar stands ", claw_pillar_teeth(), " off the teeth's room"));
assert(claw_pillar_tips() >= 0, str("the lower pillar stands ", claw_pillar_tips(), " off the sector's tips"));
assert(claw_pillar_wall() >= JOINT_MIN_WALL, str("the pillar's wall round its hole is ", claw_pillar_wall()));
assert(claw_rim_tip() >= 1.0, str("the rim's end is ", claw_rim_tip(), " wide"));
assert(claw_trap_boss_shank() >= 0, str("the lower trap's boss stands ", claw_trap_boss_shank(), " off the pinion's tunnel"));
for (i = [0 : 3]) assert(claw_bolt_past_nut(i) >= 0, str("cap bolt ", i, " ends ", -claw_bolt_past_nut(i), " short of its nut's far face"));
assert(claw_hub_r() - claw_screw()[1] / 2 - SCREW_SHIFT >= 0.5, "the set screw stands proud of the hub");
assert(claw_hex_af() / 2 - nut_trap_depth("M3") / 2 >= JOINT_MIN_WALL, "the set screw's nut trap thins the seat");
assert(claw_screw_off_teeth() >= 0, str("the set screw's hole reaches ", -claw_screw_off_teeth(), " deg into the hub's teeth"));
assert(claw_screw_wall() >= 1.0, str("the set screw's hole stops ", claw_screw_wall(), " off the shank's inner edge"));
assert(claw_pinion_wall("revised") >= 1.0, str("the pinion's journal wall is ", claw_pinion_wall("revised")));
assert(claw_hub_wall("revised") >= 1.0, str("the hub's wall is ", claw_hub_wall("revised")));
assert(claw_hub_over_servo() >= FIT_RUN, str("the hubs stand ", claw_hub_over_servo(), " over the servo"));
assert(claw_tube_shank()[0] < claw_shank_l(), "the grip tube is shorter than the arc");
assert(claw_tube_clear() >= TUBE_CLEAR, str("the grip tube's lower end stands ", claw_tube_clear(), " over the housing's top"));
