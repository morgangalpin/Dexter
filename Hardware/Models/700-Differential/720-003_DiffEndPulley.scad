// #720-003 Diff End Pulley — parametric source (DC-2).
// GT2 input pulley on the CF rod, 6 mm from the tip (008.6): 40T and epoxied
// in "previous", 80T (DC-12) and pinned to the rod by set screws in "revised"
// (see THE ROD JOINT below).
//
// "revised" keeps every measured axial station and the whole hub, and moves
// only the rim out: the flanges and the root band stand the same height over
// the new tooth ring as they did over the old one, and the web between hub and
// rim fills solid. The tooth band is the GT2 standard ring from
// gt2_pulley.scad rather than the measured 40T sector, which fits no other
// count. Everything below about the reference describes "previous".
//
// Authored in the reference mesh's own coordinates (z 17.500 .. 27.750), so
// every number below is a measurement rather than a derived offset and the
// part can be compared to 720-003_DiffEndPulley.stl without alignment.
// Z0 carries that origin for the assembly, which wants the part based at 0.
//
// Built the way the reference was built, and in this order:
//   1. revolve the measured meridional profile           -> the turned body
//   2. extrude one measured tooth sector, 40 copies      -> the GT2 band
//   3. cut the bore, the glue lobes, and the web slots   -> the through work
//
// The tooth band is a straight prism, not a loft: the tooth section measured
// at z = 23.5 is identical at every height between the flanges, so one
// extrusion reproduces it exactly. That is the difference between this part
// and 710-002, whose crown is conical and had to be lofted.
//
// Measured with scadmesh (slice --full outline analysis, profile, segment).
// Unlike 710-001/710-002 this reference is a single merged solid, so both
// directions of `dist` are meaningful against it.
//
// Verification, and what the section checks can and cannot show. Because the
// part is authored in the reference frame, a station quoted at it is a
// reference-frame z: the tooth section measured above at z = 23.5 is the
// part-local 6.000 plus Z0. `teeth --band 11.5,12.7 --slice-at 23.5` finds the
// 40 GT2 peaks on this render and on the reference; a station of 6.000 sections
// empty space 11.5 mm below the part and finds none on either mesh. One caution
// on the station: OpenSCAD's ASCII STL carries six significant digits, about
// 1e-4 mm at this radius, which is coarse enough that the section of the fine
// tooth polyline fails to close at some heights and reports no peaks at all.
// Exported as binary the count is 40 at every station between the flanges, and
// z = 23.5 reads 40 either way.
//
// `compare` cannot reach its 0.001 mm default tolerance here, and no change to
// this geometry would let it. Its radial checks match a histogram run of the
// reference's vertex radii against the nearest candidate vertex radius, and at
// the default 0.05 mm bin the whole tooth flank merges into one run whose mean,
// Ø23.677, is not a feature and carries no vertex on either mesh: the reference
// compared with itself fails that check by 0.044 mm, against this render's
// 0.038 mm. What the surfaces agree to is 0.0008 mm mean and 0.0056 mm at the
// 99th percentile, worst 0.030 mm at the glue-lobe edge (`dist`), and the
// section at z = 23.5 reproduces the reference's root Ø23.395, tip Ø24.968 and
// area 456.929 mm2 to within 0.0003 mm2.

include <diff_params.scad>

/* [Layer] */
// What to draw: the part, or the band's 2D section for the outline gate in render.json
layer = "part"; // [part, band]

/* [Hidden] */
Z0 = 17.500;    // reference-frame z of the part's bottom face
Z1 = 27.750;    // reference-frame z of the top face

