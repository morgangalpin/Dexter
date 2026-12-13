// The standard photointerrupter reader that every joint's encoder is an instance of (CR-3A21). No part
// and no top-level geometry: it defines the reader's values, its cutters and its printed parts.
//
// A reader straddles its joint's code track with two beams parallel to the disk's axis, one per
// encoder channel. It has two sides:
//
//     A  the emitter jaw, integral in the HOST part (the part the disk turns against): a T-1 emitter
//        (C-704) seated behind each beam, and the hold-down screws' holes or nuts;
//     B  a printed part (#822 B is J2's): the detector jaw, a T-1 detector (C-705) behind each beam
//        under a slit aperture, and the TONGUE, which wraps outside the disk's rim and is the slot's
//        outer wall. Two M2 screws through the tongue hold B to A.
//
// A joint's reader is reader_spec(joint, host_t, ...): its disk's track (../encoder_tracks.scad), the
// host jaw's thickness and how the screws run. Everything else below is the standard, the same for
// every joint.
//
// FRAME (the reader's). The disk's axis is z; the host's slot face is z = 0, the host lies at z < 0 and
// B at z > 0; the reader's centreline is +x. The slot runs from z 0 to reader_slot_h(), the disk centred
// in it. A host places the frame with one transform (the Arm Body's flap: arm_body_outline.scad).
//
// THE STANDARD:
//
//     slot          the disk's thickness and READER_GAP each side; the tongue READER_RIM_GAP outside the
//                   disk's rim, READER_TONGUE wide
//     beams         on the track's open band's middle unless the joint says otherwise, +- beta / 2
//                   about the centreline, beta = k slit pitches, k = n + 1/4 or n + 3/4 (quadrature:
//                   the two channels a quarter of a pitch apart in phase), the smallest whose chord is
//                   READER_CHORD_MIN or more
//     emitter seat  from the slot face into the host: READER_T1_RECESS and the T-1 body's run at the
//                   press fit, the flange's counterbore with the flat that keys the package, and a lead
//                   exit of the counterbore's diameter on to the host's far face
//     detector seat from the slot face into B: the aperture, READER_APERTURE wide and deep, radial,
//                   inside the open band by READER_AP_MARGIN at each end and inside the body's bore;
//                   then the recess, the body's run and the flange's counterbore, which opens out
//                   through B's outer face
//     screws        M2, at the tongue's middle radius, one radially outside each beam. "into_cap": in
//                   from the host's far face, through the host and the tongue, into an M2 nut in a
//                   ribbed side-slot trap in B, its slot running out through B's outer edge; "into_host":
//                   in from B's outer face into a nut trapped in the host. Each is the shortest
//                   stocked length that reaches READER_THREAD_PAST pitches past its nut's far face
//     B's outline   the annular sector that holds the seats, the screws and their traps with
//                   JOINT_MIN_WALL round each, its edges rounded READER_ROUND
//
// The T-1 package's numbers (READER_T1) are the ones the Diff Cover's J5 reader drew first (its body's
// run, its flange, the counterbore round the flange and the flat that keys it, photo_shroud.scad); its
// body is photo_shroud.scad's T1_BODY_D, seated at the press fit. Bench-check them on the bought parts.
//
// WALLS. reader_walls() lists every wall the reader leaves; reader_check() asserts each against
// JOINT_MIN_WALL, quadrature, and the chord. A joint whose recorded exception leaves a thinner wall
// names it in the spec's walls_except, [[name, least], ...], and the check holds it to that instead.
//
// THE BOARD. The opto board C-703 each reader wires to, its LED plug and its mount are open
// (specs/009-Design-Completion.md, DC-23); nothing here draws them.

include <../joints.scad>          // the fastener library; it includes print_fit.scad
include <../encoder_tracks.scad>  // each joint's code track
include <photo_shroud.scad>       // T1_BODY_D, beam_bore()

