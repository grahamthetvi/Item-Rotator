"""Runs the real code.py against pretend hardware:  python3 test_code.py"""
import pathlib
import sys
import types

SRC = (pathlib.Path(__file__).parent / "code.py").read_text()
sys.path.insert(0, str(pathlib.Path(__file__).parent))


class Done(Exception):
    pass


def simulate(presses, until, jam_at=None, settings=()):
    """Returns [(time, AIN1, AIN2, SLP)] with the pin levels as 0 to 1."""
    t = [0]
    pins, log = {}, []

    class DIO:
        def __init__(self, pin): self.pin, self.value_ = pin, False; pins[pin] = self
        def switch_to_input(self, pull): assert pull == "UP"
        def switch_to_output(self, value): self.value_ = value
        @property
        def value(self):
            if self.pin == "D2":
                return not any(a * 1000 <= t[0] < b * 1000 for a, b in presses)
            return self.value_
        @value.setter
        def value(self, v): self.value_ = v

    class PWM:
        def __init__(self, pin, frequency, duty_cycle): self.duty_cycle = duty_cycle; pins[pin] = self

    class ADC:
        reference_voltage = 3.3
        def __init__(self, pin): assert pin == "D0"
        @property
        def value(self):
            amps = 0.95 if jam_at is not None and t[0] >= jam_at * 1000 else 0.25
            return int(amps * 0.2 / 3.3 * 65535)

    def sleep(s):
        log.append((t[0] / 1000, pins["D3"].duty_cycle / 65535, pins["D4"].duty_cycle / 65535, pins["D1"].value))
        t[0] += 7
        if t[0] > until * 1000:
            raise Done

    fake = {
        "board": dict(D0="D0", D1="D1", D2="D2", D3="D3", D4="D4"),
        "digitalio": dict(DigitalInOut=DIO, Pull=types.SimpleNamespace(UP="UP")),
        "pwmio": dict(PWMOut=PWM), "analogio": dict(AnalogIn=ADC),
        "supervisor": dict(ticks_ms=lambda: t[0]), "time": dict(sleep=sleep),
    }
    saved = {k: sys.modules.get(k) for k in fake}
    for k, v in fake.items():
        sys.modules[k] = types.ModuleType(k)
        sys.modules[k].__dict__.update(v)
    src = SRC
    for old, new in settings:
        assert old in src
        src = src.replace(old, new, 1)
    try:
        exec(compile(src, "code.py", "exec"), {"__name__": "__main__"})
    except Done:
        pass
    finally:
        for k, v in saved.items():
            if v is None: sys.modules.pop(k)
            else: sys.modules[k] = v
    return log


def way(row):
    _, a, b, awake = row
    return 0 if not awake else (1 if a > b else -1)


def moves(log):
    out = []
    for row in log:
        if not out or out[-1][1] != way(row):
            out.append((row[0], way(row)))
    return out


m = moves(simulate([(1, 1.2), (10, 10.2)], 20))
assert [d for _, d in m] == [0, 1, 0, -1, 0], m
assert 7.0 < m[2][0] - m[1][0] < 7.3 and abs((m[4][0] - m[3][0]) - (m[2][0] - m[1][0])) < 0.05, m
log = simulate([(1, 1.2)], 4)
assert log[0][1:] == (0, 0, False)                                    # motor off at power-on
assert log[-1][1] == 1 and log[-1][2] == 0 and log[-1][3]             # full forward
first = next(r for r in log if r[3])
assert first[1] == 1 and 0.55 < first[2] < 0.65                       # starts gently
m = moves(simulate([(1, 1.2)], 6, jam_at=3))
assert m[-1][1] == 0 and m[-1][0] < 3.4, m                            # jam stop reaches the motor
m = moves(simulate([(1, 1.2)], 9, jam_at=3, settings=[("JAM_STOP = True", "JAM_STOP = False")]))
assert m[-1][0] > 8, m
m = moves(simulate([(1, 1.2)], 4, settings=[("SWAP_DIRECTION = False", "SWAP_DIRECTION = True")]))
assert m[1][1] == -1
m = moves(simulate([(1, 1.2)], 14, settings=[("SPEED = 1.0 ", "SPEED = 0.7 ")]))
assert 10 < m[2][0] - m[1][0] < 10.5, m                               # slower, but the same half turn
print("All code.py tests passed")
