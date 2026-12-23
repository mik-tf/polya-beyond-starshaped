"""Exact rational check of the constants in Theorem thm:main.

Checks only the arithmetic: the mean mu0 of each of the five minorants, computed
from its coefficients, and c = 4*mu0 - 1. It proves no analytic statement.
"""
from fractions import Fraction as F


def vaaler_mean(n):
    return sum(1 - F(p, n + 1) for p in range(1, n + 1)) / (n + 1)


def product_mean(a):
    """Mean of (1 - cos t) * (a0 + a1 cos t + a2 cos 2t + sine terms)."""
    return a[0] - a[1] / 2


tiers = [
    ("P2+", product_mean([F(9, 25), F(1, 8)]), F(119, 400), F(19, 100)),
    ("P2V", vaaler_mean(2), F(1, 3), F(1, 3)),
    ("P3+rat", product_mean([F(12, 25), F(7, 25)]), F(17, 50), F(9, 25)),
    ("P3V", vaaler_mean(3), F(3, 8), F(1, 2)),
    ("P4V", vaaler_mean(4), F(2, 5), F(3, 5)),
]
for name, mu0, mu_paper, c_paper in tiers:
    c = 4 * mu0 - 1
    assert mu0 == mu_paper and c == c_paper and c > 0, name
    print(f"{name}: mu0 = {mu0}, c = {c}")
cs = [4 * t[1] - 1 for t in tiers]
assert cs == sorted(cs) and len(set(cs)) == len(cs)
print("PASS: five constants and their ordering")
