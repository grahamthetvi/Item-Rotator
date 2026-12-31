# Item Rotator controller: Adafruit Trinket M0 (CircuitPython 7 or newer) + Adafruit DRV8833
#
# Copy code.py AND press_logic.py onto the board's CIRCUITPY drive.
# One press = forward, next = stop, next = backward, next = stop.
# Backward stops by itself where the plate started.

# ---------------- SETTINGS YOU CAN CHANGE ----------------
RUN_LIMIT_S = 7.0       # forward stops by itself after this long: about half a turn with a
                        # 6 V, 6 RPM motor on 3 AAs. 14 = full turn, 3.5 = quarter turn
RETURN_TRIM = 1.0       # if the plate comes back too far, try 1.05. Not far enough, try 0.95
IGNORE_REPEAT_S = 0.3   # ignore a second press this soon after the first; raise it for
                        # a student whose hand bounces on the switch
SPEED = 1.0             # 1.0 = full speed. Try 0.7 for slower (never below 0.4)
RAMP_S = 0.4            # time to speed up gently (0 = start at once)
SWAP_DIRECTION = False  # True if the first press turns the plate the wrong way

JAM_STOP = True         # needs the wire from AS on the motor board to pin 0
JAM_AMPS = 0.4          # stop if the motor works harder than this. See README, "Set the jam stop"
SHOW_CURRENT = False    # True prints the live current, for choosing JAM_AMPS
# ---------------------------------------------------------

import time

import analogio
import board
import digitalio
import pwmio
import supervisor

from press_logic import BACKWARD, STOP, PressCycle, elapsed

SENSE_OHMS = 0.2                               # the small resistor marked "R20" on the DRV8833 board
FULL = 65535

switch = digitalio.DigitalInOut(board.D2)      # switch jack: D2 and GND
switch.switch_to_input(pull=digitalio.Pull.UP)

driver_on = digitalio.DigitalInOut(board.D1)   # DRV8833 SLP
driver_on.switch_to_output(value=False)

in1 = pwmio.PWMOut(board.D3, frequency=20000, duty_cycle=0)   # DRV8833 AIN1
in2 = pwmio.PWMOut(board.D4, frequency=20000, duty_cycle=0)   # DRV8833 AIN2

sense = analogio.AnalogIn(board.D0)            # DRV8833 AS, through a 1k resistor


def drive(direction, power):
    """The active pin stays high and the other is pulsed: full power = other pin fully low."""
    if direction == STOP:
        in1.duty_cycle = 0
        in2.duty_cycle = 0
        driver_on.value = False                # the worm gear holds the plate still
        return
    if SWAP_DIRECTION:
        direction = -direction
    off_part = int(FULL * (1.0 - power))
    if direction == BACKWARD:
        in1.duty_cycle = off_part
        in2.duty_cycle = FULL
    else:
        in1.duty_cycle = FULL
        in2.duty_cycle = off_part
    driver_on.value = True


def motor_amps():
    """Third-highest of 12 quick readings: sees the real current, ignores one-off spikes."""
    readings = sorted([sense.value for _ in range(12)])
    return readings[-3] / FULL * sense.reference_voltage / SENSE_OHMS


speed = min(1.0, max(0.4, SPEED))
cycle = PressCycle(int(RUN_LIMIT_S * 1000), int(IGNORE_REPEAT_S * 1000), RETURN_TRIM,
                   JAM_AMPS if JAM_STOP else None)
direction = STOP
power = 0.0
started = last_print = supervisor.ticks_ms()
drive(STOP, 0)

while True:
    now = supervisor.ticks_ms()
    amps = motor_amps() if direction != STOP else 0.0
    new = cycle.update(not switch.value, now, power, amps)
    if new != direction:
        direction = new
        started = now
        if cycle.jammed:
            print("Jam stop")
    if direction == STOP:
        power = 0.0
    else:
        ramp = 1.0 if RAMP_S <= 0 else min(1.0, elapsed(now, started) / (RAMP_S * 1000))
        power = speed * (0.4 + 0.6 * ramp)
        if SHOW_CURRENT and elapsed(now, last_print) >= 250:
            last_print = now
            print("motor amps:", round(amps, 2))
    drive(direction, power)
    time.sleep(0.005)
