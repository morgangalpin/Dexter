// Joint library: the fasteners and fastened joints the printed parts draw, so that every joint comes
// apart for service and none waits on a cure (CR-3A21). It owns:
//
//   - the fastener table, fastener(): the M2, M2.5, M2.6 and M3 screws, nuts and washers, and the
//     heat-set inserts' pilots, each read through an accessor;
//   - the cutters a part subtracts: bolt_hole, nut_trap, insert_hole, tap_pilot, bolted_joint,
//     arc_slot, clip_groove, thread_lock_screw;
//   - the positives a part unions, each with its cutter: insert_boss, clamp_ears, the clamp sleeves
//     (square_tube_clamp, tube_lap_collar, shaft_clamp_hub), strake_pinch and strake_retainer;
//   - printed threads at the thread fit: thread_fit, thread_union, collet_union;
//   - the hardware solids an assembly draws for its clash check: screw, nut, insert, washer, and
//     bolted_joint_hardware.
//
// Which joint an interface takes is specs/004.1-Joints.md's, and the classes' values and policy are
// print_fit.scad's and specs/007.2 § Print fits'. Each feature below names the class it is drawn at:
// a fastener's clearance and a printed mate are FIT_SLIP, a bought tube, rod or strake FIT_PRESS, a
// printed thread FIT_THREAD. The coupon that qualifies them is 950-Tooling/joint_coupon.scad.
//
// USE. `include` this file in place of print_fit.scad, which it includes, so `-D FIT_THREAD=...` still
// reaches a single render. It uses no BOSL2, so an assembly can `use` or `include` it for the hardware
// solids without BOSL2's overrides of the built-ins; the threads are drawn here for the same reason, and
// so that their phase is this file's to state (thread_r()). It sets no $fn: round features follow the
// caller's, and the threads choose their own facet count (thread_n()).
//
// FRAMES, mm and deg. Every cutter and positive stands on +Z:
//   - z = 0 is the face the feature opens on or stands on. A cutter goes into -z and runs JOINT_EPS past
//     z = 0, so that it opens cleanly.
//   - A hex has two vertices on ±X and its flats facing ±Y; a nut trap's side slot runs along +X,
//     between the ±Y flats.
//   - A thread is drawn on z in [at, at + l], and its phase depends on z alone, so a male and a female
//     drawn in one frame mate.
//   - A hardware solid stands on the face it bears on at z = 0: a screw's head seat (the head on +z, the
//     shank on -z), a nut's or a washer's bearing face (the body on +z), an insert's top (the body on -z).
//
// WALLS. Every module that computes a wall asserts it is at least JOINT_MIN_WALL (1.0 mm).

include <print_fit.scad>

JOINT_EPS          = 0.01;    // a cutter's overrun past the face it opens on
JOINT_LAP          = 0.005;   // the overlap that joins two solids without a shared face (Manifold)
JOINT_MIN_WALL     = 1.000;   // the thinnest printed wall a joint may leave
JOINT_RIB_R        = 0.400;   // a crush rib's radius
JOINT_RIB_CRUSH    = 0.150;   // how far a crush rib stands into the nut's nominal flat
JOINT_LEAD_IN      = 0.400;   // the 45 deg chamfer at a nut trap's mouth
JOINT_INSERT_EXTRA = 1.000;   // an insert's pilot runs this far past the insert, for melt and screw tip
JOINT_TAP_EXTRA    = 1.000;   // a tap pilot runs this far past the screw's tip
JOINT_SLIT         = 1.000;   // a collet's slit, across
JOINT_KEY          = [3.000, 1.000];   // a collet's key rib: across, and proud of its cone's root
JOINT_FLUTE        = 0.600;   // a union nut's finger flutes, deep

// --- Fastener table ----------------------------------------------------------------------------------
// One row per size: name, nominal d, pitch, socket head [d, h], button head [d, h], hex nut [AF, m],
// flat washer [id, od, h], heat-set insert [pilot d, length, od]. Sources:
//   - socket head ISO 4762 (DIN 912), button head ISO 7380-1, hex nut ISO 4032 (DIN 934), washer
//     ISO 7089 (DIN 125-A), each at its nominal (the largest the standard allows for a head);
//   - M2.6, which is not an ISO size (the XL-320's horn screw, C-102): JIS B 1176 head and JIS B 1181
//     style 1 nut; its button head and washer are taken as M2.5's. To be measured on the bought screw;
//   - the inserts: short brass heat-set inserts as the common vendor lines (CNC Kitchen, Ruthex) size
//     them, M2 x 3 x 3.5 OD and M3 x 4 x 5.0 OD on a 3.2 and a 4.0 pilot, M2.5 x 4 x 4.0 OD on 3.6. These
//     are assumptions until the catalogue's insert line (007.1 § 6) is chosen; its datasheet replaces
//     them. No insert is listed for M2.6.
JOINT_FASTENERS = [
    ["M2",   2.0, 0.40, [3.8, 2.0], [3.5, 1.30], [4.0, 1.6], [2.2, 5.0, 0.3], [3.2, 3.0, 3.5]],
    ["M2.5", 2.5, 0.45, [4.5, 2.5], [4.7, 1.50], [5.0, 2.0], [2.7, 6.0, 0.5], [3.6, 4.0, 4.0]],
    ["M2.6", 2.6, 0.45, [4.5, 2.6], [4.7, 1.50], [5.0, 2.0], [2.8, 6.0, 0.5], undef],
    ["M3",   3.0, 0.50, [5.5, 3.0], [5.7, 1.65], [5.5, 2.4], [3.2, 7.0, 0.5], [4.0, 4.0, 5.0]],
];

