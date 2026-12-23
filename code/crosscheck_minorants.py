"""Floating point cross-check of the five minorants of Theorem thm:main.

Evaluates each trigonometric polynomial as printed in the paper on an equispaced
grid: the grid mean (equal to the mean for degree below the grid size), P(0) = 0,
and P(x) <= x at the grid points. A grid test is a sanity check, not a proof.
"""
from math import cos, pi, sin, tan

M = 100000


def vaaler(n):
    def p(x):
        total = 0.0
        for k in range(1, n + 1):
            u = k / (n + 1)
            jhat = pi * u * (1 - u) / tan(pi * u) + u
            total += (1 - u) * (1 - cos(2 * pi * k * x)) / (n + 1)
            total -= jhat * sin(2 * pi * k * x) / (pi * k)
        return total
    return p


def p2plus(x):
    t = 2 * pi * x
    return (1 - cos(t)) * (9 / 25 + cos(t) / 8 - 3 * sin(t) / 25)


def p3plus(x):
    t = 2 * pi * x
    return (1 - cos(t)) * (12 / 25 + 7 * cos(t) / 25 + cos(2 * t) / 25
                          - 23 * sin(t) / 100 - 9 * sin(2 * t) / 100)


for name, p, mu0 in [("P2+", p2plus, 119 / 400), ("P2V", vaaler(2), 1 / 3),
                     ("P3+rat", p3plus, 17 / 50), ("P3V", vaaler(3), 3 / 8),
                     ("P4V", vaaler(4), 2 / 5)]:
    values = [p(i / M) for i in range(M)]
    mean = sum(values) / M
    gap = min(i / M - v for i, v in enumerate(values))
    assert abs(mean - mu0) < 1e-9, (name, mean)
    assert abs(p(0.0)) < 1e-12, name
    assert gap > -1e-12, (name, gap)
    print(f"{name}: grid mean = {mean:.9f}, P(0) = 0, x - P(x) >= 0 at {M} grid points")
print("PASS")
