// =====================================================================
//  DIY Switch-Adapted Item Rotator  (pour / present / tip)   -- v2.2 "Pod"
//
//  A teardrop-shaped pod. The round drum carries the turntable plate,
//  and the tapered tail hides the worm motor. The back plate bolts
//  straight onto a VESA 75 monitor-arm plate (Suptek and similar), and
//  a 1/4"-20 captive nut also takes camera and AbleNet arms.
//
//  Mechanism: a velcro plate turned by a 6V worm gearmotor (JGY-370)
//  through an M8 bolt axle carried by two 608 bearings. A brass 12 mm
//  hex hub is clamped to the motor shaft and slides into a hex socket
//  in the printed coupler, so the motor carries torque but no side load.
//  A 3.5 mm mono switch jack feeds a small controller board:
//  press = forward, press = stop, press = backward, press = stop.
//  The worm gear holds position. A rocker switch turns the unit on/off.
//
//  v2.2: tuned for a 6 V, 6 RPM motor. Bolt seated deeper, metal
//  washers between the bearings, no holes that print in mid-air.
//  v2.1: motor position, shaft length and gearbox bosses now follow the
//  published JGY-370 drawing. v2 did not fit that motor.
//
//  DATUM: output axis = Z axis through XY origin.
//         Z = 0 is the pod FRONT face (plate side). Body -> +Z.
//         The plate sits in front of the body at -Z.
//         X = along the motor (motor and tail extend toward -X).
//         Y = across; battery on +Y side, power switch on -Y side.
//
//  PRINT (PETG):  housing  front face down     (part="housing")
//                 lid      back face down      (part="lid")
//                 plate    velcro face down    (part="plate")
//                 coupler  hex pocket down     (part="coupler")
//                 spacer   either way          (part="spacer")
//                 bezel    flat side down, arrows up  (part="bezel")
//                 fit_test small ring: try your motor in it FIRST  (part="fit_test")
//  No supports needed: the edges on the bed use a 45-degree "teardrop"
//  fillet.
// =====================================================================

part = "assembly"; // [assembly, exploded, section, rear, open, housing, lid, plate, coupler, spacer, bezel, fit_test, print_all]

/* [Pod shape] */
pod_R       = 61.5; // drum outer radius at the back (sets VESA room: needs ~ 53 + vesa boss + wall)
pod_tail_r  = 30;   // tail outer radius at the back
pod_draft   = 2.5;  // front outline is this much bigger than the back (per side) - moulded look
front_round = 8;    // front edge fillet radius (printable 45-degree teardrop fillet)
rear_round  = 3;    // back edge fillet radius on the lid
seam_groove = 0.8;  // V-groove at the body / lid parting line

/* [Mount: VESA 75 + 1/4"-20] */
vesa_pitch    = 75;   // VESA hole spacing (75 x 75)
vesa_cx       = 0;    // VESA pattern centre (default: on the plate axis)
vesa_cy       = 0;
vesa_insert_d = 5.6;  // M4 heat-set insert pilot hole (check your insert's spec)
vesa_hole_depth = 12; // from the back face; M4 x 10-12 arm screws
vesa_boss_d   = 9;
center_quarter20 = true;   // add a 1/4"-20 captive nut for camera / AbleNet arms
q20_x = 0;            // 1/4"-20 position on the back (off-centre: the gearbox sits behind the axis)
q20_y = -40;
mount_thread_d   = 6.35;   // 1/4"-20 = 6.35 | M6 = 6 | M5 = 5
mount_nut_af     = 11.11;  // nut across flats: 1/4"-20 = 11.11 | M6 = 10 | M5 = 8
mount_nut_h      = 5.6;    // nut thickness:   1/4"-20 = 5.6   | M6 = 5  | M5 = 4
mount_screw_room = 8;      // depth of hole beyond the nut for a long stud
show_arm_plate   = false;  // ghost of a 100 x 100 VESA arm plate in the assembly view

/* [Motor: JGY-370 worm gearmotor - MEASURE YOURS] */
gb_l = 46;        // gearbox length, along the motor axis
gb_w = 32;        // gearbox width, on the shaft face
gb_t = 22.5;      // gearbox thickness, along the output shaft
shaft_off_x = 8;  // output shaft from gearbox centre along gb_l (+ = away from motor)
shaft_off_y = 0;  // output shaft from gearbox centre along gb_w
shaft_d    = 6;   // D-shaft diameter
shaft_flat = 5.5; // D-shaft across-flat dimension
shaft_len  = 16;  // shaft length from the flat gearbox face (= 14 beyond the four round bosses)
motor_d    = 24.4;// motor can diameter
motor_len  = 34;  // motor can length incl. rear bump (from gearbox end)
motor_term = 8;   // room behind motor for solder tabs / wires
motor_off_y = 2.2; // motor axis offset from gearbox centre along gb_w (shaft facing you, can down: + = right)
motor_off_z = 1.7; // motor axis offset from gearbox mid-thickness (+ = away from the shaft side)
gb_boss_d  = 8.6; // clearance for the four round mounting bosses on the shaft face
gb_boss_h  = 2.1; // how far those bosses stand out
gb_boss_px = 33;  // boss spacing along gb_l
gb_boss_py = 18;  // boss spacing along gb_w
gb_boss_end = 6;  // first bosses to the gearbox end furthest from the motor
gb_clr     = 0.2; // gearbox to guide walls, per side (less = less wobble at the plate)

/* [Bearings and axle hardware] */
brg_od = 22;      // 608 bearing OD
brg_w  = 7;       // 608 bearing width
brg_fit = 0.10;   // added to bearing OD for its pocket (diametral). Tune for snug press
lip_t  = 2;       // lip between the two bearings (= printed spacer length)
lip_id = 19;      // lip bore (touches outer races only)
bolt_d = 8;       // M8 axle bolt
bolt_len = 30;    // M8 x 30 hex bolt
bolt_head_af = 13;
bolt_head_h  = 5.3;
bolt_head_sink = 1.2; // seats the head this much deeper, so the bolt shows past the nut
bolt_head_clr  = 0.05;// per side: snug pocket; glue the head in so the plate can't wobble
nut_af = 13;      // M8 nyloc nut
nut_h  = 8;
washer_t = 1.6;   // M8 washer behind rear bearing
spacer_od = 11.5; // backup printed spacer (use two metal 12 x 8.5 x 1 mm skateboard washers)
hex_clr = 0.15;   // per side, hex pockets

