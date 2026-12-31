# Switch-Adapted DIY Item Rotator — v2.2 "Pod"

A 3D-printable rotator worked by an assistive switch, for pouring, presenting and tipping. It bolts onto a **VESA 75 monitor arm** such as the Suptek, or a 1/4"-20 camera or AbleNet arm.

**Each press of the student's switch does the next thing: forward → stop → backward → stop → forward…**

Forward stops by itself after about half a turn. Backward stops by itself where it started. So a student can pour with one press and bring the cup back up with the next, without timing anything.

![Front](renders/front.png)

> **Not yet built.** This version has been checked on the computer only. Print the two small test parts first (section 5), and do the first run with an empty cup and an adult's hand near the power switch.
>
> **Don't print v2 or v2.1 files.**

---

## 1. The motor

This version is set up for a **JGY-370 worm gearmotor, 6 V, 6 RPM**, with a 6 mm shaft that is flat on one side and comes out of one side only.

On 3 AAs, expect roughly:

| Movement | Time |
|---|---|
| Quarter turn (cup on its side) | 3½ seconds |
| Half turn (cup upside down) | 7 seconds |
| Full turn | 13–14 seconds |

It slows a little with a heavy cup or tired batteries. A 1 lb cup held 6 cm off-centre needs about 3 kg·cm. One seller rates this motor at 15.

**Check yours with a ruler before the long prints.** The maker's drawing I used is for a faster JGY-370. The gearbox should be the same, but `fit_test` only checks part of it.

| Measure | Should be |
|---|---|
| Gearbox, long side × short side | 46 × 32 mm |
| Gearbox depth, flat shaft face to back | 22–23 mm |
| Shaft tip to the **flat** gearbox face (not the round bumps) | 16 mm |
| Flat shaft face to the furthest side of the round can | about 25 mm, **no more than 25.5** |
| Can length, not counting the metal tabs | 34 mm or less |

