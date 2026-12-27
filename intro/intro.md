---
title: "Counting the High Notes of Bent and Curled Drums"
description: "A plain-language companion introduction to Asymptotic Dirichlet and Neumann Pólya Bounds Beyond Star-Shaped Domains via Conformal Exterior Metrics."
author: "Michaël Perreault"
date: "2026-12-26"
format: "article"
mainfont: "Latin Modern Roman"
mainfontoptions: "SmallCapsFont=Latin Modern Roman Caps"
sansfont: "Latin Modern Sans"
monofont: "Latin Modern Mono"
greekfont: "cmunrm.otf"
greekfontoptions: "BoldFont=cmunbx.otf,ItalicFont=cmunti.otf,BoldItalicFont=cmunbi.otf"
toc: false
header_footer_policy: "all"
footer: "© 2026 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header_title: "Counting the high notes of bent and curled drums"
header-includes:
  - \usepackage{float}
  - \floatplacement{figure}{H}
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** This companion introduction to the research paper *Asymptotic Dirichlet and Neumann Pólya Bounds Beyond Star-Shaped Domains via Conformal Exterior Metrics* explains, without proofs, how a counting law for vibrations is extended from star-shaped cavities to cavities that bend or curl around themselves. It describes the one geometric obstacle that remains, a path that hugs a hollow of the wall forever, and says what the result does not cover.

**Keywords.** Pólya's conjecture; Dirichlet and Neumann Laplacians; non-star-shaped domains; conformal exterior metric; trapped rays; Weyl asymptotics; Lean 4.