/* [Battery: 3xAA flat holder] */
bat_l = 48;       // along X (width across 3 AA cells)
bat_t = 15.5;     // along Y (thickness)
bat_h = 58;       // along Z (stands on edge)
bat_x_centre = 0; // battery centre along X (it sits in the drum, beside the gearbox)
bat_wall = 2;     // cradle wall thickness
bat_ret_h = 25;   // cradle wall height

/* [Housing] */
wall = 3;         // side wall
floor_t = 3;      // front wall
clr = 0.3;        // general clearance per side
guide_t = 2.5;    // gearbox guide wall thickness
ledge = 2.5;      // ledge the gearbox face sits on
guide_h = 8;      // guide wall height above the ledge
saddle_t = 4;     // motor saddle thickness
pad_gap = 1.0;    // gap above parts under the lid (fill with foam tape)
lid_t = 4;        // back plate thickness (also the skin in front of the 1/4"-20 nut)

/* [Lid screws (side, near the back)] */
lid_tab_angles = [70, -70, 115, -115]; // outward directions of the M3 screws (degrees, XY)
lid_tab_w = 10;   // tab width
lid_tab_t = 7;    // tab depth (inward from the wall)
lid_tab_h = 12;   // tab height (hangs down from the lid)
screw_pilot = 2.6;// M3 self-tapping pilot
screw_clear = 3.4;
lip_w = 1.6;      // lid locating lip that slides inside the body

/* [Switch jack (tail end)] */
jack_hole_d = 6.5;// 3.5 mm panel jack (6 mm or 1/4" thread)
jack_panel_t = 2; // wall left under the jack nut (jack threads are short)
jack_z = 18;      // jack height
jack_seat_d = 11; // flat seat for the jack nut
jack_ring_w = 2.5;// raised tactile ring around the seat
jack_ring_h = 1.5;// how far the ring stands proud of the tail

/* [Power switch (KCD1 rocker, 21 x 15 mm face - NOT the smaller KCD11)] */
pwr_angle = -90;   // outward direction around the pod (degrees, XY)
pwr_z     = 30;    // centre height
pwr_cut_w = 19.2;  // panel cutout, along the wall
pwr_cut_h = 13.2;  // panel cutout, along Z
pwr_flange_w = 21.6; // recess for the rocker's bezel flange
pwr_flange_h = 15.6;
pwr_recess = 2.5;  // flange sits this deep in the surround (anti-bump)
pwr_surround = 2.5;// raised surround width
pwr_proud = 4;     // surround stands this far out from the wall (at its centre)
pwr_panel_t = 2;   // wall the rocker clips into
pwr_on_dot = true; // raised dot beside the ON end of the rocker

/* [Plate] */
plate_d = 90;     // velcro plate diameter
plate_t = 4;      // disc thickness
plate_chamfer = 1;
hub_d = 26;
hub_ext = 5;      // hub extends this far behind the disc
ring_h = 1;       // stand-off ring onto inner race
slots = true;     // two strap slots for a velcro strap around a cup
slot_len = 26;    // fits a 1" (25 mm) strap
slot_w = 4;
slot_r = 36;
plate_index = true; // raised nub on the plate rim: feel the plate's angle
index_angle = 90;   // nub position (matches the bezel home mark when "upright")

/* [Bezel ring (print in a contrasting colour)] */
bezel_id = 96;
bezel_od = 114;
bezel_t  = 2.4;
bezel_feature_h = 1.2;  // raised arrows / home mark
bezel_arrows = 3;
home_angle = 90;        // home mark position (XY degrees)
bezel_pin_d = 1.9;      // locating pins: short pieces of 1.75 mm filament
bezel_pin_depth = 1.6;

/* [Coupler and brass hub] */
coupler_d = 22;
coupler_floor = 2;
cpl_nut_clr = 0.05; // per side: pressed (and glued) onto the M8 nut, so no play there
hub_af   = 12;      // brass hub: hex across flats (6 mm bore, clamped to the shaft by its set screw)
hub_len  = 18;      // brass hub length
hub_clr  = 0.08;    // per side: slides, but with little play
hub_engage  = 11;   // how far the hub sits in the coupler (keep the set screw outside)
hub_end_gap = 1;    // free space at the end of the hub
hub_gap     = 3;    // hub to the flat gearbox face (clears the bosses)

/* [Electronics tray (+X side of the drum)] */
brd1 = [27, 15.3];  // controller: Adafruit Trinket M0
brd2 = [26, 18];    // motor driver: Adafruit DRV8833
brd_clr = 0.4;      // per side
brd_h   = 14;       // height to keep free above the tray floor
tray_wall = 1.5;
tray_h  = 5;        // tray wall height above the floor
tray_x0 = 20;       // tray's inner end

bridge_skin = 0.2;  // one thin layer that closes a hole above a pocket; poke it through

$fn = 64;
big_fn = 160;       // facets for the pod outline

// ------------------------- derived ------------------------------------
function hex_d(af) = af / cos(30);

boss_len  = 2*brg_w + lip_t;
boss_od   = brg_od + 6;
cpl_pocket = nut_h + 2;
cpl_socket = hub_end_gap + hub_engage;
cpl_len   = cpl_pocket + coupler_floor + cpl_socket;
cpl_z0    = boss_len + washer_t;
cpl_z1    = cpl_z0 + cpl_len;
hub_z0    = cpl_z0 + cpl_pocket + coupler_floor + hub_end_gap;
hub_z1    = hub_z0 + hub_len;
shaft_in_hub = shaft_len - hub_gap;                // shaft actually gripped by the hub
gb_z0     = hub_z1 + hub_gap;                      // gearbox shaft face
gb_z1     = gb_z0 + gb_t;
gbx = -shaft_off_x;  gby = -shaft_off_y;            // gearbox centre (XY)
motor_x1  = gbx - gb_l/2;
motor_x0  = motor_x1 - motor_len;
motor_y   = gby + motor_off_y;
motor_z   = gb_z0 + gb_t/2 + motor_off_z;