// --- The standard ------------------------------------------------------------------------------------
READER_GAP       = FIT_RUN;            // the slot's gap each side of the disk, along its axis
READER_RIM_GAP   = 2 * FIT_RUN;        // the disk's rim to the tongue: the running gap and the disk's
                                       // radial play on its seat
READER_TONGUE    = 5.000;              // the tongue's width: an M2 clearance hole and a wall each side
READER_APERTURE  = [0.600, 0.800];     // the detector's slit: width, depth
READER_AP_MARGIN = 0.250;              // the slit's ends inside the track's open band
READER_CHORD_MIN = 6.000;              // the beams' least centre distance: the flange's counterbore and
                                       // two walls
READER_T1        = [4.100, 1.000, 4.000, 1.500];   // the T-1: body's run from the flange, flange
                                       // thickness, the counterbore round the flange, its flat's offset
READER_T1_RECESS = 0.300;              // the package's tip short of the slot face (emitter) or of the
                                       // aperture (detector), for its length's tolerance
READER_SCREW     = "M2";
READER_SCREW_LS  = [4, 5, 6, 8, 10, 12, 14, 16, 20, 25];   // the M2 socket-head lengths stocked
READER_THREAD_PAST = 1;                // the least whole threads a screw runs past its nut's far face
READER_NUT_FLOOR = 1.500;              // a trap's floor to the slot face (B) or the host's slot face
READER_ROUND     = 1.000;              // B's outline's corners

function reader_bore_d()  = fit_bore(T1_BODY_D, FIT_PRESS);
function reader_cbore_d() = READER_T1[2];   // the flange's counterbore, and the lead exit behind it
function reader_flat()    = READER_T1[3] + FIT_PRESS;

// --- The spec ----------------------------------------------------------------------------------------
// joint     the track's name in ../encoder_tracks.scad
// host_t    the host jaw's thickness behind the slot face, where the emitters' leads come out
// hold      "into_cap" or "into_host" (see THE STANDARD)
// r, k      the beams' radius and their spacing in slit pitches, when the joint does not take the
//           standard's (the open band's middle, the smallest quadrature k with the least chord)
// walls_except  [[wall name, the least it may be], ...]: the joint's recorded exceptions
function reader_spec(joint, host_t, hold = "into_cap", r = undef, k = undef, walls_except = []) =
    let(n = track_slits(joint), band = track_band(joint),
        rb = is_undef(r) ? (band[0] + band[1]) / 2 : r)
    [["joint", joint], ["slits", n], ["r", rb], ["k", is_undef(k) ? reader_k_auto(n, rb) : k],
     ["host_t", host_t], ["hold", hold], ["walls_except", walls_except]];
function reader_get(s, key) = let(i = search([key], s)[0])
    assert(is_num(i), str("a reader spec has no ", key)) s[i][1];

// The smallest quadrature k (n + 1/4 or n + 3/4) whose chord on radius r is READER_CHORD_MIN or more.
function reader_k_auto(n, r) = let(ks = [for (i = [0 : 400]) 0.25 + i / 2],
    ok = [for (k = ks) if (2 * r * sin(k * 180 / n) >= READER_CHORD_MIN) k]) ok[0];