function fastener(size) = let(r = [for (f = JOINT_FASTENERS) if (f[0] == size) f])
    assert(len(r) == 1, str("joints.scad has no fastener ", size)) r[0];
function fastener_d(size) = fastener(size)[1];
function fastener_pitch(size) = fastener(size)[2];
// A head's [d, h]: "socket", "button", or "none" (a set screw, no wider than its thread).
function fastener_head(size, head = "socket") =
    head == "socket" ? fastener(size)[3] : head == "button" ? fastener(size)[4]
    : assert(head == "none", str("unknown head ", head)) [fastener_d(size), 0];
function fastener_head_d(size, head = "socket") = fastener_head(size, head)[0];
function fastener_head_h(size, head = "socket") = fastener_head(size, head)[1];
function fastener_nut_af(size) = fastener(size)[5][0];
function fastener_nut_h(size) = fastener(size)[5][1];
function fastener_washer_id(size) = fastener(size)[6][0];
function fastener_washer_od(size) = fastener(size)[6][1];
function fastener_washer_h(size) = fastener(size)[6][2];
function fastener_insert(size) = let(i = fastener(size)[7])
    assert(!is_undef(i), str("no heat-set insert is catalogued for ", size)) i;
function fastener_insert_pilot(size) = fastener_insert(size)[0];
function fastener_insert_l(size) = fastener_insert(size)[1];
function fastener_insert_od(size) = fastener_insert(size)[2];

// The features at their classes: a screw's clearance, its head's counterbore and a nut's trap at
// FIT_SLIP; the pilot a screw taps at FIT_TAP; an insert's pilot at the vendor's size, deep enough for
// the insert and JOINT_INSERT_EXTRA.
function fastener_clear_d(size) = fit_bore(fastener_d(size), FIT_SLIP);
function fastener_tap_d(size) = fit_pin(fastener_d(size), FIT_TAP);
function fastener_cbore_d(size, head = "socket") = fit_bore(fastener_head_d(size, head), FIT_SLIP);
function nut_trap_af(size) = fit_bore(fastener_nut_af(size), FIT_SLIP);
function nut_trap_depth(size) = fastener_nut_h(size) + FIT_SLIP;
function insert_hole_depth(size) = fastener_insert_l(size) + JOINT_INSERT_EXTRA;
// A hex's circumradius, from its width across flats.
function joint_hex_r(af) = af / sqrt(3);

// --- 2D helpers ---------------------------------------------------------------------------------------

module joint_prism(z0, z1) translate([0, 0, z0]) linear_extrude(z1 - z0, convexity = 6) children();
module joint_hex_2d(af) circle(r = joint_hex_r(af), $fn = 6);
// A round hole that prints lying down: a 45 deg roof on +Y, so it needs no support with +Y up.
module joint_teardrop_2d(d) hull() {
    circle(d = d);
    polygon(d / 2 * [[cos(45), sin(45)], [0, sqrt(2)], [-cos(45), sin(45)]]);
}
module joint_hole_2d(d, teardrop = false) if (teardrop) joint_teardrop_2d(d); else circle(d = d);

// --- Cutters ------------------------------------------------------------------------------------------

// A screw's clearance hole, l deep, and its head's counterbore, cbore_depth deep, from the face at z = 0.
module bolt_hole(size, l, head = "socket", cbore_depth = 0, teardrop = false) {
    joint_prism(-l - JOINT_EPS, JOINT_EPS) joint_hole_2d(fastener_clear_d(size), teardrop);
    if (head != "none" && cbore_depth > 0)
        joint_prism(-cbore_depth, JOINT_EPS) joint_hole_2d(fastener_cbore_d(size, head), teardrop);
}

// The crush ribs a nut is pressed past, each standing joint_rib_reach() in from the trap's wall, so
// JOINT_RIB_CRUSH into the nut's nominal flat. An axial trap has one on every other flat; a side slot
// has a pair on its walls just past the seated nut's vertex, a detent the nut is pushed through.
function joint_rib_reach() = FIT_SLIP + JOINT_RIB_CRUSH;
module joint_ribs_2d(size, side_slot = 0) let(af = nut_trap_af(size), r = JOINT_RIB_R, o = af / 2 + r - joint_rib_reach())
    if (side_slot == 0) for (a = [90, 210, 330]) rotate(a) translate([o, 0]) circle(r = r, $fn = 24);
    else for (s = [-1, 1]) translate([joint_hex_r(af) + r, s * o]) circle(r = r, $fn = 24);