If any are off by more than half a millimetre, change them in the [parameter guide](PARAMETER_GUIDE.md#24-motor-and-gearbox) and export the parts again.

---

## 2. Parts

| Item | Details | Qty | Approx. cost |
|---|---|:---:|:---:|
| Motor | JGY-370, 6 V, 6 RPM, 6 mm D-shaft | 1 | have it |
| **Brass hex hub** | 12 mm hex, **6 mm bore, 18 mm long**, with set screw | 1 | $2 |
| **Controller** | Adafruit Trinket M0 (product 3500) | 1 | $9 |
| **Motor driver** | Adafruit DRV8833 breakout (product 3297) | 1 | $6 |
| **Resettable fuse** | About 0.75 A hold | 1 | $0.50 |
| Power switch | **KCD1** on/off rocker, 21 × 15 mm face, about 19 × 13 mm hole | 1 | $0.60 |
| Switch jack | 3.5 mm mono panel jack | 1 | $1.20 |
| Battery holder | 3×AA flat, with leads (about 48 × 58 × 16 mm) | 1 | $1.80 |
| Batteries | AA **alkaline** | 3 | $2.25 |
| Bearings | 608 (8 × 22 × 7 mm) | 2 | $2.50 |
| **Bearing washers** | Skateboard axle washers ("speed rings"), about 12 × 8.5 × 1 mm | 2 | $2 |
| Resistor | 1 kΩ, any small type | 1 | $0.10 |
| Axle | M8 × 30 hex bolt, M8 nyloc nut, M8 washer | 1 each | $1 |
| Arm inserts | M4 heat-set inserts | 4 | $1 |
| Lid screws | M3 × 8–10 self-tapping | 4 | $0.40 |
| Filament | PETG: dark body, yellow bezel, light plate | up to 370 g | $7 |
| Small supplies | Hook-and-loop, foam tape, epoxy, medium threadlocker, 1.75 mm filament scraps, wire | — | $5 |
| Optional | 1/4"-20 nut, for a camera or AbleNet arm | 1 | $0.25 |
| | | **Total** | **about $40, plus the motor** |

Prices are estimates. **Don't buy a KCD11 rocker.** It looks alike but is smaller, and would fall through the hole.

---

## 3. Wiring

```
Battery (+) ─► fuse ─► rocker ─┬─► Trinket  BAT
                               └─► DRV8833  motor power (+)
Battery (−) ───────────────────┬─► Trinket  GND
                               └─► DRV8833  GND
```

| From | To |
|---|---|
| Trinket **1** | DRV8833 **SLP** |
| Trinket **3** | DRV8833 **AIN1** |
| Trinket **4** | DRV8833 **AIN2** |
| Trinket **2** | Jack **tip** |
| Trinket **GND** | Jack **sleeve** |
| DRV8833 **AOUT 1** and **AOUT 2** | Motor (either way round) |
| DRV8833 **AS** | 1 kΩ resistor, then Trinket **0** (this is the jam stop) |

- The student's switch now carries only a tiny signal, not the motor's current.
- **AS** is a labelled hole beside BOUT. Leave the two small jumpers on the back of that board **open**, or the jam stop can't work.
- Check battery + and − before switching on.
- Have someone comfortable with soldering do or check this step.

### How long do batteries last?
- **Turning:** thousands of pours per set. The motor draws about 0.25 A, and only while moving.
- **Left switched on:** the controller uses power even when nothing moves. My estimate is **about a week**, but I couldn't find a published figure. **Switch the rocker off at the end of each day.**
- Use alkaline cells. Rechargeables start at a lower voltage, so the controller may cut out early.

---

## 4. Set up the controller (once)

1. Install CircuitPython **7 or newer** on the Trinket M0, following [Adafruit's guide](https://learn.adafruit.com/adafruit-trinket-m0-circuitpython-arduino).
2. The board shows up on your computer like a USB stick named **CIRCUITPY**.
3. Copy **both** files onto it: [`firmware/code.py`](firmware/code.py) and [`firmware/press_logic.py`](firmware/press_logic.py).

To change how it behaves, open `code.py` in any text editor:

| Setting | Starts at | What it does |
|---|:---:|---|
| `RUN_LIMIT_S` | 7.0 | How far forward goes. 7 = half turn, 3.5 = quarter, 14 = full |
| `RETURN_TRIM` | 1.0 | If the plate comes back too far, try 1.05. Not far enough, try 0.95 |
| `IGNORE_REPEAT_S` | 0.3 | Ignores a second press this soon after the first. Raise it if a student's hand bounces |
| `SPEED` | 1.0 | Try 0.7 for slower. The distance stays about the same |
| `RAMP_S` | 0.4 | How gently it starts |
| `SWAP_DIRECTION` | False | Set to True if "forward" goes the wrong way |
| `JAM_AMPS` | 0.4 | How hard the motor may work before it stops |

**How it behaves**
- It always starts stopped, and the first press goes forward.
- Holding the switch down counts as one press.
- If a student stops a pour partway, the next press comes back to the start and stops there. It won't swing past and spill on the other side.
- After a jam it stops, and the next press goes the other way.

### Line up "upright"
The controller judges position by **time**, so it drifts a little. This motor's gears lock, so you can't turn the plate by hand. To set it:

1. Turn the rocker **off**.
2. **Hold the student's switch down**, turn the rocker **on**, count to 4, then let go.
3. Now the plate moves only while the switch is held. Each hold goes the opposite way to the last.
4. When the plate's nub lines up with the raised home mark, let go and turn the rocker off and on. That spot is now "upright".

**The controller treats wherever the plate is at power-on as upright.** If it was switched off mid-pour, line it up again before using it.

### Set the jam stop
Do this once, with the real motor and the back off.

1. In `code.py`, set `SHOW_CURRENT = True`, and watch the numbers over USB with a serial monitor such as [Mu](https://codewith.mu). The rocker must be on too.
2. Run the heaviest cup you'll use, both ways. Note the highest number.
3. Set `JAM_AMPS` to about **1½ times** that number. For example, 0.15 becomes 0.23.
4. Test it by pressing a folded towel, **not a hand**, against the plate's edge. It should stop.
5. If it stops during normal pours, raise `JAM_AMPS` a little. Then set `SHOW_CURRENT` back to False.

---

## 5. Printing

**Print these two first:**
1. [`fit_test.stl`](stl/fit_test.stl): your gearbox should drop in and sit flat, with the shaft pointing down and the can in the curved notch.
2. [`coupler.stl`](stl/coupler.stl): the brass hub should slide in smoothly with very little wobble. The M8 nut should need a firm push.

`fit_test` is unchanged from v2.1, so one you already printed is fine.

If either is tight or loose, adjust `gb_clr`, `hub_clr` or `cpl_nut_clr` before the long prints.

| Part | Which side down | Infill | Walls | Colour |
|---|---|:---:|:---:|---|
| [`housing`](stl/housing.stl) | Front face | 20% | 4 | Dark |
| [`lid`](stl/lid.stl) | Back face | 25% | 4 | Dark |
| [`plate`](stl/plate.stl) | Velcro face | 30% | 4 | Light |
| [`bezel`](stl/bezel.stl) | Flat side, arrows up | 100% | 3 | Bright yellow |
| [`coupler`](stl/coupler.stl) | Nut pocket (the shallower hex, 10 mm deep) | 100% | 5 | Any |

It's designed to print without supports, in 0.2 mm layers. **The bolt hole in the plate is closed by one thin layer. Push the bolt through to open it.** The camera-arm hole in the lid has one too.

`spacer.stl` is only a backup, in case you can't get the metal washers. The housing and lid each need most of a 220 mm bed.

---

## 6. Assembly

![Back plate off](renders/open.png)

**Axle**
1. Press one bearing into the front. From inside, drop in the **two metal washers**, then press in the second bearing.
2. Glue the bolt's head into the plate's hex pocket with **epoxy**, so the plate can't wobble. Let it set.
3. Push the bolt through both bearings. Add the large M8 washer.
4. Put a small drop of **medium threadlocker** on the bolt threads, keeping it off the plastic. Tighten the nut **until the wobble just disappears, then stop**. Snug, not hard: too tight crushes the plastic. Let the threadlocker cure for a day, because it's what stops the nut loosening when the plate reverses.
5. The plate should spin freely, with about 1.4 mm of bolt showing past the nut.
6. Press the coupler onto the nut with a little epoxy. Keep epoxy out of the bearing.

**Motor**

7. Slide the brass hub onto the motor shaft with its set screw nearest the gearbox. Leave it **3 mm from the flat gearbox face**, about 1 mm clear of the round bosses.
8. Tighten the set screw onto the shaft's flat side. It shouldn't stick out more than about 3 mm.
9. Lower the motor in from the back so the hub slides into the coupler. Turn the plate slightly to line them up.

**Electronics**

10. Push the rocker in from outside until it clicks, with its ON side by the raised dot. Fit the jack in the tail.
11. Stick the two boards in their tray with foam tape and wire them up. Keep wires away from the coupler.
12. **Test with the back off** before closing: forward, stop, backward, stop, both automatic stops, and the jam stop.

**Close up**

13. Put foam tape on the lid's two pads. Set the lid in place and drive the four M3 screws in through the sides.
14. Glue the bezel on, using three short bits of 1.75 mm filament as locating pins.

**To change batteries:** take out the 4 side screws and pull the pod forward. The back plate stays on the arm.

---

## 7. On the Suptek arm

1. Melt the four M4 inserts into the back plate with a soldering iron.
2. Screw on the arm's quick-release plate using its **75 × 75** holes. Screws may go up to 12 mm deep.
3. **The arm will rise to its top stop.** It's built for at least 4.4 lb, and this is far lighter. Set the arm's tension to minimum, leave it at the top, and set the height with the pole clamp.

![Back with arm plate](renders/rear_with_arm_plate.png)

For a camera or AbleNet arm, slide the 1/4"-20 nut into the side of the round boss inside the lid before closing it.

---

## 8. Safety

- **It keeps moving after the student lets go.** It stops on the next press, or by itself after about 7 seconds. Keep an adult nearby.
- **Pinch risk.** The jam stop acts after about a quarter of a second of hard pushing, or a bit over half a second if it was already blocked when it started. **It's a backup, not a guarantee.** It can't feel a light touch: at the starting setting it reacts to a push of very roughly 7 lb at the plate's edge, and the motor can reach about 17 lb before it stops. Setting it for your cup (section 4) makes it more sensitive. Keep fingers, hair, sleeves and lanyards clear.
- **To stop at once,** use the red rocker.
- **No hot liquids.** Start with an empty cup, then dry items, then cold water.
- The pod is **not waterproof**. Keep it above and to the side of the pour, and wipe up spills straight away.
- The fuse is there for wiring faults. It may not trip in an ordinary jam.

---

## 9. Low-vision and tactile features

- Dark body, bright yellow ring, light plate.
- Raised two-headed arrows show that the plate turns both ways.
- A raised home mark on the ring and a nub on the plate line up when it's upright.
- Raised ring around the switch jack, and a raised dot by the ON end of the rocker.

There's no sound or light to tell a student which way the next press will go. A beep or vibration could be added later.

---

## 10. What changed

| Version | Change |
|---|---|
| **v2.2** | Tuned for the 6 V, 6 RPM motor. Half-turn stop and return to start. Jam stop. Line-up mode. Metal washers and a deeper bolt for a stronger axle. No holes that print in mid-air |
| v2.1 | Matched the maker's motor drawing. Brass hub instead of a loose plastic coupler. Press pattern: forward, stop, backward, stop |
| v2 | Teardrop shape and VESA mount |

Size: **128 × 144 mm across and 82 mm deep, or 92 mm with the plate.**

Sources: [ASLONG/Seeed JGY-370 drawing](https://media.digikey.com/pdf/data%20sheets/seeed%20technology/108990007_web.pdf) · [Bringsmart speed and torque table](https://www.bringsmart.com/products/bringsmart-srjgy-370-jgy-370-0.7-260rpm-worm-gear-electric-motor-0.3-20kg.cm-dc-6v-24-volt-12v-dc-gear-motor.html) · [Pololu 3-AA holder](https://pololu.com/product/142/specs) · [KCD1 rocker hole](https://www.chinadaier.com/kcd1-101-12v-dc-20a-mini-rocker-switch/) · [Trinket M0 pins](https://learn.adafruit.com/adafruit-trinket-m0-circuitpython-arduino/pinouts) · [DRV8833 guide](https://learn.adafruit.com/adafruit-drv8833-dc-stepper-motor-driver-breakout-board)