fx0 = gbx - gb_l/2 - gb_clr - guide_t;  fx1 = gbx + gb_l/2 + gb_clr + guide_t;
fy0 = gby - gb_w/2 - gb_clr - guide_t;  fy1 = gby + gb_w/2 + gb_clr + guide_t;
// the can's opening is mirrored about the gearbox centre, so a left- or right-offset
// motor (or a centred one) drops in
can_ys = [gby - abs(motor_off_y), gby + abs(motor_off_y)];
can_half = motor_d/2 + abs(motor_off_y);
gb_bosses = [for (dx = [0, gb_boss_px], sy = [-1, 1])
             [gbx + gb_l/2 - gb_boss_end - dx, gby + sy*gb_boss_py/2]];
// electronics tray
tray_l  = max(brd1[0], brd2[0]) + 2*brd_clr + 2*tray_wall;
tray_w  = brd1[1] + brd2[1] + 4*brd_clr + 3*tray_wall;
tray_x1 = tray_x0 + tray_l;

// tail centre follows the motor: its inside reaches 1 mm past the wiring room
pod_tail_x = motor_x0 - motor_term - wall - 1 + pod_tail_r;

// battery cradle (in the drum, +Y side of the gearbox frame)
bat_x0 = bat_x_centre - bat_l/2;
bat_y0 = fy1 + bat_wall;
bat_y1 = bat_y0 + bat_t + 2*clr;                    // inside of the back cradle wall
cr_x0 = bat_x0 - clr - bat_wall;  cr_x1 = bat_x0 + bat_l + clr + bat_wall;
cr_y1 = bat_y1 + bat_wall;

H = max(gb_z1, motor_z + motor_d/2, floor_t + bat_h) + pad_gap;   // body rim

plate_z0 = -(plate_t + hub_ext + ring_h);            // velcro face
head_sink = bolt_head_h + 0.5 + bolt_head_sink;       // pocket depth in the plate
head_under_z = plate_z0 + head_sink;
nut_z0 = boss_len + washer_t;
nut_top = nut_z0 + nut_h;
bolt_end_z = head_under_z + bolt_len;


vesa_pts = [for (sx = [-1, 1], sy = [-1, 1]) [vesa_cx + sx*vesa_pitch/2, vesa_cy + sy*vesa_pitch/2]];
vesa_boss_h = vesa_hole_depth - lid_t + 1.5;        // below the lid's inner face
q20_boss_d  = hex_d(mount_nut_af) + 6;
q20_nut_z1  = H;                                    // nut sits against the lid skin
q20_nut_z0  = H - (mount_nut_h + 0.4);
q20_hole_z0 = q20_nut_z0 - mount_screw_room;
q20_boss_z0 = q20_hole_z0 - 1.5;

// ------------------------- outline maths ------------------------------
// Pod outline = hull of the drum circle (centre 0,0) and the tail circle.
// g grows (+) or shrinks (-) both radii, which is the same as offset().
centres = [[0, 0], [pod_tail_x, 0]];
radii   = [pod_R, pod_tail_r];

// outward offset of the body's outer skin at height z (draft + front fillet + seam groove)
function tdf(h, rr) =  // inset of a printable teardrop fillet, h above the bed face
    h >= rr ? 0
  : h < rr*(1 - sqrt(2)/2) ? 2*rr*(1 - sqrt(2)/2) - h
  : rr - sqrt(rr*rr - (rr - h)*(rr - h));
function draft_at(z) = pod_draft * (1 - z/H);
function body_g(z) = draft_at(z) - tdf(z, front_round) - max(0, z - (H - seam_groove));
function cav_g(z)  = draft_at(z) - tdf(z, front_round) - wall;

// boundary point of the outline (grown by g) whose outward normal points at angle a
function support_k(a) = let(n = [cos(a), sin(a)])
    (centres[0]*n + radii[0] >= centres[1]*n + radii[1]) ? 0 : 1;
function edge_pt(a, g) = let(k = support_k(a)) centres[k] + (radii[k] + g) * [cos(a), sin(a)];

// how far point p is inside the back outline shrunk by m (>= 0 means inside)
function in_pod(p, m) = max([for (i = [0:60]) let(t = i/60,
        c = centres[0]*(1-t) + centres[1]*t, r = radii[0]*(1-t) + radii[1]*t)
        r - m - norm(p - c)]);
function rect_gap(p, x0, y0, x1, y1) =   // distance from p to a rectangle (0 if inside)
    norm([max(x0 - p[0], 0, p[0] - x1), max(y0 - p[1], 0, p[1] - y1)]);

// ------------------------- checks ------------------------------------
echo(str("Pod outline (front): ", pod_R*2 + 2*pod_draft, " wide x ",
         pod_R - pod_tail_x + pod_tail_r + 2*pod_draft, " long; body ", H, " + lid ", lid_t, " deep"));
echo(str("Overall depth incl. plate: ", H + lid_t - plate_z0, " mm"));
echo(str("Axle bolt shows ", bolt_end_z - nut_top, " mm past the nut"));
echo(str("Gearbox face Z = ", gb_z0, ", motor axis Z = ", motor_z, ", tail centre X = ", pod_tail_x));
echo(str("Shaft gripped by hub: ", shaft_in_hub, " mm"));

assert(bolt_end_z >= nut_top + 1, "Axle bolt too short: it must show at least 1 mm past the nyloc nut");
assert(bolt_end_z <= cpl_z0 + cpl_pocket - 0.3, "Axle bolt hits the coupler floor");
assert(plate_t + hub_ext + ring_h - head_sink >= 2.5, "Too little plastic under the bolt head");
assert(bolt_end_z <= hub_z0 - 0.5, "Axle bolt too long: hits the brass hub");
assert(gbx + gb_l/2 - ledge >= coupler_d/2 + 1 && gbx - gb_l/2 + ledge <= -(coupler_d/2 + 1),
       "Coupler hits the gearbox frame (X) - check shaft_off_x");