// Meridional outline, measured (scadmesh profile --simplify 0.005, 23 of 85
// points, area within 0.04% of the section). Revolving this reproduces the
// boss roundover, the web fillet and both flanges exactly; no radius or
// tangency is inferred. The belt band sits at the tooth ROOT radius here —
// the teeth are added on top of it in step 2.
BODY_PROFILE = [
    [ 4.000, 17.500],   // Ø8 bore, bottom
    [ 3.994, 27.750],   // Ø8 bore, top
    [13.000, 27.750],   // top face, Ø26 flange
    [12.994, 27.250],   // top flange underside
    [11.701, 27.250],   // step in to the tooth root
    [11.699, 26.899],
    [11.701, 19.750],   // root band, 7.5 mm of belt engagement
    [12.994, 19.750],   // bottom flange, top face
    [12.994, 19.000],   // bottom flange, Ø26 rim
    [10.000, 19.000],   // flange underside, in to Ø20
    [ 9.860, 18.812],   // web fillet down to the boss shoulder
    [ 9.695, 18.672],
    [ 9.504, 18.571],
    [ 9.296, 18.513],
    [ 9.134, 18.500],
    [ 5.000, 18.500],   // boss shoulder, Ø10
    [ 5.000, 18.000],
    [ 4.983, 17.871],   // boss roundover, R0.5 about (4.500, 18.000)
    [ 4.933, 17.750],
    [ 4.854, 17.646],
    [ 4.750, 17.567],
    [ 4.629, 17.517],
    [ 4.494, 17.500],
];

// The three glue lobes are cut by a 45-degree cone on the axis, exactly as
// 710-002's teeth are. The cone crosses the Ø8 bore wall at z = 18.984, which
// is where the lobes appear, and reaches their full r = 5.000 at z = 19.984 —
// a ring the mesh records as a face. Measured lobe radius tracks it within
// 0.027 mm over the lead-in.
LOBE_APEX_Z  = 14.984;
BELT_Z       = [19.750, 27.250];   // tooth band, between the flanges
TOOTH_PITCH  = 360 / PULLEY_TEETH; // 9.000 deg at 40T, confirmed on the mesh

// The rim, moved out to the configured tooth count. RIM_R0 splits the profile:
// everything at or beyond it is rim (root band and flanges) and moves by
// RIM_SHIFT, the growth of the tip radius over the measured 40T's; the hub
// inside it stays. The root band stops ROOT_CLEAR short of the grooves so its
// cylinder never lies on their bottoms — the teeth disc is solid below them,
// so the band's own surface is buried either way.
RIM_R0     = 11.69;
RIM_SHIFT  = (PULLEY_TIP_D - BAND_TIP_D) / 2;
ROOT_CLEAR = 0.1;
FLANGE_R0  = 12.5;     // above the root band, below the flanges

function rim_shift(p) =
    RIM_SHIFT == 0 || p.x < RIM_R0 ? p
    : [p.x + RIM_SHIFT - (p.x < FLANGE_R0 ? ROOT_CLEAR : 0), p.y];

PROFILE = [for (p = BODY_PROFILE) rim_shift(p)];

// THE ROD JOINT ("revised", 004.1 row 26; diff_params.scad, ROD PINS). No
// epoxy. The hub grows HUB_H up from the top face, a Ø10.4 body chamfered to a
// tip on the rear MR128's inner ring alone, as the Diff Gear Axle's boss is on
// the front one. The rod's pinned axle holds the front MR128, and the #720-007
// collar under this part's bottom face pulls the hub onto the rear one. HUB_H
// is the span from this top face to the rear MR128's face as diff_assembly.scad
// places both, and that file asserts it.
//
// The rod's torque goes into three rod pins at ROD_PIN_PULLEY_Z, their traps
// open to the bottom face, which in "revised" is filled flat out to the
// shoulder's edge (FLAT_R) for the collar to seat on. The collar's two V-dogs
// seat in V-notches cut there (diff_params.scad, ROD_DOG_*). The glue lobes and
// the Ø4 web slots go, and three WINDOWs, one outboard of each pin, run right
// through the web: an L-key's short arm lies radial in one, its tip in the
// screw's socket, and its long arm comes out through the bottom face. The
// window's outer end stands WINDOW_RIM_WALL inside the belt's root, the wall
// the belt's pressure bends across the window's width.
HUB_H       = config == "previous" ? 0 : 5.6879;
HUB_BODY_R  = 5.200;
HUB_TIP_R   = inner_shoulder_d(BRG_MR128) / 2;
Z_TOP       = Z1 + HUB_H;   // the hub's tip in "revised"; Z1 in "previous"
ROD_R       = fit_bore(CF_ROD_D, PRESS) / 2;
SHOULDER    = BODY_PROFILE[14];   // the boss shoulder's edge, where the web fillet starts
FLAT_R      = SHOULDER.x;
assert(SHOULDER == [9.134, 18.500], "the profile's shoulder point has moved");
WINDOW_W    = 7.0;
WINDOW_R0   = 8.6;
WINDOW_RIM_WALL = 1.9;
WINDOW_R1   = PULLEY_ROOT_D / 2 - WINDOW_RIM_WALL;
PIN_Z       = Z0 + ROD_PIN_PULLEY_Z;
// The walls round each pin: its nut's backing wall beside the screw's slot,
// out to the window's round end; and the trap's closed end under the top face.
function pin_backing_wall() = let(c = WINDOW_R0 + WINDOW_W / 2, y = fastener_clear_d(ROD_PIN_SIZE) / 2)
    c - sqrt(pow(WINDOW_W / 2, 2) - y * y) - ROD_R - screw_nut_slot_nut_x(ROD_PIN_SIZE);
