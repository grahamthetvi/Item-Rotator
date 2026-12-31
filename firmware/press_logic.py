"""Press logic for the item rotator. No hardware here, so it can be tested on any computer.

One press = forward, next = stop, next = backward, next = stop, and so on.
Backward stops by itself where the plate started, so a cup comes back to about upright.
All times are in milliseconds.
"""

STOP, FORWARD, BACKWARD = 0, 1, -1
WRAP = 1 << 29      # the board's millisecond clock starts over after about 6 days


def elapsed(now, then):
    return (now - then) % WRAP


class PressCycle:
    def __init__(self, run_limit_ms, ignore_repeat_ms=300, return_trim=1.0,
                 jam_amps=None, settle_ms=30, line_up_ms=3000, jam_ms=250, start_grace_ms=400):
        self.run_limit_ms = run_limit_ms          # how far forward goes, in full-speed running time
        self.ignore_repeat_ms = ignore_repeat_ms  # ignore a second press this soon after the first
        self.return_trim = return_trim            # above 1 = backward runs shorter
        self.jam_amps = jam_amps                  # None = no jam stop
        self.settle_ms = settle_ms                # the switch must be steady this long to count
        self.line_up_ms = line_up_ms              # held this long at power-on = line-up mode
        self.jam_ms = jam_ms                      # this long over jam_amps = a jam
        self.start_grace_ms = start_grace_ms      # current jumps when a motor starts: don't look yet

        self.moving = STOP
        self.next_way = FORWARD
        self.position = 0.0        # full-speed running time away from the starting point
        self.line_up = False
        self.jammed = False        # True after a jam, until the next start

        self._steady = True        # assume held at power-on: must be released before it counts
        self._raw = True
        self._raw_since = None
        self._power_on = None
        self._released_once = False
        self._last_press = None
        self._started = None
        self._last_now = None
        self._over_since = None

    def update(self, pressed, now, power=1.0, amps=0.0):
        """Call often. power = motor power since the last call (0 to 1). Returns the direction."""
        if self._power_on is None:
            self._power_on = self._raw_since = self._last_now = now
        self._track(elapsed(now, self._last_now) * power)
        self._last_now = now
        self._read_switch(pressed, now)
        self._check_limits(now, amps)
        return self.moving

    # ---- where is the plate? ----
    def _track(self, travel):
        if self.moving == FORWARD:
            self.position += travel
        elif self.moving == BACKWARD:
            self.position -= travel * self.return_trim

    # ---- the student's switch ----
    def _read_switch(self, pressed, now):
        if not pressed:
            self._released_once = True
        elif not self._released_once and elapsed(now, self._power_on) >= self.line_up_ms:
            self.line_up = True
        if pressed != self._raw:
            self._raw = pressed
            self._raw_since = now
        elif pressed != self._steady and elapsed(now, self._raw_since) >= self.settle_ms:
            self._steady = pressed
            if self.line_up:
                # line-up mode: move only while held, and swap direction each time
                if pressed:
                    self._go(now)
                elif self.moving != STOP:
                    self._stop()
            elif pressed:
                self._press(now)

    def _press(self, now):
        if self._last_press is not None and elapsed(now, self._last_press) < self.ignore_repeat_ms:
            return
        self._last_press = now
        if self.moving == STOP:
            self._go(now)
        else:
            self._stop()

    # ---- automatic stops ----
    def _check_limits(self, now, amps):
        if self.moving == STOP:
            return
        if self.jam_amps is not None and elapsed(now, self._started) >= self.start_grace_ms:
            if amps < self.jam_amps:
                self._over_since = None
            elif self._over_since is None:
                self._over_since = now
            elif elapsed(now, self._over_since) >= self.jam_ms:
                self._stop()
                self.jammed = True
                return
        if self.line_up:
            return
        if self.moving == FORWARD and self.position >= self.run_limit_ms:
            self._stop()
        elif self.moving == BACKWARD and self.position <= 0:
            self.position = 0.0
            self._stop()

    def _go(self, now):
        self.moving = self.next_way
        self.jammed = False
        self._started = now
        self._over_since = None

    def _stop(self):
        self.next_way = -self.moving      # next time, go the other way
        self.moving = STOP