assert(gby + gb_w/2 - ledge >= coupler_d/2 + 1 && gby - gb_w/2 + ledge <= -(coupler_d/2 + 1),
       "Coupler hits the gearbox frame (Y) - check shaft_off_y / gb_w");
assert(gby + can_half + 2.5 < fy1, "Motor saddle reaches battery side");
assert(shaft_in_hub >= 8, "Too little shaft inside the brass hub - reduce hub_gap");
assert(shaft_in_hub <= hub_len, "Shaft pokes through the brass hub - use a longer hub");
assert(hub_gap >= gb_boss_h + 0.5, "Brass hub rubs the gearbox bosses - increase hub_gap");
assert(hub_len - hub_engage >= 6, "No room for the hub's set screw outside the coupler");
assert(hex_d(hub_af + 2*hub_clr) + 4 <= coupler_d, "Coupler wall too thin around the brass hub");
assert(H >= motor_z + motor_d/2 + 0.5, "Motor can hits the lid");
assert(jack_panel_t <= 2.5 && pwr_panel_t <= 2.5, "Panel too thick for the jack nut or rocker clips");
assert(tray_x0 > fx1 + 0.5, "Electronics tray hits the gearbox frame - increase tray_x0");
for (sy = [-1, 1]) assert(in_pod([tray_x1, sy*tray_w/2], wall + 0.5) >= 0, "Electronics tray does not fit in the drum");
assert(floor_t + brd_h < H - vesa_boss_h, "Electronics reach the VESA bosses");
// everything inside fits within the back (smallest) outline
for (p = [[fx0, fy0], [fx1, fy0], [fx0, fy1], [fx1, fy1]])
    assert(in_pod(p, wall + 0.5) >= 0, "Gearbox frame does not fit inside the pod - grow pod_R");
for (p = [[cr_x0, bat_y0], [cr_x1, bat_y0], [cr_x0, cr_y1], [cr_x1, cr_y1]])
    assert(in_pod(p, wall + 0.5) >= 0, "Battery cradle does not fit inside the pod - grow pod_R or move bat_x_centre");
for (p = [[motor_x0, gby - can_half - clr], [motor_x0, gby + can_half + clr], [motor_x0 - motor_term, motor_y]])
    assert(in_pod(p, wall + 0.5) >= 0, "Motor does not fit in the tail - grow pod_tail_r");
for (p = vesa_pts) {
    assert(in_pod(p, vesa_boss_d/2 + wall + 0.5) >= 0, "VESA boss outside the pod - grow pod_R or move vesa_cx");
    assert(rect_gap(p, fx0, fy0, fx1, fy1) > vesa_boss_d/2 + 0.5, "VESA boss hits the gearbox frame");
    assert(rect_gap(p, cr_x0, bat_y0, cr_x1, cr_y1) > vesa_boss_d/2 + 0.5, "VESA boss hits the battery");
}
if (center_quarter20) {
    assert(in_pod([q20_x, q20_y], q20_boss_d/2 + wall + 0.5) >= 0, "1/4-20 boss outside the pod");
    assert(rect_gap([q20_x, q20_y], fx0, fy0, fx1, fy1) > q20_boss_d/2 + 0.5, "1/4-20 boss hits the gearbox frame");
    for (p = vesa_pts) assert(norm(p - [q20_x, q20_y]) > (q20_boss_d + vesa_boss_d)/2, "1/4-20 boss hits a VESA boss");
    assert(q20_boss_z0 > pwr_z + pwr_flange_h/2 + 3, "1/4-20 boss reaches the power switch");
}
assert(bezel_od/2 <= pod_R + pod_draft - tdf(0, front_round) - 0.5, "Bezel overhangs the front face");
assert(bezel_id > plate_d + 2, "Bezel inner edge too close to the plate");

// ------------------------- helpers ------------------------------------
module pod2d(g = 0) {
    hull() for (k = [0, 1]) translate(centres[k]) circle(r = radii[k] + g, $fn = big_fn);
}
module slice(z, g) { translate([0, 0, z]) linear_extrude(0.01) pod2d(g); }
fillet_steps = [0, 0.3, 0.7, 1.2, 1.8, 2.4, 3.2, 4.0, 5.0, 6.0, 7.0, 8.0];
module shaft2d() {   // the motor's D-shaft (for the preview only)
    intersection() {
        circle(d = shaft_d);
        translate([-shaft_d, -shaft_d]) square([2*shaft_d, shaft_d + shaft_flat - shaft_d/2]);
    }
}
module tube(od, id, h) { difference() { cylinder(d = od, h = h); translate([0,0,-1]) cylinder(d = id, h = h + 2); } }
// place children in a frame whose +X points outward through the wall at angle a, height z
module at_wall(a, z, g = 0) {
    p = edge_pt(a, g);
    translate([p[0], p[1], z]) rotate([0, 0, a]) children();
}

// ------------------------- housing ------------------------------------
module body_outer() {
    hull() {
        for (f = fillet_steps) slice(f * front_round / 8, body_g(f * front_round / 8));
        slice(H - seam_groove, body_g(H - seam_groove));
        slice(H - 0.01, body_g(H - 0.01));
    }
}
module cavity() {
    hull() {
        for (z = [floor_t, floor_t + 1.5, floor_t + 3, front_round, front_round + 1])
            slice(z, cav_g(z));
        slice(H + 1, cav_g(H));
    }
}