function pin_top_wall() = Z1 - PIN_Z - screw_nut_slot_top(ROD_PIN_SIZE);
if (config != "previous") {
    assert(pin_backing_wall() >= JOINT_MIN_WALL, str("the rod pin's nut is backed by ", pin_backing_wall()));
    assert(pin_top_wall() >= JOINT_MIN_WALL, str("the rod pin's trap leaves ", pin_top_wall(), " under the top face"));
    assert(WINDOW_R0 < ROD_R + screw_nut_slot_end(ROD_PIN_SIZE, ROD_PIN_L), "the pulley's window does not open onto the screw's slot");
    for (a = ROD_DOG_ANG, b = ROD_PIN_PULLEY_ANG) assert(abs(((a - b) % 360 + 540) % 360 - 180) >= 45,
        str("the collar's notch at ", a, " deg runs into the pin at ", b));
}
echo(pulley_pin_walls = [JOINT_MIN_WALL, pin_backing_wall(), pin_top_wall(), WINDOW_RIM_WALL]);
HUB_PROFILE = [
    [ROD_R, Z1 - epsilon],
    [HUB_BODY_R, Z1 - epsilon],
    [HUB_BODY_R, Z_TOP - (HUB_BODY_R - HUB_TIP_R)],
    [HUB_TIP_R, Z_TOP],
    [ROD_R, Z_TOP],
];

// The part's extent in the reference frame, for the assembly.
function end_pulley_box_ref() =
    let (r = max([for (p = PROFILE) p.x])) [[-r, -r, Z0], [r, r, Z_TOP]];

// one 9.000 deg pitch sector, measured at z = 23.5; spans 9.046 deg so copies overlap
TOOTH_SECTOR = [
    [11.5591, 1.796],
    [11.5585, 1.7986],
    [11.5576, 1.8053],
    [11.546, 1.954],
    [11.546, 1.9573],
    [11.5469, 1.9634],
    [11.5741, 2.1101],
    [11.5751, 2.1138],
    [11.5772, 2.1189],
    [11.6415, 2.2536],
    [11.6437, 2.2574],
    [11.6467, 2.2614],
    [11.7436, 2.3748],
    [11.7471, 2.3783],
    [11.7506, 2.3811],
    [11.8736, 2.4656],
    [11.8783, 2.4684],
    [11.8819, 2.47],
    [11.9361, 2.4941],
    [11.9535, 2.5011],
    [11.9546, 2.5016],
    [11.9572, 2.5028],
    [11.9607, 2.5047],
    [12.0229, 2.5359],
    [12.0509, 2.5516],
    [12.0772, 2.5701],
    [12.1036, 2.5885],
    [12.1267, 2.6093],
    [12.1283, 2.6107],
    [12.1359, 2.621],
    [12.1637, 2.6587],
    [12.165, 2.6622],
    [12.1697, 2.6739],
    [12.1766, 2.6904],
    [12.1855, 2.7143],
    [12.1702, 2.781],
    [12.155, 2.8477],
    [12.139, 2.9143],
    [12.123, 2.9809],
    [12.1063, 3.0473],
    [12.0896, 3.1137],
    [12.0675, 3.1357],
    [12.0661, 3.1371],
    [12.0554, 3.1441],
    [12.0162, 3.1698],
    [12.0126, 3.171],
    [12.0006, 3.175],
    [11.9838, 3.181],
    [11.9595, 3.1885],
    [11.941, 3.1918],
    [11.9398, 3.192],
    [11.937, 3.1923],
    [11.933, 3.1925],
    [11.8637, 3.1988],
    [11.8316, 3.2001],
    [11.7995, 3.1984],
    [11.7674, 3.1966],
    [11.6922, 3.198],
    [11.6822, 3.1988],
    [11.6084, 3.2008],
    [11.5975, 3.204],
    [11.4558, 3.2461],
    [11.4461, 3.252],
    [11.3201, 3.3293],
    [11.3146, 3.3348],
    [11.3123, 3.3375],
    [11.2107, 3.4448],
    [11.207, 3.451],
    [11.1359, 3.5821],
    [11.1348, 3.5846],
    [11.1329, 3.5911],
];