// A nut's pocket in section: the hex at FIT_SLIP, its side slot along +X, less its ribs.
module joint_nut_pocket_2d(size, side_slot = 0, ribs = true) let(af = nut_trap_af(size)) difference() {
    union() {
        joint_hex_2d(af);
        if (side_slot > 0) translate([0, -af / 2]) square([side_slot, af]);
    }
    if (ribs) joint_ribs_2d(size, side_slot);
}

// A hex nut's trap, depth deep from the face at z = 0 (default: the nut and FIT_SLIP). With side_slot
// > 0 the nut slides in along -X from a face side_slot away, and the pocket is closed at both ends, on
// z in [-depth, 0]; otherwise the nut goes in along -Z past a 45 deg lead-in, where the ribs stop.
module nut_trap(size, depth = undef, side_slot = 0, ribs = true) let(h = is_undef(depth) ? nut_trap_depth(size) : depth) {
    joint_prism(-h, side_slot > 0 ? 0 : JOINT_EPS) joint_nut_pocket_2d(size, side_slot, ribs);
    if (side_slot == 0) hull() {
        joint_prism(-JOINT_LEAD_IN, -JOINT_LEAD_IN + JOINT_LAP) joint_hex_2d(nut_trap_af(size));
        joint_prism(0, JOINT_EPS) joint_hex_2d(nut_trap_af(size) + 2 * JOINT_LEAD_IN);
    }
}

// A heat-set insert's pilot from the face at z = 0, with a 0.3 x 45 deg lead-in, and below it a
// clearance hole `below` deep for the screw's tip.
module insert_hole(size, below = 0) let(d = fastener_insert_pilot(size), h = insert_hole_depth(size)) {
    joint_prism(-h, JOINT_EPS) circle(d = d);
    translate([0, 0, -0.3]) cylinder(h = 0.3 + JOINT_EPS, d1 = d, d2 = d + 0.6 + 2 * JOINT_EPS);
    if (below > 0) joint_prism(-h - below, -h + JOINT_LAP) circle(d = fastener_clear_d(size));
}

// The pilot a screw cuts its own thread into, for an unloaded bracket alone (joint-design skill, Tap
// pilot): l is the screw's engaged length; the pilot runs JOINT_TAP_EXTRA past its tip.
module tap_pilot(size, l) joint_prism(-l - JOINT_TAP_EXTRA, JOINT_EPS) circle(d = fastener_tap_d(size));

// A through-bolt and its captured nut along -Z: the head's face at z = 0, its counterbore head_cbore
// deep, `grip` the length the screw clamps between the head's seat and the nut's, and the nut's trap
// opening on the far face, at z = -bolted_joint_length(), nut_depth deep.
function bolted_joint_length(size, grip, head_cbore = 0, nut_depth = undef) =
    head_cbore + grip + (is_undef(nut_depth) ? nut_trap_depth(size) : nut_depth);
module bolted_joint(size, grip, head_cbore = 0, nut_depth = undef, head = "socket", side_slot = 0, ribs = true, teardrop = false)
    let(n = is_undef(nut_depth) ? nut_trap_depth(size) : nut_depth, far = bolted_joint_length(size, grip, head_cbore, n)) {
    bolt_hole(size, far, head, head_cbore, teardrop);
    translate([0, 0, -far]) mirror([0, 0, 1]) nut_trap(size, n, side_slot, ribs);
}

// A slot of width w on radius r from a0 to a1 deg, round-ended, through a plate h thick below z = 0:
// it lets a bolt circle be clocked at assembly.
module arc_slot_2d(r, w, a0, a1) let(n = max(2, ceil(abs(a1 - a0) / 3)), arc = function(rr, i) let(a = a0 + (a1 - a0) * i / n) rr * [cos(a), sin(a)]) {
    polygon(concat([for (i = [0 : n]) arc(r + w / 2, i)], [for (i = [n : -1 : 0]) arc(r - w / 2, i)]));
    for (a = [a0, a1]) translate(r * [cos(a), sin(a)]) circle(d = w);
}
module arc_slot(r, w, a0, a1, h) joint_prism(-h - JOINT_EPS, JOINT_EPS) arc_slot_2d(r, w, a0, a1);

// A groove w wide and `depth` deep, centred on z = 0, round a shaft of diameter d (or, internal, round
// the inside of a bore of diameter d): for a clip, or the tip of a lock screw.
module clip_groove(d, w, depth, internal = false) let(r = d / 2, a = internal ? r - 1 : r - depth, b = internal ? r + depth : r + 1)
    rotate_extrude() polygon([[a, -w / 2], [b, -w / 2], [b, w / 2], [a, w / 2]]);