module bearing_bore() {
    pd = brg_od + brg_fit;
    translate([0,0,-1]) cylinder(d = pd, h = brg_w + 1);                   // front bearing pocket
    translate([0,0,-1]) cylinder(d = lip_id, h = boss_len + 2);            // through hole / lip
    translate([0,0,brg_w - 0.01])                                          // 45-degree taper under the lip
        cylinder(d1 = pd, d2 = lip_id, h = (pd - lip_id)/2 + 0.01);
    translate([0,0,brg_w + lip_t]) cylinder(d = pd, h = brg_w + 1);        // rear bearing pocket
    translate([0,0,-0.01]) cylinder(d1 = pd + 1.2, d2 = pd, h = 0.6);      // lead-ins
    translate([0,0,boss_len - 0.59]) cylinder(d1 = pd, d2 = pd + 1.2, h = 0.6);
}

module gearbox_frame() {
    difference() {   // lower tube: gearbox face rests on its top ledge; coupler spins inside
        translate([fx0, fy0, 0]) cube([fx1 - fx0, fy1 - fy0, gb_z0]);
        translate([gbx - gb_l/2 + ledge, gby - gb_w/2 + ledge, -1])
            cube([gb_l - 2*ledge, gb_w - 2*ledge, gb_z0 + 2]);
        // room for the round mounting bosses, so the flat face sits on the ledge
        for (p = gb_bosses) translate([p[0], p[1], gb_z0 - gb_boss_h - 0.6]) cylinder(d = gb_boss_d, h = gb_boss_h + 1);
    }
    difference() {   // guide walls: stop the gearbox turning (torque reaction)
        translate([fx0, fy0, gb_z0 - 0.01]) cube([fx1 - fx0, fy1 - fy0, guide_h]);
        translate([gbx - gb_l/2 - gb_clr, gby - gb_w/2 - gb_clr, gb_z0 - 1])
            cube([gb_l + 2*gb_clr, gb_w + 2*gb_clr, guide_h + 2]);
    }
}

module motor_saddle() {
    sx = (motor_x0 + motor_x1)/2;
    translate([sx - saddle_t/2, gby - can_half - 2.5, 0]) cube([saddle_t, 2*can_half + 5, motor_z]);
}

module battery_cradle() {   // four low walls around the 3xAA holder
    difference() {
        translate([cr_x0, fy1 - 0.01, 0]) cube([cr_x1 - cr_x0, cr_y1 - fy1 + 0.01, bat_ret_h]);
        translate([bat_x0 - clr, bat_y0, floor_t]) cube([bat_l + 2*clr, bat_y1 - bat_y0, bat_ret_h]);
        // wire exits at both ends of the back wall
        for (x = [cr_x0 - 1, cr_x1 - bat_wall - 1])
            translate([x, bat_y1 - 1, bat_ret_h - 6]) cube([bat_wall + 2, bat_wall + 2, 7]);
    }
}

module motor_envelope() {   // motor can, open upward so the motor drops in from the back
    hull() for (z = [motor_z, H + 5], y = can_ys)
        translate([motor_x0 - 0.5, y, z]) rotate([0,90,0])
            cylinder(d = motor_d + 2*clr, h = motor_x1 - motor_x0 + 0.51);
}

module electronics_tray() {   // low walls around two small boards; hold them with foam tape
    y0 = -tray_w/2;
    w1 = brd1[1] + 2*brd_clr;  w2 = brd2[1] + 2*brd_clr;
    il = tray_l - 2*tray_wall;
    difference() {
        translate([tray_x0, y0, 0]) cube([tray_l, tray_w, floor_t + tray_h]);
        translate([tray_x0 + tray_wall, y0 + tray_wall, floor_t]) cube([il, w1, tray_h + 1]);
        translate([tray_x0 + tray_wall, y0 + 2*tray_wall + w1, floor_t]) cube([il, w2, tray_h + 1]);
        // wire gaps: both ends, and between the boards
        for (y = [y0 + tray_wall + w1/2, y0 + 2*tray_wall + w1 + w2/2])
            translate([tray_x0 - 1, y - 5, floor_t]) cube([tray_l + 2, 10, tray_h + 1]);
        translate([tray_x0 + tray_l/2 - 5, y0 + tray_wall + w1 - 1, floor_t]) cube([10, tray_wall + 2, tray_h + 1]);
    }
}

// jack: raised ring around a flat nut seat, on the tail end
jack_x_out = edge_pt(180, draft_at(jack_z))[0];        // outer skin at the tail tip
module jack_boss() {
    translate([jack_x_out - jack_ring_h, 0, jack_z]) rotate([0, 90, 0])
        cylinder(d = jack_seat_d + 2*jack_ring_w, h = jack_ring_h + wall - 0.3);
}
module jack_cut() {
    translate([jack_x_out - jack_ring_h - 1, 0, jack_z]) rotate([0, 90, 0]) {
        cylinder(d = jack_seat_d, h = jack_ring_h + 1 + 0.5);      // flat seat 0.5 into the wall
        cylinder(d = jack_hole_d, h = wall + jack_ring_h + 5);
        // thin the wall from inside so the nut reaches the thread
        translate([0, 0, jack_ring_h + 1 + 0.5 + jack_panel_t]) cylinder(d = 14, h = wall + 3);
    }
}

// power switch: raised, recessed surround on the side of the drum
pwr_sw = pwr_flange_w + 2*pwr_surround;
pwr_sh = pwr_flange_h + 2*pwr_surround;
module pwr_boss() {
    at_wall(pwr_angle, pwr_z, draft_at(pwr_z)) {
        hull() {
            translate([-wall - 0.5, -pwr_sw/2, -pwr_sh/2]) cube([wall + 0.5 + pwr_proud, pwr_sw, pwr_sh]);
            // 45-degree underside so it prints without support
            translate([-wall - 0.5, -pwr_sw/2, -pwr_sh/2 - pwr_proud - wall]) cube([0.01, pwr_sw, pwr_sh]);
        }
        if (pwr_on_dot) translate([pwr_proud - 0.01, pwr_flange_w/2 + pwr_surround/2, 0])
            rotate([0, 90, 0]) cylinder(d = 2, h = 0.9, $fn = 24);
    }
}
module pwr_cut() {
    at_wall(pwr_angle, pwr_z, draft_at(pwr_z)) {
        translate([pwr_proud - pwr_recess, -pwr_flange_w/2, -pwr_flange_h/2]) cube([pwr_recess + 1, pwr_flange_w, pwr_flange_h]);
        translate([-wall - 20, -pwr_cut_w/2, -pwr_cut_h/2]) cube([wall + 20 + pwr_proud, pwr_cut_w, pwr_cut_h]);
        // thin the wall from inside so the rocker's side clips can spring out behind it
        translate([-wall - 20, -pwr_cut_w/2 - 2.5, -pwr_cut_h/2 - 1])
            cube([wall + 20 + pwr_proud - pwr_recess - pwr_panel_t, pwr_cut_w + 5, pwr_cut_h + 2]);
    }
}

