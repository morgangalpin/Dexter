// Each joint's encoder code track: the one place its slit count, its slits' radial span, the band
// over which they open right through, the disk's rim and its thickness are written. The code disk (or,
// for J4, Diff Body B's rim) draws its slits from these values, and the joint's photointerrupter reader
// (800-Harness/photo_reader.scad) places its beams and its slot from the same values.
//
//     joint  part       slits  slit span           open band           rim r     thickness
//     J1     #100-002   200    44.475 +- 2.000     r 42.950 .. 46.000  47.150    1.600
//     J2     #300-002   180    45.000 +- 1.900     r 43.500 .. 46.500  47.500    1.600
//     J3     #410-003   157    34.500 +- 2.985     r 31.515 .. 37.485  38.111    1.500
//     J4     #730-002   115    26.650 +- 2.150     r 25.000 .. 28.574  29.4925   1.300
//     J5     #710-004   100    23.250 +- 2.250     r 21.500 .. 25.000  26.250    1.000
//
// The slit span is the cut's own [centre radius, radial length]. The open band is where light passes
// right through the track: J1's and J2's slits are cut in the upper layer only and open where the
// underside groove takes the lower layer away; J4's are bridged by ties over the last 0.25 to the
// mating face, which leave the read slit; J5's stand on the recess floor and open over the recess.
// J3's slits are drafted and open at their ends' radii at z 0.25 (the narrowest band, at the top
// face, is 0.076 inside that each side, which the reader's aperture margin covers).
//
// What stays with each part: the slits' width (or J3's bars and draft), the first slit's angle, and
// every other feature. Nothing here changes a slit: the values are those each part measured on its
// reference mesh.
//
// It uses no BOSL2 and draws nothing, so any file may include it.

//                joint  slits  [centre, length]   open band            rim r     thickness
ENCODER_TRACKS = [["J1", 200, [44.475, 4.000], [42.950, 46.000], 47.150,  1.600],
                  ["J2", 180, [45.000, 3.800], [43.500, 46.500], 47.500,  1.600],
                  ["J3", 157, [34.500, 5.970], [31.515, 37.485], 38.111,  1.500],
                  ["J4", 115, [26.650, 4.300], [25.000, 28.574], 29.4925, 1.300],
                  ["J5", 100, [23.250, 4.500], [21.500, 25.000], 26.250,  1.000]];

function encoder_track(j) = let(i = search([j], ENCODER_TRACKS)[0])
    assert(is_num(i), str("no encoder track for ", j)) ENCODER_TRACKS[i];
function track_slits(j)  = encoder_track(j)[1];
// The slits' radial span as [centre, length], and as [inner, outer] end radii.
function track_slit(j)   = encoder_track(j)[2];
function track_slit_ends(j) = let(s = track_slit(j)) [s[0] - s[1] / 2, s[0] + s[1] / 2];
function track_band(j)   = encoder_track(j)[3];
function track_rim_r(j)  = encoder_track(j)[4];
function track_t(j)      = encoder_track(j)[5];
// One slit pitch, in degrees.
function track_pitch(j)  = 360 / track_slits(j);