WEB_SLOT = [
    [-0.1882, 9.9909],
    [-0.1641, 9.9927],
    [-0.0647, 9.9978],
    [0, 10],
    [0.3177, 9.9896],
    [0.654, 9.9786],
    [0.9703, 9.9474],
    [1.3053, 9.9144],
    [1.6189, 9.8627],
    [1.9509, 9.8079],
    [2.2787, 9.7314],
    [2.5882, 9.6593],
    [2.8923, 9.567],
    [3.2144, 9.4693],
    [3.5119, 9.3573],
    [3.8268, 9.2388],
    [4.1163, 9.1076],
    [4.4229, 8.9687],
    [4.7032, 8.8189],
    [5, 8.6603],
    [5.2699, 8.4924],
    [5.5557, 8.3147],
    [5.8141, 8.1296],
    [6.0876, 7.9335],
    [6.3333, 7.7319],
    [6.5935, 7.5184],
    [6.8254, 7.3011],
    [7.0711, 7.0711],
    [7.2883, 6.8391],
    [7.5184, 6.5935],
    [7.72, 6.3478],
    [7.9335, 6.0876],
    [8.1187, 5.8293],
    [8.3147, 5.5557],
    [8.4825, 5.2858],
    [8.6603, 5],
    [8.7051, 4.9175],
    [8.7156, 4.8957],
    [8.8241, 4.6361],
    [8.8313, 4.6129],
    [8.8989, 4.3398],
    [8.9025, 4.3158],
    [8.9276, 4.0356],
    [8.9276, 4.0114],
    [8.9098, 3.7319],
    [8.9062, 3.7079],
    [8.8454, 3.4318],
    [8.8383, 3.4087],
    [8.7364, 3.1464],
    [8.7259, 3.1245],
    [8.5852, 2.8809],
    [8.5716, 2.8608],
    [8.3954, 2.6415],
    [8.3789, 2.6237],
    [8.1712, 2.4339],
    [8.1523, 2.4187],
    [7.9181, 2.2628],
    [7.8971, 2.2507],
    [7.6418, 2.1323],
    [7.6193, 2.1235],
    [7.3489, 2.0454],
    [7.3253, 2.04],
    [7.0462, 2.0042],
    [7.022, 2.0024],
    [6.7408, 2.0096],
    [6.7166, 2.0114],
    [6.4397, 2.0614],
    [6.4161, 2.0668],
    [6.1501, 2.1585],
    [6.1275, 2.1674],
    [5.8786, 2.2986],
    [5.8576, 2.3108],
    [5.6317, 2.4785],
    [5.6128, 2.4936],
    [5.4151, 2.6938],
    [5.3986, 2.7116],
    [5.2338, 2.9396],
    [5.2201, 2.9597],
    [5.1962, 3],
    [5.0669, 3.2028],
    [4.9149, 3.4415],
    [4.7427, 3.6659],
    [4.5963, 3.8567],
    [4.4051, 4.0653],
    [4.2426, 4.2426],
    [4.0653, 4.4051],
    [3.8567, 4.5963],
    [3.6659, 4.7427],
    [3.4415, 4.9149],
    [3.2386, 5.0441],
    [3, 5.1962],
    [2.7867, 5.3072],
    [2.5357, 5.4378],
    [2.3135, 5.5299],
    [2.0521, 5.6382],
    [1.8228, 5.7105],
    [1.5529, 5.7956],
    [1.3181, 5.8476],
    [1.0419, 5.9088],
    [0.8035, 5.9402],
    [0.5229, 5.9772],
    [0.2827, 5.9877],
    [0, 6],
    [-0.2573, 6.0181],
    [-0.2815, 6.0199],
    [-0.5563, 6.0805],
    [-0.5799, 6.0859],
    [-0.8422, 6.1878],
    [-0.8647, 6.1966],
    [-0.8857, 6.2087],
    [-1.1294, 6.3494],
    [-1.1484, 6.3645],
    [-1.3677, 6.5408],
    [-1.3842, 6.5585],
    [-1.5741, 6.7662],
    [-1.5877, 6.7862],
    [-1.7437, 7.0204],
    [-1.7542, 7.0422],
    [-1.8725, 7.2975],
    [-1.8797, 7.3207],
    [-1.9577, 7.591],
    [-1.9613, 7.615],
    [-1.9971, 7.894],
    [-1.9971, 7.9183],
    [-1.99, 8.1996],
    [-1.9864, 8.2235],
    [-1.9363, 8.5004],
    [-1.9292, 8.5236],
    [-1.8375, 8.7896],
    [-1.8269, 8.8114],
    [-1.6957, 9.0603],
    [-1.682, 9.0803],
    [-1.5143, 9.3062],
    [-1.4978, 9.324],
    [-1.2976, 9.5217],
    [-1.2787, 9.5368],
    [-1.0506, 9.7016],
    [-1.0296, 9.7137],
    [-0.7791, 9.8418],
    [-0.7565, 9.8506],
    [-0.4894, 9.939],
    [-0.4657, 9.9444],
];