// lid screws: horizontal holes through the side wall into tabs on the lid
lid_tab_z = H - lid_tab_h/2;
module lid_screw_holes(for_lid = false) {
    for (a = lid_tab_angles) at_wall(a, lid_tab_z, draft_at(lid_tab_z)) rotate([0, -90, 0]) {
        if (for_lid) translate([0, 0, wall - 0.5]) cylinder(d = screw_pilot, h = lid_tab_t + 2, $fn = 24);
        else {
            translate([0, 0, -2]) cylinder(d = screw_clear, h = wall + 3, $fn = 24);
            translate([0, 0, -2]) cylinder(d = 6.4, h = 2 + 0.8, $fn = 32);   // shallow spot-face for the head
        }
    }
}

// bezel locating pins
module bezel_pin_pts() {
    for (a = [home_angle + 60, home_angle + 180, home_angle + 300])
        rotate([0, 0, a]) translate([(bezel_id + bezel_od)/4, 0, 0]) children();
}

module housing() {
    difference() {
        union() {
            difference() { body_outer(); cavity(); }
            intersection() {        // inside parts, trimmed to the cavity
                cavity();
                union() {
                    cylinder(d = boss_od, h = boss_len);
                    gearbox_frame();
                    motor_saddle();
                    battery_cradle();
                    electronics_tray();
                }
            }
            jack_boss();
            pwr_boss();
        }
        bearing_bore();
        jack_cut();
        pwr_cut();
        lid_screw_holes();
        motor_envelope();
        bezel_pin_pts() translate([0, 0, -0.01]) cylinder(d = bezel_pin_d, h = bezel_pin_depth, $fn = 16);
    }
}

// ------------------------- lid / back plate ---------------------------
function lid_g(z) = -max(0, H + seam_groove - z) - tdf(H + lid_t - z, rear_round);

module lid() {   // in assembly position: inner face at Z = H, back face at Z = H + lid_t
    in_g = -wall - clr;                        // just inside the body wall at the rim
    difference() {
        union() {
            hull() for (z = [H, H + seam_groove, H + lid_t - rear_round, H + lid_t - 2, H + lid_t - 1.2,
                             H + lid_t - 0.7, H + lid_t - 0.3, H + lid_t - 0.01])
                slice(z, lid_g(z));
            // locating lip
            translate([0, 0, H - 3]) linear_extrude(3.01) difference() { pod2d(in_g); pod2d(in_g - lip_w); }
            // screw tabs
            for (a = lid_tab_angles) intersection() {
                translate([0, 0, H - lid_tab_h]) linear_extrude(lid_tab_h + 0.01) pod2d(in_g);
                at_wall(a, H - lid_tab_h, in_g) translate([-lid_tab_t, -lid_tab_w/2, 0]) cube([lid_tab_t + 5, lid_tab_w, lid_tab_h + 0.01]);
            }
            // VESA insert bosses
            for (p = vesa_pts) translate([p[0], p[1], H - vesa_boss_h]) cylinder(d = vesa_boss_d, h = vesa_boss_h + 0.01);
            // 1/4"-20 nut boss
            if (center_quarter20) translate([q20_x, q20_y, q20_boss_z0]) cylinder(d = q20_boss_d, h = H - q20_boss_z0 + 0.01);
            // clamp pads: hold gearbox and battery against the front (add foam tape)
            gbp = H - (gb_z1 + pad_gap);
            if (gbp > 0.4)
                translate([gbx - gb_l/2 + 3, gby - gb_w/2 + 3, gb_z1 + pad_gap]) cube([gb_l - 6, gb_w - 6, gbp + 0.01]);
            bp = H - (floor_t + bat_h + pad_gap);
            if (bp > 0.4)
                translate([bat_x0 + 5, bat_y0 + 2, floor_t + bat_h + pad_gap]) cube([bat_l - 10, bat_t - 4, bp + 0.01]);
            mp = H - (motor_z + motor_d/2 + pad_gap);
            if (mp > 0.4) difference() {
                translate([motor_x0 + 4, motor_y - motor_d/3, motor_z]) cube([motor_len - 8, 2*motor_d/3, H - motor_z + 0.01]);
                translate([motor_x0, motor_y, motor_z]) rotate([0,90,0]) cylinder(d = motor_d + 2*pad_gap, h = motor_len);
            }
        }
        lid_screw_holes(true);
        for (p = vesa_pts) {
            translate([p[0], p[1], H + lid_t - vesa_hole_depth]) cylinder(d = vesa_insert_d, h = vesa_hole_depth + 1, $fn = 32);
            translate([p[0], p[1], H + lid_t - 0.6]) cylinder(d1 = vesa_insert_d, d2 = vesa_insert_d + 1.2, h = 0.61, $fn = 32);
        }
        if (center_quarter20) {
            // stud hole, closed by one thin layer beyond the nut slot (a long stud pokes through it)
            translate([q20_x, q20_y, q20_hole_z0]) cylinder(d = mount_thread_d + 0.6, h = q20_nut_z0 - bridge_skin - q20_hole_z0);
            translate([q20_x, q20_y, q20_nut_z0]) cylinder(d = mount_thread_d + 0.6, h = H + lid_t - q20_nut_z0 + 1);
            // nut slot: slide the nut in sideways (toward +X), flats vertical; the stud pulls it to the skin
            translate([q20_x, q20_y, q20_nut_z0]) rotate([0, 0, 30])
                cylinder(d = hex_d(mount_nut_af + 2*hex_clr), h = q20_nut_z1 - q20_nut_z0, $fn = 6);
            translate([q20_x, q20_y - (mount_nut_af + 2*hex_clr)/2, q20_nut_z0])
                cube([q20_boss_d, mount_nut_af + 2*hex_clr, q20_nut_z1 - q20_nut_z0]);
        }
    }
}

