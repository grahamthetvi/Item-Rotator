# Switch-Adapted Item Rotator v2.2 "Pod" — Parameter Guide

Model file: [`item_rotator.scad`](item_rotator.scad)

This guide covers every parameter in OpenSCAD's **Customizer** (`Window → Customizer`), with ready-made presets for common mounting arms.

---

## 1. Mounting presets

The **back plate (lid)** is the mounting interface. It always has the VESA 75 pattern. The 1/4"-20 captive nut is optional (`center_quarter20`).

```
        back plate, seen from behind
    ┌───────────────────────────────────┐
    │   ◉                       ◉       │   ◉ = M4 heat-set insert (VESA 75 × 75)
    │                                   │
    │             + axis                │
    │                                   │
    │   ◉           ●           ◉       │   ● = 1/4"-20 captive nut (40 mm below the axis)
    └───────────────────────────────────┘
```

The 1/4"-20 nut sits off-centre because the gearbox fills the space behind the axis.

### Preset 0 (default): Suptek single monitor arm / any VESA 75 or 100 arm
```openscad
vesa_pitch       = 75;    // use the 75 x 75 holes on the arm's quick-release plate
vesa_insert_d    = 5.6;   // pilot for M4 heat-set inserts (match your insert)
vesa_hole_depth  = 12;    // M4 x 10-12 screws
center_quarter20 = true;  // keeps the camera-arm option too
```
The Suptek plate also has 100 × 100 holes, but the pod is too small for that pattern, so use the 75 × 75 holes. The arm's spring will lift a load this light to its top stop; see README section 7.

### Preset A: AbleNet Universal Mounting Arm / Slim Armstrong / camera "magic" arm (1/4"-20 stud)
```openscad
center_quarter20 = true;
mount_thread_d   = 6.35;
mount_nut_af     = 11.11;  // 7/16" across flats
mount_nut_h      = 5.6;
mount_screw_room = 8;      // studs up to ~12 mm (4 mm skin + nut + room)
```

### Preset B: Metric M6 arm or bracket
```openscad
center_quarter20 = true;   // the same boss takes an M6 nut
mount_thread_d   = 6.0;
mount_nut_af     = 10.0;
mount_nut_h      = 5.0;
```

### Preset C: VESA only (clean back)
```openscad
center_quarter20 = false;
```

### Preset D: Dual Lock / Velcro to a tray
Stick Dual Lock to the flat back plate. No change to the model is needed.

---

## 2. Parameter reference

### 2.1 View and part (`part`)
| Value | Shows | Use |
|---|---|---|
| `assembly` | The full pod with hardware | Fit check |
| `rear` | The same assembly, for back views | Check the VESA layout (set `show_arm_plate = true` to see a 100 mm arm plate) |
| `open` | The assembly with the back plate off | See the motor, battery and boards |
| `exploded` | Lid, bezel, plate and coupler pulled apart | Assembly reference |
| `section` | Cut through the axis and motor | Check the bearing, coupler and motor stack |
| `housing` | Body, front face down | Export `housing.stl` |
| `lid` | Back plate, back face down | Export `lid.stl` |
| `plate` | Turntable, velcro face down | Export `plate.stl` |
| `bezel` | Contrast ring, arrows up | Export `bezel.stl` |
| `coupler` | M8 nut to brass hub coupler | Export `coupler.stl` |
| `fit_test` | Small ring cut from the real housing | **Print first** to try your motor |
| `spacer` | Backup for the two metal bearing washers | Export `spacer.stl` |
| `print_all` | Every printable part laid out | Overview. The housing and lid each need their own 220 mm bed |

### 2.2 Pod shape
| Parameter | Default | Description |
|---|---|---|
| `pod_R` | 61.5 | Drum outer radius at the back. The VESA 75 square plus its bosses needs about 61. |
| `pod_tail_r` | 30 | Tail outer radius at the back |
| `pod_draft` | 2.5 | How much bigger the front outline is than the back, per side. Gives a moulded look. |
| `front_round` | 8 | Front edge fillet. It prints as a 45° chamfer blending into a curve, so it needs no support. |
| `rear_round` | 3 | Back edge fillet on the lid |
| `seam_groove` | 0.8 | V-groove where the body meets the lid |

The tail's centre (`pod_tail_x`) is **worked out from the motor measurements**, so the tail always hides the motor and its wiring room.