BORE_LOBED = [
    [-4.6036, -0.489],
    [-4.5282, -0.4963],
    [-4.5141, -0.4981],
    [-4.5, -0.5],
    [-4.4918, -0.5],
    [-4.3875, -0.5],
    [-4.3755, -0.5009],
    [-4.3613, -0.502],
    [-4.2911, -0.5097],
    [-4.2429, -0.5236],
    [-4.179, -0.5456],
    [-4.1328, -0.5735],
    [-4.0775, -0.6077],
    [-4.0344, -0.6499],
    [-3.9932, -0.6927],
    [-3.9694, -0.727],
    [-3.9407, -0.779],
    [-3.9224, -0.8165],
    [-3.91, -0.8563],
    [-3.905, -0.8726],
    [-3.9, -0.8889],
    [-3.8807, -0.9572],
    [-3.7906, -1.2772],
    [-3.6841, -1.5446],
    [-3.6303, -1.6796],
    [-3.4955, -1.9338],
    [-3.4274, -2.0622],
    [-3.2659, -2.3004],
    [-3.1844, -2.4207],
    [-2.998, -2.6401],
    [-2.904, -2.7508],
    [-2.695, -2.9487],
    [-2.5895, -3.0486],
    [-2.3604, -3.2228],
    [-2.2447, -3.3108],
    [-1.9981, -3.4591],
    [-1.8736, -3.534],
    [-1.6124, -3.6549],
    [-1.4806, -3.7159],
    [-1.2078, -3.8078],
    [-1.0701, -3.8542],
    [-0.789, -3.9161],
    [-0.6471, -3.9473],
    [-0.361, -3.9784],
    [-0.2166, -3.9941],
    [0.0713, -3.9941],
    [0.2166, -3.9941],
    [0.5027, -3.963],
    [0.6471, -3.9473],
    [0.9282, -3.8854],
    [1.0701, -3.8542],
    [1.1608, -3.8276],
    [1.1802, -3.8219],
    [1.1945, -3.8187],
    [1.2088, -3.8154],
    [1.2542, -3.8051],
    [1.3006, -3.8019],
    [1.3519, -3.8009],
    [1.3982, -3.8048],
    [1.448, -3.8171],
    [1.5127, -3.8352],
    [1.5759, -3.8691],
    [1.6162, -3.8914],
    [1.6721, -3.94],
    [1.7028, -3.9695],
    [1.7483, -4.0314],
    [1.755, -4.0412],
    [1.7607, -4.0497],
    [1.8129, -4.14],
    [1.817, -4.1471],
    [1.8706, -4.2219],
    [1.8783, -4.2313],
    [1.9378, -4.2869],
    [1.9543, -4.2996],
    [2.0251, -4.3435],
    [2.0408, -4.3501],
    [2.1206, -4.3801],
    [2.2097, -4.3948],
    [2.2199, -4.3961],
    [2.3113, -4.3931],
    [2.3191, -4.3921],
    [2.4092, -4.371],
    [2.4529, -4.3538],
    [2.4583, -4.3515],
    [2.5, -4.3301],
    [2.5394, -4.3047],
    [2.5441, -4.3011],
    [2.5808, -4.2719],
    [2.6441, -4.2045],
    [2.6489, -4.1982],
    [2.6972, -4.1205],
    [2.7012, -4.111],
    [2.733, -4.0265],
    [2.7468, -3.9424],
    [2.7491, -3.9256],
    [2.7464, -3.8423],
    [2.7437, -3.8216],
    [2.7253, -3.7423],
    [2.6939, -3.6734],
    [2.6885, -3.6603],
    [2.683, -3.6471],
    [2.6789, -3.64],
    [2.6268, -3.5497],
    [2.6216, -3.5389],
    [2.6154, -3.526],
    [2.587, -3.4614],
    [2.5749, -3.4127],
    [2.562, -3.3463],
    [2.563, -3.2924],
    [2.565, -3.2274],
    [2.5801, -3.169],
    [2.5965, -3.1119],
    [2.6143, -3.0741],
    [2.645, -3.0232],
    [2.6683, -2.9886],
    [2.6966, -2.958],
    [2.7082, -2.9455],
    [2.7198, -2.933],
    [2.7522, -2.901],
    [2.904, -2.7508],
    [3.0903, -2.5314],
    [3.1844, -2.4207],
    [3.3459, -2.1825],
    [3.4274, -2.0622],
    [3.5622, -1.8079],
    [3.6303, -1.6796],
    [3.7368, -1.4122],
    [3.7906, -1.2772],
    [3.8676, -0.9999],
    [3.9065, -0.8599],
    [3.953, -0.5759],
    [3.9766, -0.4325],
    [3.9921, -0.1451],
    [4, 0],
    [3.9844, 0.2874],
    [3.9766, 0.4325],
    [3.93, 0.7165],
    [3.9065, 0.8599],
    [3.8295, 1.1372],
    [3.7906, 1.2772],
    [3.6841, 1.5446],
    [3.6303, 1.6796],
    [3.4955, 1.9338],
    [3.4274, 2.0622],
    [3.2659, 2.3004],
    [3.1844, 2.4207],
    [2.998, 2.6401],
    [2.904, 2.7508],
    [2.7522, 2.901],
    [2.7198, 2.933],
    [2.7098, 2.9438],
    [2.6998, 2.9546],
    [2.6682, 2.9887],
    [2.6422, 3.0273],
    [2.6158, 3.0712],
    [2.596, 3.1133],
    [2.5818, 3.1626],
    [2.565, 3.2277],
    [2.5628, 3.2993],
    [2.5619, 3.3453],
    [2.576, 3.4181],
    [2.5863, 3.4594],
    [2.6172, 3.5298],
    [2.6223, 3.5405],
    [2.6268, 3.5497],
    [2.6789, 3.64],
    [2.683, 3.6471],
    [2.721, 3.7309],
    [2.7253, 3.7423],
    [2.7437, 3.8216],
    [2.7464, 3.8423],
    [2.7491, 3.9256],
    [2.7468, 3.9424],
    [2.733, 4.0265],
    [2.7012, 4.111],
    [2.6972, 4.1205],
    [2.6489, 4.1982],
    [2.6441, 4.2045],
    [2.5808, 4.2719],
    [2.5441, 4.3011],
    [2.5394, 4.3047],
    [2.5, 4.3301],
    [2.4583, 4.3515],
    [2.4529, 4.3538],
    [2.4092, 4.371],
    [2.3191, 4.3921],
    [2.3113, 4.3931],
    [2.2199, 4.3961],
    [2.2097, 4.3948],
    [2.1206, 4.3801],
    [2.0408, 4.3501],
    [2.0251, 4.3435],
    [1.9543, 4.2996],
    [1.9378, 4.2869],
    [1.8783, 4.2313],
    [1.8343, 4.1697],
    [1.8257, 4.1584],
    [1.817, 4.1471],
    [1.8129, 4.14],
    [1.7607, 4.0497],
    [1.754, 4.0398],
    [1.7459, 4.028],
    [1.7042, 3.9711],
    [1.668, 3.9363],
    [1.617, 3.8919],
    [1.5698, 3.8658],
    [1.5125, 3.8351],
    [1.4544, 3.8189],
    [1.3967, 3.8046],
    [1.3551, 3.8011],
    [1.2957, 3.8022],
    [1.2541, 3.8051],
    [1.2134, 3.8143],
    [1.1968, 3.8181],
    [1.1802, 3.8219],
    [1.1608, 3.8276],
    [1.0701, 3.8542],
    [0.789, 3.9161],
    [0.6471, 3.9473],
    [0.361, 3.9784],
    [0.2166, 3.9941],
    [-0.0713, 3.9941],
    [-0.2166, 3.9941],
    [-0.5027, 3.963],
    [-0.6471, 3.9473],
    [-0.9282, 3.8854],
    [-1.0701, 3.8542],
    [-1.3429, 3.7623],
    [-1.4806, 3.7159],
    [-1.7418, 3.5951],
    [-1.8736, 3.534],
    [-2.1202, 3.3857],
    [-2.2447, 3.3108],
    [-2.4739, 3.1366],
    [-2.5895, 3.0486],
    [-2.7985, 2.8507],
    [-2.904, 2.7508],
    [-3.0903, 2.5314],
    [-3.1844, 2.4207],
    [-3.3459, 2.1825],
    [-3.4274, 2.0622],
    [-3.5622, 1.8079],
    [-3.6303, 1.6796],
    [-3.7368, 1.4122],
    [-3.7906, 1.2772],
    [-3.8807, 0.9572],
    [-3.9, 0.8889],
    [-3.9043, 0.8748],
    [-3.9086, 0.8608],
    [-3.9224, 0.8164],
    [-3.9428, 0.7746],
    [-3.9676, 0.7297],
    [-3.9942, 0.6915],
    [-4.0297, 0.6546],
    [-4.0777, 0.6075],
    [-4.1387, 0.5698],
    [-4.1781, 0.546],
    [-4.2482, 0.5219],
    [-4.2891, 0.5101],
    [-4.3655, 0.5017],
    [-4.3773, 0.5008],
    [-4.3875, 0.5],
    [-4.4918, 0.5],
    [-4.5, 0.5],
    [-4.5915, 0.491],
    [-4.6036, 0.489],
    [-4.6815, 0.4653],
    [-4.7007, 0.4573],
    [-4.7742, 0.418],
    [-4.7877, 0.4076],
    [-4.8536, 0.3536],
    [-4.9108, 0.2838],
    [-4.9171, 0.2756],
    [-4.9602, 0.1949],
    [-4.9632, 0.1876],
    [-4.99, 0.0991],
    [-4.9969, 0.0527],
    [-4.9977, 0.0468],
    [-5, -0],
    [-4.9977, -0.0468],
    [-4.9969, -0.0527],
    [-4.99, -0.0991],
    [-4.9632, -0.1876],
    [-4.9602, -0.1949],
    [-4.9171, -0.2756],
    [-4.9108, -0.2838],
    [-4.8536, -0.3536],
    [-4.7877, -0.4076],
    [-4.7742, -0.418],
    [-4.7007, -0.4573],
    [-4.6815, -0.4653],
];