// ------------------------- plate --------------------------------------
module plate() {   // local: velcro face at Z = 0, hub toward +Z
    ht = plate_t + hub_ext;
    difference() {
        union() {
            hull() {
                cylinder(d = plate_d - 2*plate_chamfer, h = plate_t, $fn = 128);
                translate([0,0,plate_chamfer]) cylinder(d = plate_d, h = plate_t - 2*plate_chamfer, $fn = 128);
            }
            cylinder(d = hub_d, h = ht);
            translate([0,0,ht - 0.01]) cylinder(d = spacer_od, h = ring_h + 0.01);
            if (plate_index) rotate([0, 0, index_angle]) translate([plate_d/2 - 1, 0, plate_chamfer])
                hull() {   // rounded nub, sloped underside (no support)
                    translate([0, 0, 1.5]) scale([1, 1, 1]) cylinder(d = 5, h = plate_t - plate_chamfer - 1.5, $fn = 24);
                    cylinder(d = 2, h = 0.01, $fn = 12);
                }
        }
        // bolt hole starts one thin layer above the head pocket, so nothing prints in mid-air
        translate([0,0,head_sink + bridge_skin]) cylinder(d = bolt_d + 0.4, h = ht + ring_h);
        translate([0,0,-0.01]) cylinder(d = hex_d(bolt_head_af + 2*bolt_head_clr), h = head_sink + 0.01, $fn = 6);
        translate([0,0,-0.01]) cylinder(d1 = hex_d(bolt_head_af + 1), d2 = hex_d(bolt_head_af + 2*bolt_head_clr), h = 0.8, $fn = 6);
        if (slots) for (a = [0, 180]) rotate([0,0,a]) translate([slot_r, 0, -1])
            linear_extrude(plate_t + 2) hull()
                for (s = [-1, 1]) translate([0, s*(slot_len - slot_w)/2]) circle(d = slot_w);
    }
}

// ------------------------- bezel --------------------------------------
// Local: back face at Z = 0 (on the bed), arrows up. In the assembly it is
// turned over (rotate 180 about X), which maps local angle a to XY angle -a.
module arrow2d(r, a0, span, w) {   // curved arrow along radius r, from a0 sweeping span degrees
    n = 16;
    dir = span >= 0 ? 1 : -1;
    body_span = span - dir * 9;
    polygon(concat(
        [for (i = [0:n]) let(a = a0 + body_span*i/n) (r + w/2) * [cos(a), sin(a)]],
        [for (i = [n:-1:0]) let(a = a0 + body_span*i/n) (r - w/2) * [cos(a), sin(a)]]));
    ae = a0 + body_span;  tip = a0 + span;
    polygon([(r + w*1.3) * [cos(ae), sin(ae)], r * [cos(tip), sin(tip)], (r - w*1.3) * [cos(ae), sin(ae)]]);
}
module bezel() {
    rm = (bezel_id + bezel_od)/4;
    w  = (bezel_od - bezel_id)/2;
    la = -home_angle;                         // local angle of the home mark
    difference() {
        union() {
            hull() {
                cylinder(d = bezel_od, h = bezel_t - 0.8, $fn = 128);
                cylinder(d = bezel_od - 1.6, h = bezel_t, $fn = 128);
            }
            // home mark: a raised radial bar plus a dot
            translate([0, 0, bezel_t - 0.01]) linear_extrude(bezel_feature_h + 0.3) {
                rotate([0, 0, la]) translate([bezel_id/2 + 0.8, -1.4]) square([w - 2.4, 2.8]);
            }
            // two-headed rotation arrows: the plate turns both ways
            translate([0, 0, bezel_t - 0.01]) linear_extrude(bezel_feature_h)
                for (i = [0 : bezel_arrows - 1])
                    let(am = la + 360*(i + 0.5)/bezel_arrows)
                        offset(r = 0.4) offset(delta = -0.4)   // soft edges; also cleans the outline
                            union() { arrow2d(rm, am - 1, 23, 3); arrow2d(rm, am + 1, -23, 3); }
        }
        translate([0, 0, -1]) cylinder(d = bezel_id, h = bezel_t + 5, $fn = 128);
        // pin holes (blind from the back face), mapped to the housing's pin positions
        for (a = [home_angle + 60, home_angle + 180, home_angle + 300])
            rotate([0, 0, -a]) translate([rm, 0, -0.01]) cylinder(d = bezel_pin_d, h = bezel_pin_depth, $fn = 16);
    }
}

// ------------------------- coupler / spacer ---------------------------
module coupler() {  // local: hex pocket at Z = 0
    difference() {
        cylinder(d = coupler_d, h = cpl_len);
        translate([0,0,-0.01]) cylinder(d = hex_d(nut_af + 2*cpl_nut_clr), h = cpl_pocket, $fn = 6);
        translate([0,0,-0.01]) cylinder(d1 = hex_d(nut_af + 1), d2 = hex_d(nut_af + 2*cpl_nut_clr), h = 0.8, $fn = 6);
        // sliding hex socket for the brass hub, with a lead-in
        translate([0,0,cpl_len - cpl_socket]) cylinder(d = hex_d(hub_af + 2*hub_clr), h = cpl_socket + 1, $fn = 6);
        translate([0,0,cpl_len - 0.8]) cylinder(d1 = hex_d(hub_af + 2*hub_clr), d2 = hex_d(hub_af + 1.6), h = 0.81, $fn = 6);
    }
}
// small ring cut from the real housing: check the gearbox and shaft side before the long print
module fit_test() {
    translate([0, 0, -(gb_z0 - 5)]) intersection() {
        difference() { gearbox_frame(); motor_envelope(); }
        translate([fx0 - 1, fy0 - 1, gb_z0 - 5]) cube([fx1 - fx0 + 2, fy1 - fy0 + 2, guide_h + 6]);
    }
}
module spacer() { tube(spacer_od, bolt_d + 0.4, lip_t); }