// A radial lock screw through a wall that runs from r_in to r_out about the Z axis, along +X at
// z = 0: a set screw's clearance hole through the wall and its nut in a side-slot trap at mid-wall,
// the slot running `slot` along +Z to the wall's end face. The screw is driven from outside, through
// the nut, onto the part inside the wall; its thrust pushes the nut outward onto the trap's outer face.
module thread_lock_screw(size, r_in, r_out, slot) let(n = nut_trap_depth(size), x = (r_in + r_out) / 2) {
    assert(r_out - r_in >= n + 2 * JOINT_MIN_WALL, str("the lock screw's nut leaves ", (r_out - r_in - n) / 2, " of wall"));
    translate([r_out, 0, 0]) rotate([0, 90, 0]) bolt_hole(size, r_out - r_in + 1, head = "none");
    translate([x + n / 2, 0, 0]) rotate([0, 90, 0]) rotate(180) nut_trap(size, n, slot + JOINT_EPS);
}

// --- Positives ---------------------------------------------------------------------------------------

// A boss for a heat-set insert, h tall below its top face at z = 0, `wall` round the insert's OD; the
// part cuts insert_hole() from it.
module insert_boss(size, h, wall = 1.2) let(od = fastener_insert_od(size)) {
    assert(wall >= JOINT_MIN_WALL, str("the insert boss's wall is ", wall));
    joint_prism(-h, 0) circle(d = od + 2 * wall);
}

// Clamp ears either side of a slit `gap` wide on x = 0, standing on +Y from y = y0 to y0 + clamp_ear_h(),
// z in [0, len], with n bolts across them along -X: the head on the +X ear's face, the nut trapped in
// the -X ear's. The part = difference() { union() { body; clamp_ears() } clamp_ears_cut() }.
function clamp_ear_t(size) = nut_trap_depth(size) + JOINT_MIN_WALL + 0.5;
function clamp_ear_bolt_y(size) = joint_hex_r(nut_trap_af(size)) + JOINT_MIN_WALL;
function clamp_ear_h(size) = 2 * clamp_ear_bolt_y(size);
function clamp_ear_zs(len, n) = [for (i = [0 : n - 1]) len * (i + 0.5) / n];
module clamp_ears(size, gap, n, len, y0 = 0) let(w = gap / 2 + clamp_ear_t(size))
    translate([-w, y0 - JOINT_LAP, 0]) cube([2 * w, clamp_ear_h(size) + JOINT_LAP, len]);
module clamp_ears_cut(size, gap, n, len, y0 = 0, slit_from = 0) let(t = clamp_ear_t(size), x = gap / 2 + t, y = y0 + clamp_ear_bolt_y(size)) {
    translate([-gap / 2, slit_from, -JOINT_EPS]) cube([gap, y0 + clamp_ear_h(size) - slit_from + JOINT_EPS, len + 2 * JOINT_EPS]);
    for (z = clamp_ear_zs(len, n)) translate([x, y, z]) rotate([0, 90, 0]) rotate(90)
        bolted_joint(size, 2 * x - nut_trap_depth(size), 0);
}

// A clamp sleeve on +Z, z in [0, len], round a bought section: a number is a round tube's or rod's OD,
// [side, r] a square tube's side and corner radius. The bore is the section at `fit` (default
// FIT_PRESS: the tube slides in by hand until the bolts close the slit), the wall `wall` thick round
// it, and the slit and clamp ears on +Y. part: "body", "cut", or "all" (the body less its cut).
function clamp_section_y(section) = is_list(section) ? section[0] / 2 : section / 2;
module clamp_section_2d(section, c) if (is_list(section))
        offset(r = section[1] + c) square(section[0] - 2 * section[1], center = true);
    else circle(d = fit_bore(section, c));
module clamp_sleeve(section, len, wall, gap, size = "M3", n = 1, part = "all", fit = FIT_PRESS)
    let(y0 = clamp_section_y(section) + fit + wall - JOINT_MIN_WALL) {
    assert(wall >= JOINT_MIN_WALL, str("the clamp sleeve's wall is ", wall));
    if (part == "all") difference() {
        clamp_sleeve(section, len, wall, gap, size, n, "body", fit);
        clamp_sleeve(section, len, wall, gap, size, n, "cut", fit);
    }
    if (part == "body") {
        joint_prism(0, len) offset(r = wall) clamp_section_2d(section, fit);
        clamp_ears(size, gap, n, len, y0);
    }
    if (part == "cut") {
        joint_prism(-JOINT_EPS, len + JOINT_EPS) clamp_section_2d(section, fit);
        clamp_ears_cut(size, gap, n, len, y0);
    }
}
// The three uses: a square tube in a slotted socket; a collar round a tube over a printed spigot; a
// hub on a bought rod.
module square_tube_clamp(side, len, wall, gap, bolts = 2, r = 1.5, size = "M3", part = "all")
    clamp_sleeve([side, r], len, wall, gap, size, bolts, part);
module tube_lap_collar(od, len, wall, gap, size = "M3", n = 1, part = "all")
    clamp_sleeve(od, len, wall, gap, size, n, part);
module shaft_clamp_hub(d, len, size = "M3", wall = 2.0, gap = 1.0, part = "all")
    clamp_sleeve(d, len, wall, gap, size, 1, part);