// The turned body: the measured outline, revolved.
module pulley_body() {
    rotate_extrude() polygon(PROFILE);
    if (HUB_H > 0) rotate_extrude() polygon(HUB_PROFILE);
    if (config != "previous") up(Z0) cyl(r = FLAT_R, h = SHOULDER.y - Z0 + JOINT_LAP, anchor = BOTTOM);
}

// The GT2 band. At the measured 40T: one measured pitch sector, closed through
// the axis so the copies tile the full circle; the sector spans slightly more
// than one pitch, so consecutive copies overlap rather than risk a seam. At
// any other count: the standard ring.
module tooth_band() {
    up(BELT_Z[0]) linear_extrude(BELT_Z[1] - BELT_Z[0])
        if (RIM_SHIFT == 0)
            zrot_copies(n = PULLEY_TEETH)
                polygon(concat([[0, 0]], TOOTH_SECTOR));
        else
            pulley_teeth_2d();
}

// Everything cut away, in the same reference coordinates as the body: the Ø8
// rod bore over the full height, then in "previous" the three glue lobes (the
// measured lobed section clipped by its 45-degree entry cone) and the three
// web slots, which run right through; in "revised" the pins' traps, the
// windows and the collar's notches. In "previous" the rod is epoxied in; in
// "revised" its bore takes the PRESS clearance (diff_params.scad), the
// profile's own Ø8 wall then lies inside the cut, and the bore runs on up
// through the hub.
module pulley_cuts() {
    h = Z1 - Z0 + 2*epsilon;
    up(Z0 - epsilon) cyl(r = ROD_R, h = Z_TOP - Z0 + 2*epsilon, anchor = BOTTOM);
    if (config == "previous") {
        intersection() {
            up(Z0 - epsilon) linear_extrude(h) polygon(BORE_LOBED);
            up(LOBE_APEX_Z) cyl(r1 = 0, r2 = Z1 + epsilon - LOBE_APEX_Z,
                                h = Z1 + epsilon - LOBE_APEX_Z, anchor = BOTTOM);
        }
        zrot_copies(n = 3) up(Z0 - epsilon) linear_extrude(h) polygon(WEB_SLOT);
    } else {
        for (a = ROD_PIN_PULLEY_ANG) zrot(a) {
            up(PIN_Z) rod_pin_trap(ROD_R, ROD_PIN_PULLEY_Z, [0, 0, -1]);
            up(Z0 - epsilon) linear_extrude(h) pulley_window_2d();
        }
        for (a = ROD_DOG_ANG) zrot(a) up(Z0) rod_dog_vee(ROD_R - 0.5, FLAT_R + 0.5, ROD_DOG_H);
    }
}
module pulley_window_2d() hull() for (r = [WINDOW_R0, WINDOW_R1] + [1, -1] * WINDOW_W / 2)
    translate([r, 0]) circle(d = WINDOW_W);