// --- What the spec gives -----------------------------------------------------------------------------
function reader_joint(s)  = reader_get(s, "joint");
function reader_r(s)      = reader_get(s, "r");
function reader_k(s)      = reader_get(s, "k");
function reader_pitch(s)  = 360 / reader_get(s, "slits");
function reader_beta(s)   = reader_k(s) * reader_pitch(s);
function reader_angles(s) = [-reader_beta(s) / 2, reader_beta(s) / 2];
function reader_chord(s)  = 2 * reader_r(s) * sin(reader_beta(s) / 2);
// The phase between the channels, in electrical degrees: 90 or 270 in quadrature.
function reader_phase(s)  = 360 * (reader_k(s) - floor(reader_k(s)));
function reader_slot_h(s) = track_t(reader_joint(s)) + 2 * READER_GAP;
function reader_disk_z(s) = reader_slot_h(s) / 2;
function reader_tongue_r(s) = let(r0 = track_rim_r(reader_joint(s)) + READER_RIM_GAP) [r0, r0 + READER_TONGUE];
function reader_screw_r(s) = let(t = reader_tongue_r(s)) (t[0] + t[1]) / 2;
function reader_pol(r, a) = r * [cos(a), sin(a)];
function reader_beams(s)  = [for (a = reader_angles(s)) reader_pol(reader_r(s), a)];
function reader_screws(s) = [for (a = reader_angles(s)) reader_pol(reader_screw_r(s), a)];
// The detector seat's depths from the slot face: the aperture's floor, the bore's, the counterbore's.
function reader_detector_z() = let(a = READER_APERTURE[1], b = a + READER_T1_RECESS + READER_T1[0])
    [a, b, b + READER_T1[1]];
function reader_emitter_z() = let(b = READER_T1_RECESS + READER_T1[0]) [b, b + READER_T1[1]];
// B's thickness over the slot: its detector seat, the counterbore opening out through its outer face.
function reader_b_t(s)    = reader_detector_z()[2];
// The aperture's radial span: inside the open band by the margin, and inside the body's bore.
function reader_aperture(s) = let(b = track_band(reader_joint(s)), r = reader_r(s), h = reader_bore_d() / 2)
    [max(r - h, b[0] + READER_AP_MARGIN), min(r + h, b[1] - READER_AP_MARGIN)];
// B's outline: its inner and outer radius, and its half-angle, which holds each beam's counterbore
// and each screw's trap (or hole) with a wall beyond them.
function reader_b_r(s) = [reader_r(s) - READER_T1[2] / 2 - JOINT_MIN_WALL, reader_tongue_r(s)[1]];
function reader_screw_reach(s) = reader_get(s, "hold") == "into_cap"
    ? nut_trap_af(READER_SCREW) / 2 : fastener_head_d(READER_SCREW) / 2 + FIT_SLIP;
function reader_b_half(s) = reader_beta(s) / 2 + max(
    asin((READER_T1[2] / 2 + JOINT_MIN_WALL) / reader_r(s)),
    asin((reader_screw_reach(s) + JOINT_MIN_WALL) / reader_screw_r(s)));
// The screw: [size, length], the shortest stocked length that runs READER_THREAD_PAST pitches past its
// nut's far face: the clamped stack under its head, the nut, and that thread.
function reader_screw_need(s) = let(n = fastener_nut_h(READER_SCREW) + READER_THREAD_PAST * fastener_pitch(READER_SCREW))
    reader_get(s, "hold") == "into_cap"
        ? reader_get(s, "host_t") + reader_slot_h(s) + READER_NUT_FLOOR + n
        : reader_b_t(s) + reader_slot_h(s) + READER_NUT_FLOOR + n;
function reader_screw(s) = let(need = reader_screw_need(s), ls = [for (l = READER_SCREW_LS) if (l >= need - 1e-9) l])
    [READER_SCREW, ls[0]];
// The nut's bearing face: in B (into_cap) its z over the slot face; in the host (into_host) its depth.
function reader_nut_z(s) = reader_get(s, "hold") == "into_cap"
    ? reader_slot_h(s) + READER_NUT_FLOOR : -READER_NUT_FLOOR;