// A strake pinch: a bought strake of `section` [w, t] in its slot on Z (t along X, w along Y, centred on
// the origin), pressed onto the slot's -X wall by a printed pad behind it, which a set screw along +X
// drives through a nut. The nut's trap opens into the pad's pocket, so the screw's thrust seats the
// nut on the trap's outer face. `face` is the host's outer face, x; `pad` [length along z, thickness];
// slot_l > 0 also cuts the strake's slot, at FIT_PRESS, over z in ±slot_l / 2. part: "cut" or "pad".
function strake_pad_back(section, pad) = section[1] / 2 + FIT_PRESS + pad[1] + FIT_SLIP;
module strake_pinch(section, size = "M3", pad = [8, 2], face = 10, slot_l = 0, part = "cut") let(x = strake_pad_back(section, pad), n = nut_trap_depth(size)) {
    assert(face - x - n >= JOINT_MIN_WALL, str("the pinch's nut leaves ", face - x - n, " of wall"));
    if (part == "pad") translate([section[1] / 2 + FIT_PRESS, -section[0] / 2, -pad[0] / 2]) cube([pad[1], section[0], pad[0]]);
    if (part == "cut") {
        translate([section[1] / 2, -section[0] / 2 - FIT_SLIP, -pad[0] / 2 - FIT_SLIP]) cube([x - section[1] / 2, section[0] + 2 * FIT_SLIP, pad[0] + 2 * FIT_SLIP]);
        translate([x, 0, 0]) rotate([0, -90, 0]) nut_trap(size, n);
        translate([face, 0, 0]) rotate([0, 90, 0]) bolt_hole(size, face - x, head = "none");
        if (slot_l > 0) joint_prism(-slot_l / 2, slot_l / 2) square([fit_bore(section[1], FIT_PRESS), fit_bore(section[0], FIT_PRESS)], center = true);
    }
}

// A strake retainer: a plate over the end of a strake's slot, which already carries the strake's shear,
// that traps the strake along Z. The slot ends on the host's face at z = 0 with the strake flush; the
// plate stands on that face, `plate_t` thick, held by one screw into an insert beside the slot on +X.
// part: "plate" (with its screw's hole and counterbore) or "cut" (the insert's pilot in the host).
function strake_retainer_x(section, size) = section[1] / 2 + FIT_PRESS + JOINT_MIN_WALL + fastener_insert_od(size) / 2;
module strake_retainer(section, size = "M2", plate_t = 2.0, head = "button", part = "plate") let(x = strake_retainer_x(section, size), r = fastener_cbore_d(size, head) / 2 + JOINT_MIN_WALL) {
    assert(plate_t >= JOINT_MIN_WALL, str("the retainer plate is ", plate_t, " thick"));
    if (part == "cut") translate([x, 0, 0]) insert_hole(size);
    if (part == "plate") difference() {
        hull() for (p = [[0, 0], [x, 0]]) translate(p) joint_prism(0, plate_t) circle(r = max(r, section[0] / 2 + JOINT_MIN_WALL));
        translate([x, 0, plate_t]) bolt_hole(size, plate_t, head = "none");
    }
}

// --- Threads ------------------------------------------------------------------------------------------
// A printed thread, printed with its axis vertical: one start, flanks at angle / 2 to the plane square to
// the axis (default 90, so 45 deg flanks, the steepest overhang that prints unsupported), a crest and a
// root flat of equal width, and depth (default 0.3 x pitch) between them. The female is the male's
// profile grown FIT_THREAD radially, crest and root alike, so each flank stands FIT_THREAD x sin(angle / 2)
// off its mate; that is the class's definition (print_fit.scad).

function thread_depth(pitch, depth = undef) = is_undef(depth) ? 0.3 * pitch : depth;
function thread_flank(depth, angle) = depth / tan(angle / 2);           // a flank's length along the axis
function thread_flat(pitch, depth, angle) = (pitch - 2 * thread_flank(depth, angle)) / 2;
// The male's radius at phase u along the axis: the root flat from u = 0, the rising flank, the crest flat,
// the falling flank, repeating every pitch.
function thread_r(d, pitch, u, depth = undef, angle = 90) =
    let(h = thread_depth(pitch, depth), s = thread_flank(h, angle), f = thread_flat(pitch, h, angle),
        v = u - pitch * floor(u / pitch), r0 = d / 2 - h)
    v < f ? r0 : v < f + s ? r0 + (v - f) / s * h : v < 2 * f + s ? d / 2 : d / 2 - (v - 2 * f - s) / s * h;
// The phase at height z and polar angle a: a right-hand thread rises with a, a left-hand one falls.
function thread_u(pitch, z, a, hand = "right") = z - (hand == "left" ? -1 : 1) * pitch * a / 360;
// The facets round the thread: enough that a facet's chord stands within 0.02 of the arc.
function thread_n(d) = 4 * ceil(180 / acos(1 - 0.02 / (d / 2)) / 4);
// The phases of the male's crest and root flats' middles, for a probe to aim at.
function thread_crest_u(pitch, depth = undef, angle = 90) =
    let(h = thread_depth(pitch, depth)) 1.5 * thread_flat(pitch, h, angle) + thread_flank(h, angle);