### 2.3 Mount
| Parameter | Default | Description |
|---|---|---|
| `vesa_pitch` | 75 | VESA hole spacing |
| `vesa_cx`, `vesa_cy` | 0, 0 | VESA pattern centre (default: on the plate's axis, so the load sits centred on the arm) |
| `vesa_insert_d` | 5.6 | Pilot hole for the M4 heat-set inserts |
| `vesa_hole_depth` | 12 | Hole depth from the back face |
| `vesa_boss_d` | 9 | Boss diameter |
| `center_quarter20` | true | Add the 1/4"-20 captive nut boss |
| `q20_x`, `q20_y` | 0, −40 | Where the nut sits on the back |
| `mount_thread_d` / `mount_nut_af` / `mount_nut_h` | 6.35 / 11.11 / 5.6 | Thread, nut across flats, nut thickness |
| `mount_screw_room` | 8 | Room past the nut for a long stud |
| `show_arm_plate` | false | Shows a ghost 100 × 100 arm plate (preview only) |

### 2.4 Motor and gearbox
Defaults come from the maker's drawing of the JGY-370. **Measure yours**, because sellers vary.

Hold the motor with the **shaft pointing at you and the round can hanging down**:

| Parameter | Default | What to measure |
|---|:---:|---|
| `gb_l` | 46 | Gearbox height, top to bottom |
| `gb_w` | 32 | Gearbox width, side to side |
| `gb_t` | 22.5 | Gearbox depth, flat front face to back |
| `shaft_len` | 16 | Shaft tip back to the **flat** gearbox face, not the round bosses |
| `shaft_off_x` | 8 | How far the shaft sits above the gearbox's middle |
| `shaft_off_y` | 0 | Shaft left or right of the middle (+ = right) |
| `motor_off_y` | 2.2 | Can left or right of the middle (+ = right). The opening fits either side |
| `motor_off_z` | 1.7 | How far the can's centre sits behind the gearbox's mid-depth |
| `motor_d` / `motor_len` | 24.4 / 34 | Can width and length |
| `motor_term` | 8 | Room for wires behind the can |
| `gb_boss_d` / `gb_boss_h` | 8.6 / 2.1 | Room for the four round bosses, and how far they stand out |
| `gb_boss_px` / `gb_boss_py` / `gb_boss_end` | 33 / 18 / 6 | Boss spacing, and distance from the top edge |
| `gb_clr` | 0.2 | Gap around the gearbox, per side. Less means less wobble |

`shaft_d` and `shaft_flat` only affect the preview. The brass hub does the gripping.

### 2.5 Bearings and axle
| Parameter | Default | Description |
|---|:---:|---|
| `brg_od` / `brg_w` / `brg_fit` | 22 / 7 / 0.10 | 608 bearing size, and pocket clearance. Raise `brg_fit` to 0.15–0.20 if it prints tight |
| `lip_t` | 2 | Gap between the bearings, filled by two 1 mm metal washers |
| `bolt_len` | 30 | M8 × 30 bolt |
| `bolt_head_sink` | 1.2 | Seats the bolt head deeper, so it shows past the nut |
| `bolt_head_clr` | 0.05 | Gap around the bolt head, per side. It's glued in |
| `nut_af` / `nut_h` / `washer_t` | 13 / 8 / 1.6 | M8 nyloc nut and washer |
| `bridge_skin` | 0.2 | Thin layer that closes a hole above a pocket. Match your layer height |

### 2.5b Coupler and brass hub
| Parameter | Default | Description |
|---|:---:|---|
| `hub_af` / `hub_len` | 12 / 18 | Brass hub width across flats, and length |
| `hub_clr` | 0.08 | Gap around the hub, per side. Less means less wobble |
| `hub_engage` | 11 | How far the hub sits in the coupler. The set screw stays outside |
| `hub_gap` | 3 | Hub to the flat gearbox face |
| `hub_end_gap` | 1 | Free space at the hub's end |
| `cpl_nut_clr` | 0.05 | Gap around the M8 nut, per side. It's a push fit, then glued |

### 2.5c Electronics tray
| Parameter | Default | Description |
|---|:---:|---|
| `brd1` / `brd2` | 27 × 15.3 / 26 × 18 | Trinket M0 and DRV8833 board sizes |
| `brd_clr` / `brd_h` | 0.4 / 14 | Gap around the boards, and height kept free |
| `tray_x0` / `tray_h` / `tray_wall` | 20 / 5 / 1.5 | Tray position, wall height and thickness |

### 2.6 Battery
| Parameter | Default | Description |
|---|---|---|
| `bat_l` / `bat_t` / `bat_h` | 48 / 15.5 / 58 | 3×AA holder size (it stands on edge) |
| `bat_x_centre` | 0 | Slides the battery along the drum |
| `bat_wall` / `bat_ret_h` | 2 / 25 | Cradle wall thickness and height |

### 2.7 Housing and lid
| Parameter | Default | Description |
|---|---|---|
| `wall` / `floor_t` | 3 / 3 | Side wall and front wall |
| `lid_t` | 4 | Back plate thickness. This is also the skin in front of the 1/4"-20 nut. |
| `lid_tab_angles` | [70, −70, 115, −115] | Directions of the four side screws |
| `lid_tab_w` / `lid_tab_t` / `lid_tab_h` | 10 / 7 / 12 | Size of the screw tabs on the lid |
| `screw_pilot` / `screw_clear` | 2.6 / 3.4 | M3 pilot and clearance holes |
| `lip_w` | 1.6 | Lid locating lip |
| `pad_gap` | 1.0 | Gap above the gearbox and battery under the lid. Fill it with foam tape. |

### 2.8 Switch jack and power switch
| Parameter | Default | Description |
|---|---|---|
| `jack_panel_t` | 2 | Wall left under the jack nut |
| `jack_hole_d` / `jack_z` | 6.5 / 18 | 3.5 mm jack hole and height (on the tail tip) |
| `jack_seat_d` / `jack_ring_w` / `jack_ring_h` | 11 / 2.5 / 1.5 | Flat nut seat, and the raised tactile ring around it |
| `pwr_angle` / `pwr_z` | −90 / 30 | Rocker position around the drum, and its height |
| `pwr_cut_w` / `pwr_cut_h` | 19.2 / 13.2 | Panel cutout for a **KCD1** rocker, not the smaller KCD11 |
| `pwr_flange_w` / `pwr_flange_h` | 21.6 / 15.6 | Recess for the rocker's bezel flange |
| `pwr_recess` / `pwr_proud` / `pwr_surround` | 2.5 / 4 / 2.5 | Recess depth, how far the surround stands out, and its rim width |
| `pwr_panel_t` | 2 | Wall the rocker clips into |
| `pwr_on_dot` | true | Raised dot marking the ON end |

### 2.9 Plate
| Parameter | Default | Description |
|---|---|---|
| `plate_d` / `plate_t` | 90 / 4 | Plate diameter and thickness |
| `hub_d` / `hub_ext` / `ring_h` | 26 / 5 / 1 | Hub, and the stand-off ring onto the inner race |
| `slots`, `slot_len`, `slot_w`, `slot_r` | true, 26, 4, 36 | Strap slots for a 1" strap |
| `plate_index` / `index_angle` | true / 90 | Tactile nub on the rim, and its angle |

### 2.10 Bezel ring
| Parameter | Default | Description |
|---|---|---|
| `bezel_id` / `bezel_od` / `bezel_t` | 96 / 114 / 2.4 | Ring size |
| `bezel_feature_h` | 1.2 | Height of the raised arrows and home mark |
| `bezel_arrows` | 3 | Number of two-headed arrows |
| `home_angle` | 90 | Home mark position (match `index_angle`) |
| `bezel_pin_d` / `bezel_pin_depth` | 1.9 / 1.6 | Holes for the 1.75 mm filament locating pins |

---

## 3. Built-in fit checks

OpenSCAD stops with a message in the Console if a parameter change makes the parts collide.

**Mechanism**
1. The axle bolt shows at least 1 mm past the nut, without reaching the coupler floor or the brass hub, and enough plastic is left under its head.
2. The coupler clears the gearbox frame, and its wall isn't too thin around the hub.
3. The hub grips at least 8 mm of shaft, clears the gearbox bosses, and leaves room for its set screw.
4. The motor can clears the lid, and its saddle clears the battery.
5. The jack and rocker walls are thin enough to fasten.

**Everything fits inside the pod**

6. Gearbox frame, battery cradle, motor and wiring room, and electronics tray.
7. VESA bosses clear the gearbox, battery and electronics.
8. The 1/4"-20 boss clears the gearbox, VESA bosses and power switch.
9. The bezel stays on the flat front face and clears the plate.

If you change the VESA pattern or the motor size, a failed check names what to change, for example *"VESA boss outside the pod - grow pod_R or move vesa_cx"*.