// --- Walls -------------------------------------------------------------------------------------------
// [[name, wall], ...], every wall the standard leaves; reader_check() holds each to JOINT_MIN_WALL.
function reader_walls(s) = let(
    rb = reader_r(s), cb = READER_T1[2] / 2, tr = reader_tongue_r(s), rs = reader_screw_r(s),
    hr = fastener_clear_d(READER_SCREW) / 2, trap = joint_hex_r(nut_trap_af(READER_SCREW)),
    br = reader_b_r(s), nz = reader_nut_z(s), d = nut_trap_depth(READER_SCREW), into_cap = reader_get(s, "hold") == "into_cap")
    concat(
    [["between the beams' counterbores", reader_chord(s) - 2 * cb],
     ["a counterbore to B's inner face", rb - cb - br[0]],
     ["a screw's hole to the tongue's inner face", rs - hr - tr[0]],
     ["a screw's hole to the tongue's outer face", tr[1] - rs - hr],
     ["a screw to its beam's counterbore", rs - rb - hr - cb]],
    into_cap
        ? [["a trap to its beam's counterbore", rs - rb - trap - cb],
           ["a trap's floor to the slot face", READER_NUT_FLOOR],
           ["a trap's roof to B's outer face", reader_slot_h(s) + reader_b_t(s) - nz - d]]
        : [["a trap's roof to the host's slot face", READER_NUT_FLOOR]]);
// The least a wall may be: JOINT_MIN_WALL, or the joint's recorded exception.
function reader_wall_floor(s, name) = let(e = [for (w = reader_get(s, "walls_except")) if (w[0] == name) w[1]])
    len(e) > 0 ? e[0] : JOINT_MIN_WALL;

module reader_check(s) {
    k4 = 4 * reader_k(s);
    assert(abs(k4 - round(k4)) < 1e-9 && round(k4) % 2 == 1,
        str(reader_joint(s), "'s beams are ", reader_k(s), " slit pitches apart: not in quadrature"));
    assert(reader_chord(s) >= READER_CHORD_MIN - 1e-9,
        str(reader_joint(s), "'s beams are ", reader_chord(s), " apart, under ", READER_CHORD_MIN));
    ap = reader_aperture(s);
    assert(ap[1] - ap[0] >= 1.0, str(reader_joint(s), "'s aperture is ", ap[1] - ap[0], " long"));
    assert(reader_get(s, "host_t") >= reader_emitter_z()[1], str(reader_joint(s), "'s host is too thin for the emitter"));
    for (w = reader_walls(s)) assert(w[1] >= reader_wall_floor(s, w[0]) - 1e-9,
        str(reader_joint(s), "'s reader: ", w[0], " is ", w[1]));
}

// --- Cutters and parts, in the reader's frame --------------------------------------------------------
// Each seat in its beam's frame: the beam's axis on z, local +x radially out, z = 0 on the slot face
// and +z into the jaw. The flange's flat faces radially out.
module reader_seat(kind, far, lap = JOINT_LAP) let(db = reader_bore_d(), cb = READER_T1[2], f = reader_flat())
    if (kind == "emitter") let(z = reader_emitter_z())
        beam_bore([[-JOINT_EPS, z[0], "round", db], [z[0], z[1], "flat", cb, f], [z[1], far, "round", cb]], lap = lap);
    else let(z = reader_detector_z())
        beam_bore([[z[0], z[1], "round", db], [z[1], far, "flat", cb, f]], lap = lap);

// The detector's aperture in its beam's frame: the radial slit over [r0, r1] about the beam's radius
// rb, inside the body's bore.
module reader_aperture_cut(r0, r1, rb) translate([0, 0, -JOINT_EPS])
    linear_extrude(READER_APERTURE[1] + JOINT_EPS + JOINT_LAP) intersection() {
        circle(d = reader_bore_d(), $fn = 96);
        translate([r0 - rb, -READER_APERTURE[0] / 2]) square([r1 - r0, READER_APERTURE[0]]);
    }

// Children placed on each beam (or screw), turned so local +x runs radially out.
module reader_at_beams(s)  for (a = reader_angles(s)) rotate(a) translate([reader_r(s), 0, 0]) children();
module reader_at_screws(s) for (a = reader_angles(s)) rotate(a) translate([reader_screw_r(s), 0, 0]) children();