*Version 1.1, 2026-12-26. DOI: [10.5281/zenodo.25569903](https://doi.org/10.5281/zenodo.25569903). CC BY 4.0.*

# Counting vibrations {#sec.counting}

A drum with a fixed rim can vibrate only at certain frequencies. The same is true of a cavity $\Omega$ in any dimension $d \ge 2$. Let $N_D(\Omega,k^2)$ be the number of vibrations with frequency at most $k$ when the wall is clamped, and $N_N(\Omega,k^2)$ the number when the wall is free.

For large $k$ both counts are close to the Weyl term $W_d(k)$, which depends only on the volume of the cavity. Pólya conjectured [Pol54] that the clamped count never exceeds this term and the free count never falls below it:
$$N_D(\Omega,k^2) \le W_d(k) \le N_N(\Omega,k^2) \quad \text{for every } k.$$

The conjecture is known for shapes that tile space [Pol61], for balls when the wall is clamped and for the disk when it is free [FLPS23], and for simply connected planar domains [TW26a, TW26b]. For balls with a free wall in every dimension, a recent preprint [Li26] announces a proof. For general domains it is open.

The next term in the count is of size $B_d(k)$, which is proportional to the area of the wall. If periodic billiard paths inside the cavity are negligible, a theorem of Ivrii [Ivr80] says that the clamped count is $W_d - B_d$ and the free count is $W_d + B_d$, up to a smaller error. Without Ivrii's hypothesis, Filonov and Safarov [FS10] (with [Vor94]) and Glutsyuk and Kudryashov [GK12] already proved unconditional high-frequency bounds with fractions $c = 1/2$ in every dimension and $c = 3/5$ in the plane for every bounded smooth Euclidean domain. For planar domains a recent preprint [HHZ26], not yet refereed, also announces the full boundary term. The accompanying paper does not use Ivrii's hypothesis or interior wave parametrices; instead it gives an independent conformal-exterior-metric scattering proof for cavities that bend or curl beyond star-shape.

# Looking from the outside {#sec.outside}

The method studies the cavity from its exterior. The number of vibrations inside is linked to how waves scatter off the cavity from outside. If every outside ray eventually escapes to infinity, and most rays touch the wall only once, the scattering can be controlled well enough to bound the count.

In ordinary flat space this fails for a deeply curved cavity. Take a thick letter C. A ray can bounce back and forth forever between the two facing sides of the hollow. The exterior traps it. Panel (a) of the figure shows such a ray; panel (b) shows a different obstacle, explained below.

![Two obstacles. (a) A smooth C-shaped cavity $\Omega$: the red segment is a ray outside the cavity that bounces between two points of the wall forever. A new geometry outside the cavity can remove it. (b) A deep bowl in cross-section through its axis of symmetry: the red circle, drawn in perspective, is the equator of the inner wall. A ray can slide around it forever, whatever the outside geometry.](../figures/two_obstacles.png){width=95%}

There is a way around this. The vibrations inside do not depend on the geometry we choose outside. So we may keep the cavity flat and change how distances are measured outside, in such a way that rays bend away from the wall and leave. Earlier work [Per26] did this for star-shaped cavities, those with a central point that sees the whole wall. The center gave a natural outward direction at every point outside.

# What replaces the center {#sec.center}

A letter C, an S or a spiral has no such center. The new paper uses instead a family of nested surfaces that starts at the wall and grows into large round spheres. Such a family exists when the closed cavity is a smoothly deformed ball. This is hypothesis (T).

Along each ray the paper follows one number: the rate at which the ray crosses these surfaces outward, corrected for the modified geometry. Away from a thin layer at the wall this number increases. When a ray reflects off the wall, it jumps up. Neither fact needs a center. So a ray that has started to move outward beyond the thin layer keeps moving outward, and only rays that stay close to the wall can be trapped.

# The hugging path {#sec.hugging}

What can go wrong inside the thin layer? Make the layer thinner and thinner, and suppose that each time some ray stays trapped. In the limit these rays become a *hugging path*: a curve in the closed cavity that is straight in the interior and, where it touches the wall, slides along a hollow part of it.

The third hypothesis of the paper, (H\*), is that no hugging path goes on forever. If it holds, then for a thin enough layer no ray is trapped.

In the plane the condition always holds. A hugging path in a simply connected planar cavity turns out to be a shortest path between its ends, like a string pulled tight. A shortest path inside a bounded smooth cavity cannot be arbitrarily long.

In higher dimensions the condition can fail. Take a deep bowl, a thick spherical shell with less than half of it removed. The equator of its inner wall is a closed curve in a hollow, and a ray can slide around it forever. No change of geometry outside the bowl can remove this ray. The method does not reach such bowls. This does not mean that Pólya's inequality is false for them.

There is a simple test that guarantees (H\*) in every dimension: some point $x_0$ satisfies $(x - x_0)\cdot\nu(x) \ge 0$ at every wall point $x$ where the wall is not strictly convex, with $\nu(x)$ the outward normal. A star-shaped cavity needs this at every wall point. Here only the hollow and flat directions matter.

# The result {#sec.result}

Besides (T) and (H\*), the paper assumes (F): the wall contains no straight segment, and no line touches it to infinite order. Under these three hypotheses, as $k \to \infty$,
$$N_D(\Omega,k^2) \le W_d(k) - c\,B_d(k) + o(k^{d-1}), \qquad N_N(\Omega,k^2) \ge W_d(k) + c\,B_d(k) + o(k^{d-1}).$$

The largest constants obtained in the paper are $c = 1/2$ in every dimension and $c = 3/5$ in the plane. The first uses a theorem of Vorobets on triangular billiard paths [Vor94]. The second uses a theorem of Glutsyuk and Kudryashov on quadrilateral ones [GK12]. With neither theorem the method still gives $c = 1/3$.

The covered cavities that are not star-shaped include:

- smooth planar C-shapes and U-shapes, and thin planar S-shapes and spirals;
- bent ellipsoids in every dimension, such as $(x_1 + 5|x''|^2)^2 + |x''|^2 < 1$, where $x''$ stands for all coordinates except the first.

These examples show how far the hypotheses reach. The result also has clear limits.

# What the result does not say {#sec.limits}

Four limits mark the edge of the result.

- Stronger unconditional asymptotic bounds ($c = 1/2$ in all dimensions and $c = 3/5$ in the plane) for all bounded smooth Euclidean domains were already established by Filonov and Safarov [FS10] (with [Vor94]) and Glutsyuk and Kudryashov [GK12]; no priority claim is made over those results.
- It is a statement about large $k$. It does not say how large, and it does not prove Pólya's inequality at every frequency (in the plane, the all-frequency inequality is already known for simply connected domains [TW26a, TW26b]).
- Cavities with a deep bowl-like hollow, solid rings, and walls with flat pieces are not covered by the conformal exterior method.
- Version 1.1 proves both the geometric part and the entire spectral scattering transfer self-containedly and unconditionally inside the paper.

A small Lean 4 package checks the algebra by computer: the jump at reflections, the choice of the steepness of the outside geometry, the constants $c$ and their order, and the final comparison. The geometric steps and the full spectral scattering transfer are proved analytically in the paper; none of those analytic PDE steps is checked by computer.

# Use of AI {#sec.ai .unnumbered}

Claude (Anthropic) and Gemini (Google) were used in December 2026, under the author's direction, for drafting, figures and checks.

# Read the research paper {#sec.read .unnumbered}

The hypotheses, the statements and the proofs are in the accompanying research paper, *Asymptotic Dirichlet and Neumann Pólya Bounds Beyond Star-Shaped Domains via Conformal Exterior Metrics*. The paper and its code are archived at https://github.com/mik-tf/polya-beyond-starshaped.

# References {#sec.refs .unnumbered}

[FLPS23] N. Filonov, M. Levitin, I. Polterovich, D. A. Sher, "Pólya's conjecture for Euclidean balls", Invent. Math. 234 (2023), 129-169. https://doi.org/10.1007/s00222-023-01198-1

[FS10] N. D. Filonov, Yu. G. Safarov, "Asymptotic estimates of the difference between the Dirichlet and Neumann counting functions", Funct. Anal. Appl. 44 (2010), 286-294. https://doi.org/10.1007/s10688-010-0039-5

[GK12] A. Glutsyuk, Yu. Kudryashov, "No planar billiard possesses an open set of quadrilateral trajectories", J. Mod. Dyn. 6 (2012), 287-326.

[HHZ26] H. Hu, L. H. Huang, W. Zou, "Ivrii's conjecture and the two-term Weyl law in the plane", arXiv:2612.30032 (2026). https://arxiv.org/abs/2612.30032

[Ivr80] V. Ja. Ivrii, "Second term of the spectral asymptotic expansion of the Laplace-Beltrami operator on manifolds with boundary", Funct. Anal. Appl. 14 (1980), 98-106. https://doi.org/10.1007/BF01086550

[Li26] Y. Li, "Pólya's Conjecture for the Neumann Eigenvalues on Euclidean Balls", arXiv:2607.25958 (2026). https://arxiv.org/abs/2607.25958

[Per26] M. Perreault, "Asymptotic Dirichlet and Neumann Pólya Bounds for All Smooth Strictly Star-Shaped Domains in All Dimensions via Conformal Exterior Metrics", Zenodo (2026). https://doi.org/10.5281/zenodo.25467547

[Pol54] G. Pólya, *Mathematics and Plausible Reasoning*, Vol. II, Princeton University Press, 1954.

[Pol61] G. Pólya, "On the eigenvalues of vibrating membranes", Proc. London Math. Soc. (3) 11 (1961), 419-433. https://doi.org/10.1112/plms/s3-11.1.419

[TW26a] Q. Tang, Z. Wang, "Strict Dirichlet Pólya Inequality for Simply Connected Planar Domains", arXiv:2610.13139 (2026). https://arxiv.org/abs/2610.13139

[TW26b] Q. Tang, Z. Wang, "Strict Neumann Pólya Inequality for Simply Connected Planar Lipschitz Domains", arXiv:2612.14211 (2026). https://arxiv.org/abs/2612.14211

[Vor94] Ya. B. Vorobets, "On the measure of the set of periodic points of the billiard", Math. Notes 55 (1994), 455-460. https://doi.org/10.1007/BF02110371