function thread_root_u(pitch, depth = undef, angle = 90) = thread_flat(pitch, thread_depth(pitch, depth), angle) / 2;

module joint_thread_check(d, pitch, depth, angle, c) {
    assert(angle >= 90, str("a thread angle of ", angle, " leaves flanks flatter than 45 deg"));
    assert(thread_flat(pitch, depth, angle) > 0, "the thread's flanks leave no flat");
    assert(depth - c >= 0.2 - 1e-9, str("the thread engages ", depth - c, " radially"));
}
// The section at z = 0, grown c radially, and the helix it sweeps over z in [z0, z1]: each slice turns
// one facet, so the helix's chords stand as close to it as the facets do to the arc.
module thread_section_2d(d, pitch, depth, angle, hand, c, n)
    polygon([for (i = [0 : n - 1]) let(a = 360 * i / n) (thread_r(d, pitch, thread_u(pitch, 0, a, hand), depth, angle) + c) * [cos(a), sin(a)]]);
module thread_helix(d, pitch, z0, z1, depth, angle, hand, c) let(n = thread_n(d), s = hand == "left" ? -1 : 1)
    translate([0, 0, z0]) rotate(s * 360 * z0 / pitch)
        linear_extrude(z1 - z0, twist = -s * 360 * (z1 - z0) / pitch, slices = ceil((z1 - z0) / pitch * n), convexity = 10)
            thread_section_2d(d, pitch, depth, angle, hand, c, n);

// The male, on z in [at, at + l], its ends chamfered 45 deg to the root so no thread ends in a feather;
// or the female's cutter, grown c, running JOINT_EPS past both ends and countersunk to the root there.
module thread_fit(d, pitch, l, internal = false, hand = "right", depth = undef, angle = 90, c = FIT_THREAD, at = 0)
    let(h = thread_depth(pitch, depth), r0 = d / 2 - h, e = 0.1) {
    joint_thread_check(d, pitch, h, angle, c);
    assert(l > 2 * (h + e), str("a thread ", l, " long is all chamfer"));
    if (!internal) intersection() {
        thread_helix(d, pitch, at, at + l, h, angle, hand, 0);
        translate([0, 0, at]) rotate_extrude() polygon([[0, 0], [r0, 0], [d / 2 + e, h + e], [d / 2 + e, l - h - e], [r0, l], [0, l]]);
    }
    if (internal) {
        thread_helix(d, pitch, at - JOINT_EPS, at + l + JOINT_EPS, h, angle, hand, c);
        translate([0, 0, at - JOINT_EPS]) joint_countersink(d / 2 + c, r0 + c, h);
        translate([0, 0, at + l + JOINT_EPS]) mirror([0, 0, 1]) joint_countersink(d / 2 + c, r0 + c, h);
    }
}
// A 45 deg countersink from radius r1 at z = 0 to r0, h up: a female thread's mouth.
module joint_countersink(r1, r0, h) cylinder(h = h + JOINT_EPS, r1 = r1 + JOINT_EPS, r2 = r0 - JOINT_EPS);

// Two printed parts screwed together and locked: the male's shoulder at z = 0, a plain band `band`
// long above it at the male's root diameter with a groove for the lock screw's tip, then the thread,
// l long; the female's end face meets the shoulder, and a set screw through its wall (wall thick
// outside the thread's root) and a side-slot nut bears in the groove, so the joint cannot unscrew.
// part: "male" (the spigot, to union on the male part), "female_cut" (its bore, to cut from the
// female part), or "female" (a plain ring round female_cut, for a coupon).
function thread_union_band(lock) = fastener_clear_d(lock) + 2 * JOINT_MIN_WALL;
module thread_union(d, pitch, l, part = "male", lock = "M3", wall = undef, hand = "right", depth = undef, c = FIT_THREAD)
    let(h = thread_depth(pitch, depth), b = thread_union_band(lock), w = is_undef(wall) ? nut_trap_depth(lock) + 2 * JOINT_MIN_WALL : wall, ro = d / 2 + c + w) {
    if (part == "male") difference() {
        union() {
            joint_prism(0, b + JOINT_LAP) circle(r = d / 2 - h);
            thread_fit(d, pitch, l, false, hand, h, at = b);
        }
        translate([0, 0, b / 2]) clip_groove(d - 2 * h, fastener_clear_d(lock), 0.5);
    }
    if (part == "female_cut") {
        joint_prism(-JOINT_EPS, b + JOINT_LAP) circle(r = d / 2 + c);
        thread_fit(d, pitch, l, true, hand, h, c = c, at = b);
        translate([0, 0, b / 2]) mirror([0, 0, 1]) thread_lock_screw(lock, d / 2 + c, ro, b / 2);
    }
    if (part == "female") difference() {
        joint_prism(0, b + l) circle(r = ro);
        thread_union(d, pitch, l, "female_cut", lock, w, hand, h, c);
    }
}