// What the host loses (its A side): the emitter seats, and the screws' holes (into_cap) or their nuts'
// traps (into_host), the trap's slot running radially out `slot` past the screw.
module reader_host_cut(s, slot = 10) let(t = reader_get(s, "host_t")) {
    reader_at_beams(s) mirror([0, 0, 1]) reader_seat("emitter", t + 1, $fn = 96);
    if (reader_get(s, "hold") == "into_cap")
        reader_at_screws(s) translate([0, 0, -t - 1]) cylinder(d = fastener_clear_d(READER_SCREW), h = t + 1 + JOINT_EPS, $fn = 48);
    else reader_at_screws(s) {
        translate([0, 0, reader_nut_z(s)]) nut_trap(READER_SCREW, side_slot = slot);
        l = reader_screw(s)[1] - reader_b_t(s) - reader_slot_h(s);
        translate([0, 0, -l - 1]) cylinder(d = fastener_clear_d(READER_SCREW), h = l + 1 + JOINT_EPS, $fn = 48);
    }
}

// An annular sector about the axis, r0 .. r1 and +-h degrees, its corners rounded READER_ROUND.
module reader_sector_2d(r0, r1, h) offset(r = READER_ROUND) offset(delta = -READER_ROUND)
    polygon(concat([for (i = [0 : 48]) reader_pol(r1, -h + 2 * h * i / 48)],
                   [for (i = [48 : -1 : 0]) reader_pol(r0, -h + 2 * h * i / 48)]));

// B, the printed part: the detector jaw over the slot and the tongue round the disk's rim.
module reader_b(s) let(S = reader_slot_h(s), T = reader_b_t(s), br = reader_b_r(s), h = reader_b_half(s),
                     ap = reader_aperture(s), into_cap = reader_get(s, "hold") == "into_cap") {
    reader_check(s);
    difference() {
        union() {
            translate([0, 0, S]) linear_extrude(T) reader_sector_2d(br[0], br[1], h);
            linear_extrude(S + JOINT_LAP) reader_sector_2d(reader_tongue_r(s)[0], br[1], h);
        }
        reader_at_beams(s) translate([0, 0, S]) {
            reader_aperture_cut(ap[0], ap[1], reader_r(s));
            reader_seat("detector", T + 1, $fn = 96);
        }
        reader_at_screws(s) {
            translate([0, 0, -1]) cylinder(d = fastener_clear_d(READER_SCREW), h = S + T + 2, $fn = 48);
            if (into_cap) translate([0, 0, reader_nut_z(s)]) mirror([0, 0, 1])
                nut_trap(READER_SCREW, side_slot = br[1] - reader_screw_r(s) + 1);
        }
    }
}

// The screws and nuts as they sit, for an assembly's clash check.
module reader_screws_hw(s) let(l = reader_screw(s)[1], into_cap = reader_get(s, "hold") == "into_cap")
    reader_at_screws(s)
        if (into_cap) translate([0, 0, -reader_get(s, "host_t")]) mirror([0, 0, 1]) screw(READER_SCREW, l, $fn = 24);
        else translate([0, 0, reader_slot_h(s) + reader_b_t(s)]) screw(READER_SCREW, l, $fn = 24);
module reader_nuts_hw(s) reader_at_screws(s)
    if (reader_get(s, "hold") == "into_cap") translate([0, 0, reader_nut_z(s)]) nut(READER_SCREW);
    else translate([0, 0, reader_nut_z(s)]) mirror([0, 0, 1]) nut(READER_SCREW);

// The disk's envelope in the reader's frame, centred in the slot, for checks and renders: its rim, a
// ring of the track's open band, and its thickness.
module reader_disk_ghost(s, r_in = 0) let(j = reader_joint(s), t = track_t(j))
    translate([0, 0, reader_disk_z(s) - t / 2]) linear_extrude(t) difference() {
        circle(r = track_rim_r(j), $fn = 360);
        if (r_in > 0) circle(r = r_in, $fn = 360);
    }

