"""Run on a computer:  python3 test_press_logic.py"""
from press_logic import PressCycle, WRAP, STOP, FORWARD as F, BACKWARD as B


def run(presses, until, clock0=0, amps=None, **kw):
    """presses = [(down, up), ...] in seconds. amps(t, direction) = pretend motor current.
    Returns the controller and [(time, direction)] at each change."""
    kw.setdefault("jam_amps", 0.6)
    c, out, d = PressCycle(kw.pop("limit", 7000), **kw), [], None
    low = high = 0
    for i in range(int(until * 200)):
        t = i / 200
        a = amps(t, d) if amps and d else 0.25
        new = c.update(any(x <= t < y for x, y in presses), (clock0 + i * 5) % WRAP, 1.0, a)
        low, high = min(low, c.position), max(high, c.position)
        if new != d:
            out.append((round(t, 1), new))
            d = new
    c.low, c.high = low, high
    return c, out


def ways(presses, until, **kw):
    return [d for _, d in run(presses, until, **kw)[1]]


P = lambda *ts: [(t, t + 0.2) for t in ts]

# the press pattern
assert ways(P(1, 3, 5, 6, 9, 11), 12) == [STOP, F, STOP, B, STOP, F, STOP]
assert ways([(1, 6)], 7) == [STOP, F]                                  # a long hold is one press
assert ways([(1, 1.1), (1.2, 1.3)], 3) == [STOP, F]                    # quick double press ignored
assert ways([(1, 1.1), (1.5, 1.6)], 3) == [STOP, F, STOP]              # two real presses count
assert ways([(1 + k * .01, 1.005 + k * .01) for k in range(5)] + [(1.05, 1.3)], 3) == [STOP, F]
assert ways([(1, 1.01)], 3) == [STOP]                                  # electrical blip ignored
assert run(P(1, 3, 5), 20, clock0=WRAP - 2000)[1] == run(P(1, 3, 5), 20)[1]   # clock starting over

# automatic stop, and coming back to the start
c, log = run(P(1, 10), 20)
assert [d for _, d in log] == [STOP, F, STOP, B, STOP]
assert log[2][0] == 8.0 and log[4][0] == 17.0 and c.position == 0     # 7 s out, 7 s back
c, log = run(P(1, 3, 5), 20)                                          # pour stopped early after 2 s
assert log[-1] == (7.0, STOP) and c.position == 0                     # comes back 2 s, not 7
for seed in range(300):                                               # any presses at all: stays in range
    import random
    r = random.Random(seed)
    c, _ = run(P(*sorted(r.uniform(0.5, 38) for _ in range(r.randint(1, 25)))), 40)
    assert c.low >= -10 and c.high <= 7010, (seed, c.low, c.high)

# jam stop
hit = lambda when: lambda t, d: 0.9 if t >= when else 0.25
c, log = run(P(1), 9, amps=hit(3))
assert log[-1][0] <= 3.3 and c.jammed and c.next_way == B             # stops fast, then goes the other way
c, log = run(P(1, 10), 16, amps=lambda t, d: 0.9 if d == B and t > 12 else 0.25)
assert log[-1][0] <= 12.3 and c.next_way == F                         # same when going backward
c, log = run(P(1), 9, amps=lambda t, d: 1.0 if t < 1.35 else 0.25)
assert log[-1][0] == 8.0 and not c.jammed                             # normal starting jump is not a jam
c, log = run(P(1), 9, amps=lambda t, d: 0.9 if 3 < t < 3.1 else 0.25)
assert log[-1][0] == 8.0                                              # nor is one brief bump
c, log = run(P(1), 9, amps=hit(0))
assert log[-1][0] <= 1.8 and c.jammed                                 # blocked from the start
assert ways(P(1), 9, amps=hit(3), jam_amps=None) == [STOP, F, STOP]   # jam stop turned off still auto-stops

# switch held at power-on
assert ways([(0, 2)], 6) == [STOP]                                    # held briefly by accident: nothing
assert ways([(0, 2), (3, 3.2)], 4) == [STOP, F]                       # ...and then works as normal
assert ways([(0, 60)], 61) == [STOP]                                  # leaned on for a minute: never moves
c, log = run([(0, 4), (5, 7), (8, 9)], 30)                            # line-up mode: moves only while held
assert c.line_up and [d for _, d in log] == [STOP, F, STOP, B, STOP] and log[-1][0] == 9.0
c, log = run([(0, 4), (5, 25)], 30)
assert log[-1][0] == 25.0                                             # line-up mode can go all the way round
c, log = run([(0, 4), (5, 25)], 30, amps=hit(8))
assert log[-1][0] <= 8.3                                              # and still stops for a jam
print("All press tests passed")