// --- Collet union -------------------------------------------------------------------------------------
// A threaded collet union on a bought tube: a collet sleeve slides on the tube, its slit fingers' outer
// taper in a conical seat in the mating part; a union nut on the seat's male thread pushes the collet
// into the seat, which closes the fingers on the tube. Until the nut is tightened the tube slides.
//
// FRAME, the home position (drawn): the tube on +Z; z = 0 the seat's mouth and the boss's top face, the
// collet's cone on z in [-grip, 0] FIT_SLIP inside the seat, its band above it on [0, band], and the
// nut's end wall on the band's top. Tightening moves the collet and the nut down by up to `travel`, the
// seat's cone running on that far below the collet's tip; the band is narrowed so it never meets the seat.
//
// The spec: tube (a number: a round tube's OD; [side, r]: a square tube's side and corner radius, which
// makes the bore square, keys it against spinning in the collet, and adds a key rib on +X that keys the
// collet in its seat), grip (the cone's length), taper (half angle), tip_wall, slits, pitch (the union
// thread's), travel, band, nut_wall (outside the nut's thread root) and nut_end (its end wall).
function collet_spec(tube, grip = 12, taper = 10, tip_wall = 1.2, slits = 4, pitch = 2, travel = 3, band = 4, nut_wall = 2.5, nut_end = 2.5) =
    [tube, grip, taper, tip_wall, slits, pitch, travel, band, nut_wall, nut_end];
function collet_tube(s) = s[0];
function collet_grip(s) = s[1];
function collet_taper(s) = s[2];
function collet_pitch(s) = s[5];
function collet_travel(s) = s[6];
function collet_band(s) = s[7];
function collet_square(s) = is_list(s[0]);
// The tube's farthest reach from its axis, the cone's radius at the tip and the root, the band's, and
// the key rib's outer radius.
function collet_tube_r(s) = let(t = s[0]) is_list(t) ? (t[0] / 2 - t[1]) * sqrt(2) + t[1] : t / 2;
function collet_tip_r(s) = collet_tube_r(s) + FIT_PRESS + s[3];
function collet_root_r(s) = collet_tip_r(s) + s[1] * tan(s[2]);
function collet_band_r(s) = collet_root_r(s) - s[6] * tan(s[2]);
function collet_key_r(s) = collet_square(s) ? collet_root_r(s) + JOINT_KEY[1] : collet_root_r(s);
// The union thread: its root JOINT_MIN_WALL + 0.2 outside the seat (or its key slot), rounded up to
// 0.5; long enough to engage 3 pitches with the nut fully advanced, and its nut's outer radius.
function collet_thread_d(s) = 0.5 * ceil(4 * (collet_key_r(s) + FIT_SLIP + JOINT_MIN_WALL + 0.2 + thread_depth(s[5])));
function collet_thread_l(s) = 3 * s[5] + s[6];
function collet_nut_r(s) = collet_thread_d(s) / 2 + FIT_THREAD + s[8];
function collet_nut_z(s) = [-collet_thread_l(s) + s[6], s[7] + s[9]];
// The cone grown c, over z in [z0, z1], continued along its own taper past the tip and the root.
function collet_cone_r(s, z) = collet_root_r(s) + z * tan(s[2]);
module collet_cone(s, z0, c, z1 = 0)
    rotate_extrude() polygon([[0, z0], [collet_cone_r(s, z0) + c, z0], [collet_cone_r(s, z1) + c, z1], [0, z1]]);
module collet_bore_2d(s, c = FIT_PRESS) clamp_section_2d(collet_tube(s), c);

module collet_check(s) {
    assert(s[3] >= JOINT_MIN_WALL, str("the collet's tip wall is ", s[3]));
    assert(collet_band_r(s) - collet_tube_r(s) - FIT_RUN >= JOINT_MIN_WALL, "the collet's band leaves less than 1 for the nut to bear on");
    assert(s[8] - JOINT_FLUTE >= JOINT_MIN_WALL && s[9] >= JOINT_MIN_WALL, "the union nut's walls are under 1");
}

// The collet: the cone and the band, less the bore and the slits (at the square bore's corners, or
// evenly between the key and its opposite), which stop JOINT_MIN_WALL + 0.5 under the band's top.
module collet_sleeve(s) let(g = s[1], b = s[7], n = collet_square(s) ? 4 : s[4], a0 = collet_square(s) ? 45 : 180 / n) difference() {
    union() {
        collet_cone(s, -g, 0);
        joint_prism(-JOINT_LAP, b) circle(r = collet_band_r(s));
        if (collet_square(s)) translate([collet_tube_r(s) + FIT_PRESS + 0.5, -JOINT_KEY[0] / 2, -g]) cube([collet_key_r(s) - collet_tube_r(s) - FIT_PRESS - 0.5, JOINT_KEY[0], g]);
    }
    joint_prism(-g - JOINT_EPS, b + JOINT_EPS) collet_bore_2d(s);
    for (i = [0 : n - 1]) rotate(a0 + 360 * i / n) translate([0, -JOINT_SLIT / 2, -g - JOINT_EPS]) cube([collet_key_r(s) + 1, JOINT_SLIT, g + b - JOINT_MIN_WALL - 0.5 + JOINT_EPS]);
}

