"""Intro figure: the trapped exterior ray of a C-shape and the hugging circle of a deep bowl.

Run from this directory: python3 two_obstacles.py  (writes two_obstacles.png and .svg)
"""
import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from matplotlib.patches import Polygon

plt.rcParams.update({"font.family": "DejaVu Serif", "font.size": 10,
                     "svg.hashsalt": "two-obstacles"})
FILL, EDGE, RAY = "#c9d6ea", "#1f2f4a", "#b3261e"


def arc(center, radius, a, b, n=200):
    t = np.radians(np.linspace(a, b, n))
    return np.c_[center[0] + radius * np.cos(t), center[1] + radius * np.sin(t)]


fig, (left, right) = plt.subplots(1, 2, figsize=(7.0, 3.6))

# C-shape of the paper: 1 < r < 2, |theta| < 135 degrees, round caps of radius 1/2.
up = 1.5 * np.array([np.cos(np.radians(135)), np.sin(np.radians(135))])
low = up * np.array([1, -1])
c_shape = np.vstack([
    arc((0, 0), 2, -135, 135),
    arc(up, 0.5, 135, 315),
    arc((0, 0), 1, 135, -135),
    arc(low, 0.5, 45, 225),
])
left.add_patch(Polygon(c_shape, closed=True, fc=FILL, ec=EDGE, lw=1.3))
left.annotate("", xy=(0, 1), xytext=(0, -1),
              arrowprops=dict(arrowstyle="<->", color=RAY, lw=1.8, shrinkA=0, shrinkB=0))
left.plot([0, 0], [-1, 1], ".", color=RAY, ms=8)
left.text(0.13, 0, "trapped\nray", color=RAY, ha="left", va="center")
left.text(1.5, 0, r"$\Omega$", ha="center", va="center", fontsize=13)
left.set_title("(a) a thick letter C", fontsize=10)

# Deep bowl: shell 1 < r < 1.45 with the cap of polar angle < 55 degrees removed.
a0, a1 = 90 + 55, 90 + 360 - 55
bowl = np.vstack([arc((0, 0), 1.45, a0, a1), arc((0, 0), 1.0, a1, a0)])
right.add_patch(Polygon(bowl, closed=True, fc=FILL, ec=EDGE, lw=1.3))
t = np.linspace(0, np.pi, 200)
right.plot(np.cos(t), 0.3 * np.sin(t), color=RAY, lw=1.8, ls=(0, (4, 3)))
right.plot(np.cos(t), -0.3 * np.sin(t), color=RAY, lw=1.8)
right.annotate("", xy=(0.12, -0.298), xytext=(-0.12, -0.298),
               arrowprops=dict(arrowstyle="-|>", color=RAY, lw=1.8, mutation_scale=16))
right.text(0, -0.55, "hugging circle", color=RAY, ha="center", va="center")
right.text(0, -1.22, r"$\Omega$", ha="center", va="center", fontsize=13)
right.set_title("(b) a deep bowl, in cross-section", fontsize=10)

for ax in (left, right):
    ax.set_xlim(-2.1, 2.1)
    ax.set_ylim(-2.08, 2.08)
    ax.set_aspect("equal")
    ax.axis("off")

fig.tight_layout(w_pad=1.0)
fig.savefig("two_obstacles.png", dpi=300, bbox_inches="tight", metadata={"Software": None})
fig.savefig("two_obstacles.svg", metadata={"Date": None})