// ------------------------- hardware (visual only) ---------------------
module hardware(show_lid = true) {
    color("silver") {
        for (z = [0, brg_w + lip_t]) translate([0,0,z]) tube(brg_od, bolt_d, brg_w);
        translate([0,0,head_under_z - bolt_head_h]) cylinder(d = hex_d(bolt_head_af), h = bolt_head_h, $fn = 6);
        translate([0,0,head_under_z]) cylinder(d = bolt_d, h = bolt_len);
        translate([0,0,boss_len]) tube(16, bolt_d, washer_t);
        for (i = [0, 1]) translate([0,0,brg_w + i*lip_t/2]) tube(12, 8.5, lip_t/2 - 0.05);   // skateboard washers
        translate([0,0,nut_z0]) cylinder(d = hex_d(nut_af), h = nut_h, $fn = 6);
        if (show_lid) for (p = vesa_pts) translate([p[0], p[1], H + lid_t - 6]) tube(5.6, 4, 6);   // M4 inserts
        if (show_lid && center_quarter20) translate([q20_x, q20_y, q20_nut_z0]) rotate([0,0,30]) cylinder(d = hex_d(mount_nut_af), h = mount_nut_h, $fn = 6);
    }
    color("dimgray") {   // motor
        translate([gbx - gb_l/2, gby - gb_w/2, gb_z0]) cube([gb_l, gb_w, gb_t]);
        translate([motor_x0, motor_y, motor_z]) rotate([0,90,0]) cylinder(d = motor_d, h = motor_len);
    }
    color("dimgray") for (p = gb_bosses) translate([p[0], p[1], gb_z0 - gb_boss_h]) cylinder(d = 8, h = gb_boss_h);
    color("silver") translate([0,0,gb_z0 - shaft_len]) linear_extrude(shaft_len) shaft2d();
    color("gold") translate([0,0,hub_z0]) difference() {
        cylinder(d = hex_d(hub_af), h = hub_len, $fn = 6);
        translate([0,0,-1]) cylinder(d = shaft_d, h = hub_len + 2);
    }
    color("seagreen") {   // boards on foam tape
        translate([tray_x0 + tray_wall + brd_clr, -tray_w/2 + tray_wall + brd_clr, floor_t + 2]) cube([brd1[0], brd1[1], 3.5]);
        translate([tray_x0 + tray_wall + brd_clr, -tray_w/2 + 2*tray_wall + brd1[1] + 3*brd_clr, floor_t + 2]) cube([brd2[0], brd2[1], 3]);
    }
    color("royalblue") translate([bat_x0, bat_y0 + clr, floor_t]) cube([bat_l, bat_t, bat_h]);
    color("black") {
        translate([jack_x_out + wall - 0.5, 0, jack_z]) rotate([0,90,0]) cylinder(d = 8, h = 14);
        at_wall(pwr_angle, pwr_z, draft_at(pwr_z)) {
            translate([-wall - 16, -pwr_cut_w/2 + 0.2, -pwr_cut_h/2 + 0.2]) cube([wall + 16 + pwr_proud - pwr_recess, pwr_cut_w - 0.4, pwr_cut_h - 0.4]);
            translate([pwr_proud - pwr_recess, -pwr_flange_w/2 + 0.2, -pwr_flange_h/2 + 0.2]) cube([2, pwr_flange_w - 0.4, pwr_flange_h - 0.4]);
        }
    }
    color("red") at_wall(pwr_angle, pwr_z, draft_at(pwr_z))
        translate([pwr_proud - pwr_recess + 2, 1, -pwr_cut_h/2 + 2]) cube([1.2, pwr_cut_w/2 - 3, pwr_cut_h - 4]);
    if (show_arm_plate) color("black", 0.35) translate([vesa_cx - 50, vesa_cy - 50, H + lid_t]) cube([100, 100, 3]);
}

// ------------------------- layouts ------------------------------------
body_col  = [0.16, 0.18, 0.21];   // dark body
bezel_col = [1.00, 0.78, 0.05];   // high-contrast yellow
plate_col = [0.95, 0.95, 0.93];   // light plate

module assembly(explode = 0, show_lid = true) {
    color(body_col) housing();
    if (show_lid) color(body_col * 1.25) translate([0,0,explode]) lid();
    color(plate_col) translate([0,0,plate_z0 - explode]) plate();
    color(bezel_col) translate([0,0,-0.05 - explode*0.55]) rotate([180,0,0]) bezel();
    color("tomato") translate([0,0,cpl_z0 + explode*0.4]) coupler();
    hardware(show_lid);
}

lid_print_z = H + lid_t;
module lid_print() { translate([0, 0, lid_print_z]) rotate([180, 0, 0]) lid(); }   // rotation, not mirror

if (part == "assembly") assembly();
else if (part == "rear") assembly();
else if (part == "open") assembly(show_lid = false);   // back plate off: see the layout inside
else if (part == "exploded") assembly(45);
else if (part == "section") intersection() { assembly(); translate([-200, -200, -50]) cube([400, 200, 300]); }
else if (part == "housing") housing();
else if (part == "lid") lid_print();
else if (part == "plate") plate();
else if (part == "coupler") coupler();
else if (part == "spacer") spacer();
else if (part == "bezel") bezel();
else if (part == "fit_test") fit_test();
else if (part == "print_all") {   // layout preview: housing and lid each fill most of a 220 mm bed
    housing();
    translate([0, 2*pod_R + 15, 0]) lid_print();
    translate([pod_R + plate_d/2 + 20, 0, 0]) plate();
    translate([pod_R + plate_d/2 + 20, plate_d/2 + bezel_od/2 + 10, 0]) bezel();
    translate([pod_R + 20, -plate_d/2 - 25, 0]) coupler();
    translate([pod_R + 50, -plate_d/2 - 25, 0]) spacer();
}