// The seat's cutter: the cone at FIT_SLIP down to the collet's tip less `travel`, the key's slot, and
// the tube's bore through the boss for `passage` below that.
module collet_seat_cut(s, passage = 10) let(z0 = -s[1] - s[6]) {
    collet_cone(s, z0, FIT_SLIP, JOINT_EPS);
    if (collet_square(s)) translate([0, -JOINT_KEY[0] / 2 - FIT_SLIP, z0]) cube([collet_key_r(s) + FIT_SLIP, JOINT_KEY[0] + 2 * FIT_SLIP, -z0 + JOINT_EPS]);
    joint_prism(z0 - passage, z0 + JOINT_LAP) collet_bore_2d(s);
}

// The union nut: its thread on the boss's, and its end wall, which passes the tube at FIT_RUN, on the
// band. Its outside is fluted for the fingers, each flute JOINT_FLUTE deep.
module collet_nut(s) let(z = collet_nut_z(s), r = collet_nut_r(s), n = 2 * ceil(r)) difference() {
    joint_prism(z[0], z[1]) difference() {
        circle(r = r);
        for (i = [0 : n - 1]) rotate(360 * i / n) translate([r + 1.2 - JOINT_FLUTE, 0]) circle(r = 1.2, $fn = 24);
    }
    thread_fit(collet_thread_d(s), s[5], s[7] - z[0], true, at = z[0]);
    joint_prism(s[7] - JOINT_LAP, z[1] + JOINT_EPS) circle(r = collet_tube_r(s) + FIT_RUN);
}

// part: "collet", "nut", "seat" (the boss's male thread, on z in [-collet_thread_l(), 0], to union into
// the mating part), "seat_cut" (to cut from it), or "seat_stub" (the boss on a disc, for a coupon).
module collet_union(tube, grip = 12, part = "collet", taper = 10, tip_wall = 1.2, slits = 4, pitch = 2, travel = 3, passage = 10)
    let(s = collet_spec(tube, grip, taper, tip_wall, slits, pitch, travel), l = collet_thread_l(s)) {
    collet_check(s);
    if (part == "collet") collet_sleeve(s);
    if (part == "nut") collet_nut(s);
    if (part == "seat") thread_fit(collet_thread_d(s), pitch, l, at = -l);
    if (part == "seat_cut") collet_seat_cut(s, passage);
    if (part == "seat_stub") difference() {
        union() {
            thread_fit(collet_thread_d(s), pitch, l, at = -l);
            joint_prism(-l - 3, -l + JOINT_LAP) circle(r = collet_nut_r(s));
        }
        collet_seat_cut(s, passage);
    }
}

// --- Hardware solids ----------------------------------------------------------------------------------
// Drawn for an assembly's clash check, each as the envelope its part's cutter was cut for, and each
// meeting that cutter line to line where the joint is made by contact:
//   - a screw's thread in a tapped pilot (tapped = true) at the pilot's diameter, as the pilot is drawn;
//   - an insert at its pilot's diameter, the plastic it displaces taken to flow round it;
//   - a nut in an axial crush-rib trap (ribbed = true) notched where the ribs bed into its flats.

module screw(size, l, head = "socket", tapped = false) let(d = tapped ? fastener_tap_d(size) : fastener_d(size)) {
    joint_prism(-l, head == "none" ? 0 : JOINT_LAP) circle(d = d);
    if (head != "none") joint_prism(0, fastener_head_h(size, head)) circle(d = fastener_head_d(size, head));
}
module nut(size, ribbed = false) joint_prism(0, fastener_nut_h(size)) difference() {
    joint_hex_2d(fastener_nut_af(size));
    circle(d = fastener_d(size));
    if (ribbed) joint_ribs_2d(size);
}
module washer(size) joint_prism(0, fastener_washer_h(size)) difference() {
    circle(d = fastener_washer_od(size));
    circle(d = fastener_washer_id(size));
}
module insert(size) joint_prism(-fastener_insert_l(size), 0) difference() {
    circle(d = fastener_insert_pilot(size));
    circle(d = fastener_d(size));
}
// The screw and nut bolted_joint() was cut for, in its frame: the head on its seat, the nut on the
// far side of `grip`. l is the screw's length; it must reach through the nut.
module bolted_joint_hardware(size, grip, l, head_cbore = 0, head = "socket", ribbed = true) {
    assert(l >= grip + fastener_nut_h(size), str("an ", size, " x ", l, " does not reach through its nut"));
    translate([0, 0, -head_cbore]) screw(size, l, head);
    translate([0, 0, -head_cbore - grip]) mirror([0, 0, 1]) nut(size, ribbed);
}