// The pins, tightened, in the part's based frame (diff_end_pulley()'s); and
// their holes in the rod, elongated along it.
module end_pulley_pin_hardware() for (a = ROD_PIN_PULLEY_ANG) zrot(a) up(ROD_PIN_PULLEY_Z) rod_pin_hardware(ROD_R);
module end_pulley_rod_holes() for (a = ROD_PIN_PULLEY_ANG) zrot(a) up(ROD_PIN_PULLEY_Z) rod_pin_hole(ROD_PIN_SLACK);

// The part in the reference mesh's coordinates.
module diff_end_pulley_ref() {
    difference() {
        union() { pulley_body(); tooth_band(); }
        pulley_cuts();
    }
}

// The part based at the origin, which is what the assembly places.
module diff_end_pulley() {
    down(Z0) diff_end_pulley_ref();
}

// The section at BAND_LAYER_Z, mid-way between the flanges, where the tooth
// band, the bore, the glue lobes and the web slots all cross one plane. It is
// cut from the built part rather than composed again from the 2D pieces, so
// the outline gate in render.json checks what is extruded, not a second copy.
BAND_LAYER_Z = 23.5;
module band_layer_2d() projection(cut = true) down(BAND_LAYER_Z) diff_end_pulley_ref();

echo(end_pulley_box_ref = end_pulley_box_ref());   // render.rs --verify checks it
if (layer == "band") band_layer_2d();
else diff_end_pulley_ref();
