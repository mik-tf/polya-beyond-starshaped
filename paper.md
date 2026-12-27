---
title: "Asymptotic Dirichlet and Neumann Pólya Bounds Beyond Star-Shaped Domains via Conformal Exterior Metrics"
description: "An independent, self-contained conformal-exterior-metric proof of unconditional asymptotic Dirichlet and Neumann Polya inequalities with explicit two-term boundary constants for smooth non-star-shaped domains in all dimensions, including C-shapes, U-shapes, S-shapes and spirals with trapping Euclidean exteriors, under a ball topology hypothesis, finite contact and a checkable no-hugging condition."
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
header_title: "Pólya bounds beyond star-shaped domains"
header-includes:
  - \newtheorem{proposition}{Proposition}
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** Let $\Omega \subset \mathbb{R}^d$, $d \ge 2$, be a bounded domain with $C^\infty$ boundary whose closure is diffeomorphic to a closed ball, whose boundary contains no straight segment and has finite order of contact with every line, and which admits no forward-infinite *hugging path*: a unit-speed $C^{1,1}$ curve in $\overline\Omega$ that is straight in $\Omega$ and runs along $\partial\Omega$ only as a geodesic of $\partial\Omega$ in directions where the second fundamental form is non-positive. Stronger unconditional asymptotic Pólya bounds ($c = 1/2$ in all $d \ge 2$ and $c = 3/5$ in $d = 2$) for **all** bounded smooth Euclidean domains were already proved by Filonov and Safarov [FS10, Theorem 1.4 and proof of Theorem 2.1 at (2.3)] (with [Vor94] and [GK12]). Here we give an independent, self-contained conformal-exterior-metric scattering proof, without Ivrii's periodic-billiard hypothesis, of the asymptotic two-term Pólya bounds $N_D(\Omega,k^2) \le W_d - c\,B_d + o(k^{d-1})$ and $N_N(\Omega,k^2) \ge W_d + c\,B_d + o(k^{d-1})$ with $c = 1/3$, $19/100$, $9/25$ and $1/2$ in every dimension and $c = 3/5$ in the plane for every $\Omega$ in this class. The class contains C-shapes, U-shapes, S-shapes, spirals and bent ellipsoids that are not star-shaped about any point, including planar domains whose Euclidean exteriors are trapping. In the plane the no-hugging hypothesis holds for every smooth simply connected domain. In higher dimensions it has a convex-function sufficient criterion that we verify algebraically on an explicit non-star-shaped family in every dimension. We also show that the hypothesis cannot be dropped from the conformal exterior method: for a deep spherical bowl in $\mathbb{R}^3$, every smooth metric equal to a constant multiple of the Euclidean metric on $\overline\Omega$ has a trapped gliding ray (so no extension to arbitrary domains follows from this method). Both the geometric non-trapping part and the spectral transfer (relative inside-outside duality via uniform forbidden-arc form comparison and resolvent-power smoothness [Yaf07], unsmoothed two-term relative spectral-shift asymptotics via compact torus comparison [Saf89] and dilation-commutator unsmoothing [DG14], and Vasy total-field propagation [Vas08] with plane-transform outgoing extraction) are proved unconditionally and self-containedly here. Version 1.1 closes the spectral transfer unconditionally and credits [FS10] and [GK12]; see the Version history.

**Keywords.** Pólya's conjecture; Dirichlet and Neumann Laplacians; non-star-shaped domains; conformal exterior metric; gliding rays; trapping; Weyl asymptotics; Lean 4.

*Version 1.1, 2026-12-26. DOI: [10.5281/zenodo.25569903](https://doi.org/10.5281/zenodo.25569903). Preprint. This work is licensed under CC BY 4.0.*

# Introduction and Main Results {#sec.intro}

Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded open domain with $C^\infty$ boundary, outward unit normal $\nu$, and second fundamental form $\mathrm{II}$ taken with respect to $\nu$ (so $\mathrm{II} > 0$ on a convex boundary). Let $N_D(\Omega,k^2)$ and $N_N(\Omega,k^2)$ count Dirichlet and Neumann eigenvalues $\le k^2$, the latter including the zero mode, and put
$$W_d(k) := \frac{\omega_d\,|\Omega|}{(2\pi)^d}\,k^d, \qquad B_d(k) := \frac{\omega_{d-1}\,|\partial\Omega|}{4(2\pi)^{d-1}}\,k^{d-1}.$$
Pólya's conjecture [Pol54] asserts $N_D \le W_d \le N_N$ for every $k$. It is known at all frequencies for tiling domains [Pol61], for balls in every dimension in the Dirichlet case and for the disk in the Neumann case [FLPS23], and for simply connected planar domains [TW26a, TW26b] (Lipschitz in the Neumann case). For the Neumann problem on balls in every dimension a proof is announced in the preprint [Li26]. Under Ivrii's hypothesis that periodic billiard trajectories have measure zero, the two-term asymptotics $N_{D/N} = W_d \mp B_d + o(k^{d-1})$ [Ivr80], [SV97, Theorem 1.6.1] give the conjecture for large $k$. Without Ivrii's hypothesis, Filonov and Safarov [FS10, Theorem 1.4, (1.1)-(1.5), and proof of Theorem 2.1 at (2.3)] already established unconditional asymptotic Pólya bounds for **all** bounded smooth Euclidean domains $\Omega \subset \mathbb{R}^d$ ($d \ge 2$): controlling the oscillatory correction $Q_b$ via primitive $j$-reflection section sets $M_j$ gives $\sup_\lambda |Q_b(\lambda)| \le \frac{\pi}{(2\pi)^d}\sum_{j \ge 1} |M_j|/j$, yielding $c = 1/3$ from elementary $j = 1, 2$ exclusions, $|N_b - W_d - s_b B_d| \le \frac{1}{2} B_d + o(k^{d-1})$ ($b \in \{D, N\}$, $s_D = -1$, $s_N = +1$, so $c = 1/2$) in every $d \ge 2$ via Vorobets [Vor94], and $|N_b - W_2 - s_b B_2| \le \frac{2}{5} B_2 + o(k)$ ($c = 3/5$) in $d = 2$ via Glutsyuk and Kudryashov [GK12, Theorem 2]. Accordingly, **no priority claim** is made here for the unconditional asymptotic Pólya inequalities in any dimension $d \ge 2$. For $d = 2$ a recent preprint [HHZ26], not yet refereed, also announces the full two-term law for every smooth bounded planar domain; we do not use it.

In a companion paper [Per26] we developed an independent exterior-scattering proof of asymptotic two-term Pólya bounds for every smooth strictly star-shaped domain in every dimension, without invoking interior wave parametrices or Ivrii's periodic-orbit hypothesis. The method replaces the Euclidean exterior of $\Omega$ by a conformally modified exterior metric that is non-trapping, and transfers the problem through relative inside-outside duality. Star-shape entered through the exterior metric: it supplied the radial foliation of the exterior, and it made the metric non-trapping, through a radial Morawetz identity and the sign of $x\cdot\nu$ at reflections. This paper determines how far beyond star-shape the conformal exterior-metric method goes, answers with a checkable sufficient condition ((T), (F), (H\*)), identifies the exact geometric obstruction (the deep bowl), and makes the spectral transfer (Proposition \ref{prop:transfer}) completely self-contained and unconditional.

## Hypotheses {#sec.hyp}

The results rest on three hypotheses on the domain $\Omega$.

* **(T)** $\overline\Omega$ is diffeomorphic to the closed unit ball.
* **(F)** No straight segment lies in $\partial\Omega$, and every line meets $\partial\Omega$ with finite order of contact.
* **(H\*)** There is no forward-infinite hugging path (Definition 1).

The first two are conditions on the shape of the domain alone. The third concerns the paths that can follow its boundary, which we now define.

```{=latex}
\begin{definition}[Hugging path]\label{def:hug}
```
A hugging path is a $C^{1,1}$ curve $\gamma : [0,\infty) \to \overline\Omega$ with $|\gamma'| = 1$ such that $\gamma'' = 0$ on the open set $\{t : \gamma(t) \in \Omega\}$, and on $Z := \{t : \gamma(t) \in \partial\Omega\}$ the curve is tangent to $\partial\Omega$ at every $t > 0$, with $\gamma'' = \kappa\,\nu$ almost everywhere, where $\kappa = -\mathrm{II}(\gamma',\gamma') \ge 0$. A hugging path on a compact interval $[a,b]$ is defined in the same way, with tangency required at every $t \in (a,b)$. No tangency is required at an endpoint.
```{=latex}
\end{definition}
```

On $\partial\Omega$ a hugging path is a geodesic of $\partial\Omega$ that stays in the closed set $\Sigma_- := \{(x,v) : \mathrm{II}_x(v,v) \le 0\}$. Hugging paths are the limits of trapped rays of the conformal exterior metric as the collar width tends to zero (Section 3).

```{=latex}
\begin{proposition}[Criterion (V)]\label{prop:V}
```
Suppose there is a smooth function $f$ near $\overline\Omega$ with $D^2 f \ge c\,I$ on $\overline\Omega$ for some $c > 0$, and $\partial_\nu f(x) \ge 0$ at every $x \in \partial\Omega$ that admits a tangent vector $v \ne 0$ with $\mathrm{II}(v,v) \le 0$. Then (H\*) holds. We call this convex-function criterion (V$_h$). The case $f = |x - x_0|^2$ is the criterion (V): $(x - x_0)\cdot\nu \ge 0$ on the non-convex part of $\partial\Omega$. Strictly star-shaped domains satisfy (V) with $x_0$ the star center.
```{=latex}
\end{proposition}
```

<!-- statement
id: prop-V
label: PROVED
-->

*Proof of Proposition \ref{prop:V}.* Let $\gamma$ be a hugging path. Off $Z$, $\gamma'' = 0$; on $Z$, $\gamma'' = \kappa\nu$ with $\kappa \ge 0$, and $\gamma(t)$ carries the tangent $\gamma'$ with $\mathrm{II}(\gamma',\gamma') \le 0$, so $\partial_\nu f(\gamma) \ge 0$. Hence almost everywhere $(f\circ\gamma)'' = D^2 f(\gamma',\gamma') + \nabla f\cdot\gamma'' \ge c$, so $f\circ\gamma \ge f(\gamma(0)) + t\,(f\circ\gamma)'(0) + c t^2/2 \to \infty$, contradicting boundedness of $f$ on $\overline\Omega$. $\square$

```{=latex}
\begin{proposition}[Hypothesis (H*) is automatic in the plane]\label{prop:planar}
```
Let $d = 2$ and let $\Omega$ be a bounded simply connected domain with $C^\infty$ boundary. Then (H\*) holds. Every hugging path defined on an interval $[a,b]$ has length at most the intrinsic diameter of $\overline\Omega$.
```{=latex}
\end{proposition}
```

<!-- statement
id: prop-planar
label: PROVED
-->

*Proof of Proposition \ref{prop:planar}.* Let $J$ be a Jordan curve in $\overline\Omega$ made of finitely many arcs, each a hugging path up to orientation, and let $D$ be its interior. Since $\Omega$ is simply connected with smooth boundary, $\mathbb{R}^2\setminus\overline\Omega$ is connected and unbounded, so $D \subset \overline\Omega$. At a non-corner point of $J$ on $\partial\Omega$, $J$ is tangent to $\partial\Omega$, so the inward normal of $D$ is $-\nu$, and the curvature vector $\kappa\nu$, $\kappa \ge 0$, points out of $D$. Hence the curvature $k_D$ of $J$ with respect to the inward normal is $\le 0$ almost everywhere. The turning tangent theorem for piecewise $C^{1,1}$ Jordan curves gives $\int_J k_D\,ds + \sum_i \alpha_i = 2\pi$ with exterior angles $\alpha_i \le \pi$. So one corner is impossible, and two corners force $k_D = 0$ almost everywhere, so that both arcs are straight segments with the same endpoints, which is also impossible.

A hugging path $\gamma$ on $[a,b]$ is injective. Otherwise, since $|\gamma'| = 1$ and $\gamma'$ is Lipschitz, $\gamma$ is injective on intervals of a uniform length, so there is a pair $s < t$ with $\gamma(s) = \gamma(t)$ and $t - s$ minimal, and $\gamma|_{[s,t]}$ is a Jordan curve with at most one corner. Now let $\sigma$ be a shortest path in $\overline\Omega$ from $\gamma(a)$ to $\gamma(b)$. It is injective and straight in $\Omega$. Near a contact point, write $\overline\Omega$ as $\{y \ge g(x)\}$ with $g$ smooth. There $\sigma$ is the graph of the least concave function $w \ge g$ with the same end values, which is $C^{1,1}$ with $-\sup|g''| \le w'' \le 0$ and is linear off the contact set. So $\sigma$ is $C^{1,1}$ and tangent to $\partial\Omega$ at interior contact times, with acceleration almost everywhere zero or normal and outward, and it is a hugging path. (See [ABB87] for the regularity of geodesics in manifolds with boundary in every dimension.) If $\sigma$ were not contained in the arc $\gamma([a,b])$, a component $(u,v)$ of $\{\tau : \sigma(\tau) \notin \gamma([a,b])\}$ would give, together with the arc of $\gamma$ between $\sigma(u)$ and $\sigma(v)$, a Jordan curve with two corners. So $\sigma$ runs along $\gamma$ from end to end and $b - a$ is the intrinsic distance of $\gamma(a)$ and $\gamma(b)$. The intrinsic diameter of $\overline\Omega$ is finite, so no hugging path is forward-infinite. $\square$

## Main results {#sec.main}

*Minorants.* A *minorant* of degree $N$ is a real $1$-periodic trigonometric polynomial $P_N$ of degree $N$ with $P_N(0) = 0$ and $P_N(x) \le x$ on $[0,1)$. We write $\mu_0$ for its mean and $-m \le 0$ for a lower bound of its values. Each minorant below gives the constant $c = 4\mu_0 - 1$. The Vaaler minorants [Vaa85, Theorem 18] are
$$P_N^V(x) = \frac{1}{N+1}\sum_{p=1}^N \Big(1-\frac{p}{N+1}\Big)(1-\cos 2\pi p x) - \sum_{p=1}^N \frac{1}{\pi p}\,\hat J\Big(\frac{p}{N+1}\Big)\sin 2\pi p x,$$
with $\hat J(u) = \pi u(1-u)\cot(\pi u) + u$ and $\mu_0 = N/(2(N+1))$; we use $N = 2, 3, 4$. The two non-negative minorants of [Per26] are
$$P_2^+(x) = (1-\cos 2\pi x)\big(\tfrac{9}{25}+\tfrac18\cos 2\pi x-\tfrac{3}{25}\sin 2\pi x\big), \qquad \mu_0 = \tfrac{119}{400},$$
$$P_3^{+,\mathrm{rat}}(x) = (1-\cos 2\pi x)\big(\tfrac{12}{25}+\tfrac{7}{25}\cos 2\pi x+\tfrac1{25}\cos 4\pi x-\tfrac{23}{100}\sin 2\pi x-\tfrac{9}{100}\sin 4\pi x\big), \quad \mu_0 = \tfrac{17}{50}.$$

```{=latex}
\begin{theorem}[Pólya bounds beyond star-shape]\label{thm:main}
```
Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded smooth domain satisfying (T), (F) and (H\*), for instance (T), (F) and criterion (V). Then, as $k \to \infty$, for each $c$ in the list below,
$$N_D(\Omega,k^2) \le W_d(k) - c\,B_d(k) + o(k^{d-1}), \qquad N_N(\Omega,k^2) \ge W_d(k) + c\,B_d(k) + o(k^{d-1}),$$
with:

1. $c = 1/3$ (Vaaler minorant $P_2^V$) and $c = 19/100$ (non-negative minorant $P_2^+$), in every dimension;
2. $c = 9/25$ (rational minorant $P_3^{+,\mathrm{rat}}$) and $c = 1/2$ (Vaaler minorant $P_3^V$), in every dimension, using Vorobets [Vor94];
3. $c = 3/5$ (Vaaler minorant $P_4^V$) for $d = 2$, using Glutsyuk and Kudryashov [GK12].

In particular $N_D(\Omega,k^2) < W_d(k) < N_N(\Omega,k^2)$ for all sufficiently large $k$. The Neumann bound for perforated domains [Per26, Corollary 1] also holds with the outer domain in this class, under the hypothesis made there on the holes: smooth holes $H_i \Subset \Omega$ with pairwise disjoint closures ($\overline{H_i} \cap \overline{H_j} = \emptyset$ for $i \neq j$) and connected remainder, each satisfying the two-term upper bound $N_N(H_i,k^2) \le W_d + B_d + o(k^{d-1})$, with $W_d$ and $B_d$ those of $H_i$ and $\sum_i |\partial H_i| < c\,|\partial\Omega|$.
```{=latex}
\end{theorem}
```

<!-- statement
id: thm-main
label: PROVED
-->

```{=latex}
\begin{theorem}[Explicit non-star-shaped domains]\label{thm:examples}
```
Each of the following satisfies (T), (H\*) and is not star-shaped about any point:

1. (Bent ellipsoids, every $d \ge 2$.) $\Omega = \{(x_1 + \beta|x''|^2)^2/A^2 + |x''|^2/B^2 < 1\}$, $x = (x_1, x'') \in \mathbb{R}\times\mathbb{R}^{d-1}$, whenever $b_0 := 2\beta B^2/A > 3 + 3\sqrt 3$, for example $A = B = 1$, $\beta = 5$. These also satisfy (F), so Theorem \ref{thm:main} applies in every dimension.
2. (Deep C-shapes and U-shapes, $d = 2$.) Smoothed annular sectors of half-opening $3\pi/4$ and $5\pi/8$ with round caps; their Euclidean exteriors contain a two-bounce periodic billiard orbit. They satisfy (F).
3. (Thin Fermi spindles, every $d$.) Thin tubes around an S-curve, a logarithmic spiral arc, or a circular arc of turning angle $> \pi$. They satisfy (F) in every dimension, since the core curve is real analytic.
```{=latex}
\end{theorem}
```

<!-- statement
id: thm-examples
label: PROVED
-->

By Proposition \ref{prop:planar}, in the plane the hypotheses of Theorem \ref{thm:main} reduce to: $\Omega$ is smooth, bounded, simply connected, and satisfies (F). Theorem \ref{thm:main} therefore applies to C-shapes, U-shapes, S-shapes, and spirals in the plane whose boundary has property (F), and to bent ellipsoids in every dimension.

## Two obstructions {#sec.obstructions}

**(a) Euclidean exteriors trap.** For the C-shape of Theorem 2(2) the points $(0, \pm 1)$ lie on the inner arc $r = 1$, where the normal is radial, and the diameter joining them lies in $\Omega^c$. It is a two-bounce periodic orbit of the exterior billiard, so the Euclidean exterior has no uniform escape time. The normals there are $(0,\mp1)$, and for every center $x_0$ the two values of $(x - x_0)\cdot\nu$ add up to $-2$, so at least one of them is negative. The star-shaped argument fails at the first step, and an argument that needs a non-trapping exterior cannot use the Euclidean metric here.

**(b) The deep bowl.** Hypothesis (H\*) cannot be removed from any method that only changes the metric outside $\Omega$.

```{=latex}
\begin{proposition}[Deep bowl]\label{prop:bowl}
```
Let $d = 3$, $0 < R_1 < R_2$, and let $\Omega$ be the shell $\{R_1 < |x| < R_2\}$ with a polar cap of angular radius $\pi - \alpha < \pi/2$ removed and the rim rounded. For every $C^\infty$ metric $g$ on $\mathbb{R}^3$ with $g = c\,g_0$ on $\overline\Omega$, $c > 0$ constant, the gliding ray of $(\Omega^c, g)$ along the equator of the inner sphere is a trapped generalized broken bicharacteristic.
```{=latex}
\end{proposition}
```

<!-- statement
id: prop-bowl
label: PROVED
-->

*Proof of Proposition \ref{prop:bowl}.* Since $g$ is smooth and equals $c\,g_0$ on $\overline\Omega$, all its derivatives on $\partial\Omega$ are those of $c\,g_0$. So the gliding set and the gliding flow on $\partial\Omega$ are the Euclidean ones. On the inner sphere $\mathrm{II} < 0$ with respect to the normal of $\Omega$, and the equator is a closed geodesic of $\partial\Omega$ in the strict gliding set, hence a periodic gliding ray [MS78, Definition 3.1]. It stays in a compact set. $\square$

The equator is a closed hugging path, so the bowl violates (H\*). Hypothesis (T) is also necessary for the method: for a knotted solid torus the exterior is not a collar $S^{d-1}\times[1,\infty)$, and no exterior coordinate with non-vanishing gradient exists.

## Comparison with other results {#sec.comparison}

*Filonov-Safarov and Glutsyuk-Kudryashov.* Filonov and Safarov [FS10, Theorem 1.4 and proof of Theorem 2.1 at (2.3)] (with [Vor94]) already proved the unconditional asymptotic bounds $|N_b - W_d - s_b B_d| \le \frac{1}{2} B_d + o(k^{d-1})$ (giving $c = 1/2$) for **all** bounded smooth Euclidean domains in every dimension $d \ge 2$ (without (T), (F), or (H\*)), and combining with Glutsyuk and Kudryashov [GK12, Theorem 2] sharpens this to $c = 3/5$ in $d = 2$. No priority claim is made over [FS10] or [GK12]. Our contribution is strictly methodological and geometric: an independent conformal-exterior-metric scattering proof that avoids interior wave parametrices, establishes the exact scope of exterior metric convexification beyond star-shaped domains (including domains with trapping Euclidean exteriors), and exhibits the deep-bowl obstruction showing why no conformal exterior deformation reaches arbitrary smooth domains.

*Star-shaped case.* Strictly star-shaped domains satisfy (T) and criterion (V), so those with property (F) are covered here with the same constants as in [Per26]. [Per26] does not assume (F): a smooth star-shaped domain with a flat boundary piece is covered there and not here.

*Tang and Wang.* [TW26a, TW26b] prove the full Dirichlet and Neumann Pólya inequalities for all $k$ for simply connected planar domains (Lipschitz in the Neumann case). In $d = 2$ their result is stronger in frequency range (all $k$), while our paper gives an independent exterior-scattering proof of two-term asymptotic surpluses across $d \ge 2$ under (T), (F), and (H\*).

*Wu and Peng.* [WP26] treat the Dirichlet problem on convex planar domains, which are star-shaped. They state a bound $N_D \le (W_2 - c\,|\partial\Omega|k)_+$ for all $k > 0$ with an absolute $c > 0$, and an asymptotic surplus $|\partial\Omega|k/(16\pi) = \tfrac14 B_2$ with an error term uniform over all bounded convex planar domains, without smoothness. Our asymptotic constants $1/3$, $9/25$, $1/2$ and $3/5$ are larger than $1/4$, but our error term depends on the domain and we need smoothness. Neither result contains the other, and the present paper adds nothing for convex domains beyond [Per26].

*Ivrii.* Under Ivrii's hypothesis the sharp constant $c = 1$ holds [Ivr80], [SV97, Theorem 1.6.1]; the second hypothesis of that theorem, the nonblocking condition, always holds for Euclidean billiards. Our constants are below $1$ but need no periodic-orbit hypothesis beyond the measure-zero theorems for periods $2$, $3$ and, in the plane, $4$. If the result announced in [HHZ26] is correct, then $c = 1$ holds for every smooth bounded planar domain, and the case $d = 2$ of Theorem \ref{thm:main} follows from it. That preprint makes no claim for $d \ge 3$.

# The Conformal Exterior Metric for an Arbitrary Ball-Like Domain {#sec.conformal}

## Exterior coordinate {#sec.coord}

```{=latex}
\begin{lemma}[Exterior coordinate]\label{lem:coord}
```
Under (T) there is $u \in C^\infty(\Omega^c)$ with $u^{-1}(1) = \partial\Omega$, $u > 1$ on $\mathbb{R}^d\setminus\overline\Omega$, $|\nabla u| \ge c_1 > 0$, $\|D^2 u\| \le C_2$, $u = |x|/R_0$ for $|x| \ge 2R_0$, and $D^2 u \ge 0$ on $\{u \ge 2\}$. Conversely, such a $u$ exists only if (T) holds.
```{=latex}
\end{lemma}
```

<!-- statement
id: lem-coord
label: PROVED
-->

*Proof.* By (T) and Palais' disk theorem [Pal60] there is a diffeomorphism $F$ of $\mathbb{R}^d$, equal to the identity outside a ball $B_{R_0}$, with $\overline\Omega = F(\overline{B})$. We may take $R_0 > 1$. The function $|F^{-1}(x)|$ equals $1$ on $\partial\Omega$, has no critical point on $\Omega^c$, and equals $|x|$ outside $B_{R_0}$. Choose a smooth $\chi : [1,\infty) \to [1,\infty)$ with $\chi(1) = 1$, $\chi' > 0$ and $\chi(s) = s/R_0$ for $s \ge 2R_0$; this is possible because $\chi(2R_0) = 2 > \chi(1)$. Put $u = \chi(|F^{-1}(x)|)$. Then $\{u \ge 2\} = \{|x| \ge 2R_0\}$, where $u = |x|/R_0$ is convex, and the bounds on $|\nabla u|$ and $D^2 u$ follow by compactness of $\{u \le 2\}$. Conversely the normalized gradient flow of $u$ identifies $\Omega^c$ with $\partial\Omega\times[1,\infty)$ [Mil63, Theorem 3.1], and $\overline\Omega$ is the complement of a collar in a ball. $\square$

*When (T) holds.* In $d = 2$, (T) holds exactly when $\Omega$ is simply connected: by the Riemann mapping theorem and the Kellogg and Warschawski boundary regularity theorems [Pom92, Theorems 3.5 and 3.6], the Riemann map extends to a diffeomorphism of closures; see also [Moi77]. In $d = 3$, (T) holds exactly when $\partial\Omega$ is a connected surface of genus $0$, by Alexander's theorem [Ale24] in its smooth form [Hat, Theorem 1.1]. In $d \ge 6$, (T) holds when $\overline\Omega$ is contractible and $\partial\Omega$ is simply connected, by the h-cobordism theorem [Mil65, Section 9, Proposition A]. In $d = 5$ it holds when $\overline\Omega$ is contractible and $\partial\Omega$ is diffeomorphic to $S^4$: capping with a disk gives a homotopy $5$-sphere, which is standard since $\Theta_5 = 0$ [KM63], and the disk theorem of Palais and Cerf gives the ball. In $d = 4$ the smooth Schoenflies problem is open and (T) is assumed. All explicit examples in Section \ref{sec.examples} are images of a ball or an ellipsoid under an explicit diffeomorphism of $\mathbb{R}^d$, so (T) holds for them in every dimension.

## The metric and the monotone quantity {#sec.metric}

Let $\Lambda := (C_2 + 1)/c_1^2$, $M := \sup_{1 \le u \le 3}|\nabla u|$, and for $0 < \delta \le 1$ let $\varphi_\delta = f_\delta(u)$ with $f_\delta' = \Lambda\,\psi((u-1)/\delta)(1 - \psi(u-2))$, where $\psi$ is a smooth step from $0$ to $1$ on $[0,1]$, normalized so that $\varphi_\delta$ is constant on $\Omega$ and $-2\Lambda \le \varphi_\delta \le 0$. Put $\tilde g_\delta := e^{2\varphi_\delta}|dx|^2$, the collar $K_\delta := \{1 \le u \le 1 + \delta\}$, and along a unit-speed $\tilde g_\delta$ geodesic with Euclidean momentum $\xi$, $W := \nabla u\cdot\xi$.

```{=latex}
\begin{lemma}[Monotonicity without star-shape]\label{lem:mono}
```
Along every generalized broken bicharacteristic of $(\Omega^c, \tilde g_\delta)$:

1. $W' \ge -C_2$ in $K_\delta$, $W' \ge -C_2 + \Lambda c_1^2 = 1$ on $\{1 + \delta \le u \le 2\}$ where $f_\delta' = \Lambda$, and $W' \ge 0$ on $\{u \ge 2\}$;
2. $W' \le C'' := C_2 + \Lambda M^2$ and $|W| \le M$ on $\{u \le 3\}$;
3. at a reflection, $W$ jumps from $-a$ to $+a$ with $a \ge 0$.
```{=latex}
\end{lemma}
```

<!-- statement
id: lem-mono
label: PROVED
-->

*Proof.* Along a unit-speed $\tilde g_\delta$-geodesic, $\hat\xi := e^{-\varphi_\delta}\xi$ has $|\hat\xi| = 1$ and the geodesic equation gives $W' = \hat\xi^{T}D^2u\,\hat\xi + f_\delta'(u)|\nabla u|^2$, which yields (1) and (2) from $|\nabla u| \ge c_1$, $\|D^2u\| \le C_2$, $0 \le f_\delta' \le \Lambda$ and $D^2u \ge 0$ for $u \ge 2$. At a reflection point $\nabla u$ is a positive multiple of $\nu$ since $\partial\Omega = \{u = 1\}$ and $u > 1$ outside; the law of reflection flips the normal component of $\xi$ from inward to outward, which is (3). To handle arbitrary contact sets (including gliding and accumulated reflections) on any compact collar interval $I$, pass to $\tilde g_\delta$-geodesic boundary normal coordinates $(y, b)$ on a collar of $\partial\Omega$ in $\overline{\Omega^c}$ ($\partial\Omega = \{b = 0\}$, $b > 0$ in $\Omega^c$), where $\tilde g_\delta = db^2 + h(y, b)$, the cotangent Hamiltonian is $\frac{1}{2}(p^2 + |\eta|_{h(y,b)}^2) = \frac{1}{2}$ with normal momentum $p = \dot b$, and $W = e^{2\varphi_\delta}\dot u = \alpha p + \beta$ with smooth $\alpha := e^{2\varphi_\delta}\partial_b u$ ($\alpha|_{b=0} = e^{\varphi_\delta(1)}|\nabla u| > 0$) and $\beta := e^{2\varphi_\delta}\langle \nabla_y u, \dot y\rangle$ ($\beta|_{b=0} = 0$ since $u \equiv 1$ on $\partial\Omega$). Along any generalized broken bicharacteristic [MS78, MS82; Vas08, Definition 1.1(iii)], $(y, b, \eta)$ satisfy Hamilton's equations at both free and glancing points with uniformly bounded one-sided derivatives and are continuous across reflections, so $(y, b, \eta)$, $\alpha$, and $\beta$ are locally Lipschitz. On $\{t \in I : b(t) > 0\}$, $\dot p = F(y, b, \eta) := -\frac{1}{2}\partial_b(|\eta|_{h(y,b)}^2)$ with $|F| \le M_F < \infty$. At each transverse reflection time $t_i \in I$, $p$ jumps from $-a_i$ to $+a_i$ ($a_i > 0$), and $b$ cannot return to $0$ before $p$ decreases from $a_i$ to $0$, which takes time at least $a_i / M_F$; disjointness of these free intervals yields $\sum_{t_i \in I} a_i \le M_F |I| + 1 < \infty$, so the jumps are summable. Let $K_0 := \{t \in I : b(t) = 0\} \setminus \{t_i\}$ be the closed set of glancing (non-transverse contact) times. Because $p^2 = 1 - |\eta|_{h(y,b)}^2$ is continuous along the generalized broken bicharacteristic in the compressed cotangent bundle and vanishes on $K_0$, we have $p = 0$ on $K_0$ and $\lim_{s\to t} p(s) = 0$ at every $t \in K_0$. For any $\phi \in C_c^\infty(\mathrm{int}(I))$, splitting $-\int_I p\,\phi'\,dt$ over the connected components $(\alpha_k, \beta_k)$ of the open complement $I \setminus K_0$, integrating by parts on $[\alpha_k + \epsilon, \beta_k - \epsilon]$ (which contains only finitely many $t_i$), letting $\epsilon \downarrow 0$ (boundary terms vanish since $p = 0$ at endpoints in $K_0$ and $\phi = 0$ on $\partial I$), and summing over $k$ via $\sum a_i < \infty$ yields the exact distributional derivative $dp = F\,\mathbf{1}_{I\setminus K_0}\,dt + \sum_i 2 a_i \delta_{t_i}$, with no singular continuous part. At any $t_0 \in K_0$ with $F(t_0) > 0$, the ray is strictly diffractive and leaves $\partial\Omega$ immediately in both directions [MS78, MS82], so $t_0$ is isolated in $\{b = 0\}$; hence $F \le 0$ a.e. on $K_0$ and $dp - F\,dt = (-F)\,\mathbf{1}_{K_0}\,dt + \sum_i 2 a_i \delta_{t_i} \ge 0$ on $\{b = 0\}$. By the BV-Lipschitz product rule for $W = \alpha p + \beta$ (using $p = \beta = 0$ on $K_0$, so $p\dot\alpha + \dot\beta = 0$ a.e. on $K_0$, together with $\alpha F|_{b=0} = |\nabla u|\,\mathrm{II}(\hat\xi,\hat\xi) = \hat\xi^T D^2 u\,\hat\xi$ and $f_\delta'(1) = 0$), we obtain $dW = (\hat\xi^T D^2 u\,\hat\xi + f_\delta'(u)|\nabla u|^2)\,dt + \alpha(-F)\,\mathbf{1}_{K_0}\,dt + \sum_i 2\alpha(t_i) a_i \delta_{t_i}$, so $dW$ receives only a non-negative singular-plus-gliding reaction measure supported on $\partial\Omega$, with no singular continuous variation. $\square$

Item (3) replaces the only use of $x\cdot\nu > 0$ in [Per26]: the quantity $W$ jumps upward at every reflection for every domain. Item (1) with the scaling identity $-C_2 + \Lambda c_1^2 = 1$ shows that a ray reaching $\{u \ge 1 + \delta\}$ with $W \ge 0$ escapes to infinity, and a ray in the shell $\{1+\delta \le u \le 2\}$ with $W < 0$ leaves the shell, or turns to $W \ge 0$ and escapes, within time $M$. In $\{u \ge 3\}$ the metric is flat, so rays are straight and escape or enter $\{u \le 3\}$ in finite time. In $\{2 \le u \le 3\}$ we have $u = |x|/R_0$ and $W' \ge \tfrac{1}{3R_0^2}(1 - R_0^2 e^{-2\varphi}W^2)$. So while $W < 0$, either $|W| \le e^{\varphi}/(2R_0)$ and $W' \ge 1/(4R_0^2)$, or $u' = e^{-2\varphi}W \le -1/(2R_0)$. Since $W$ does not decrease there, the ray enters the shell or turns to $W \ge 0$ in finite time, and in the second case it escapes. Hence every forward-trapped ray is eventually confined to $\overline\Omega\cup K_\delta$.

# Compactness and Non-Trapping {#sec.compact}

## Collar confinement {#sec.collar}

```{=latex}
\begin{lemma}[Collar confinement]\label{lem:collar}
```
Let $0 < \delta \le 1$ and $C_{\mathrm{conf}} := 2\max(1,\sqrt{C''})$. If a generalized broken bicharacteristic $\gamma$ of $(\Omega^c,\tilde g_\delta)$ satisfies $\gamma([t-1,t+1]) \subset K_\delta$, then $|W(t)| \le C_{\mathrm{conf}}\sqrt\delta$. Consequently its Euclidean unit tangent $T$ satisfies $|\nu_u\cdot T| \le C_3\sqrt\delta$ at time $t$, where $\nu_u := \nabla u/|\nabla u|$ (which is $\nu$ on $\partial\Omega$) and $C_3 := C_{\mathrm{conf}}e^{2\Lambda}/c_1$. If a geodesic of $(\mathbb{R}^d,\tilde g_\delta)$ satisfies $\gamma([t-1,t+1]) \subset \overline\Omega\cup K_\delta$ and $\gamma(t) \in K_\delta$, the same two bounds hold at time $t$.

Conversely, let a generalized broken bicharacteristic of $(\Omega^c,\tilde g_\delta)$ or a geodesic of $(\mathbb{R}^d,\tilde g_\delta)$ leave a point of $\partial\Omega$ outward with $\nu\cdot T > C_3\sqrt\delta$. Then $u$ increases strictly along it from then on, and it escapes to infinity without meeting $\partial\Omega$ again.
```{=latex}
\end{lemma}
```

<!-- statement
id: lem-collar
label: PROVED
-->

*Proof.* Let $b = |W(t)| > 0$. If $W(t) = b$, put $\tau = \min(1, b/(2C_2))$. On $[t, t+\tau]$ the continuous part of $W$ decreases at rate at most $C_2$ and jumps only go up, so $W \ge b/2$; then no reflection or glide occurs and $u' = e^{-2\varphi}W \ge b/2$. Both endpoints lie in $K_\delta$, so $b\tau/2 \le \delta$, which gives $b \le 2\delta$ or $b^2 \le 4C_2\delta$. If $W(t) = -b$, put $\tau' = \min(1, b/(2C''))$ and run backward: jumps (upward in forward time) only lower $W$ further, and $W(s) \le -b + C''(t-s) \le -b/2$ on $[t-\tau',t]$, which excludes reflections and glides, so $b\tau'/2 \le \delta$. In both cases $b \le C_{\mathrm{conf}}\sqrt\delta$ since $\delta \le \sqrt\delta$. Finally $W = |\nabla u|e^{\varphi}(\nu_u\cdot T)$ and $\varphi \ge -2\Lambda$. For a geodesic of $(\mathbb{R}^d,\tilde g_\delta)$ at a point of $K_\delta$ with $W(t) = b > 0$, the bound $W \ge b/2$ keeps $u$ increasing on $[t,t+\tau]$, so the geodesic does not enter $\Omega$ there and the forward half applies; if $W(t) = -b$, then $u$ increases backward in time on $[t-\tau',t]$ and the backward half applies.

For the converse, $W(0) = b > C_{\mathrm{conf}}\sqrt\delta$. As long as the ray is in $K_\delta$ and $s \le \tau = \min(1, b/(2C_2))$, we have $W \ge b/2$ and $u' \ge b/2$. Since $C'' \ge C_2$ and $\delta \le 1$, $b\tau/2 > \delta$, so the ray leaves $K_\delta$ before time $\tau$ with $W > 0$. In $\{u \ge 1+\delta\}$ Lemma 2 gives $W' \ge 0$ while $W > 0$, so $W$ stays positive, $u$ stays increasing, and the ray escapes. $\square$

## Limits are hugging paths {#sec.limits}

Parametrized by Euclidean arclength, a $\tilde g_\delta$ geodesic satisfies
$$\gamma'' = f_\delta'(u)\,\big(\nabla u - (\nabla u\cdot\gamma')\gamma'\big), \qquad |\gamma''| \le K_0 := \Lambda M,$$
and $\gamma'' = 0$ in $\Omega$.

```{=latex}
\begin{lemma}[Hugging limits]\label{lem:hug}
```
Let $\delta_n \to 0$ and let $\gamma_n : [0,\infty) \to \overline\Omega\cup K_{\delta_n}$ be trapped geodesics of $(\mathbb{R}^d,\tilde g_{\delta_n})$ in Euclidean arclength. After a shift of time by $e^{2\Lambda}$, a subsequence converges in $C^1_{\mathrm{loc}}$ to a hugging path. For generalized broken bicharacteristics of $(\Omega^c,\tilde g_{\delta_n})$ confined to $K_{\delta_n}$, a subsequence converges locally uniformly, with locally uniform convergence of the one-sided unit tangents, to a hugging path that lies on $\partial\Omega$ and is a geodesic of $\partial\Omega$ in $\Sigma_-$.
```{=latex}
\end{lemma}
```

<!-- statement
id: lem-hug
label: PROVED
-->

*Proof.* The curves are bounded in $C^{1,1}$ with constant $K_0$ on every $[0,N]$. Arzelà-Ascoli and a diagonal argument give $\gamma_n \to \gamma$ in $C^1([0,N])$ for all $N$ and $\gamma_n'' \to \gamma''$ weak-star in $L^\infty$. Since $K_{\delta_n}$ shrinks to $\partial\Omega$, $\gamma$ lies in $\overline\Omega$. Where $\gamma \in \Omega$, eventually $\gamma_n'' = 0$, so $\gamma'' = 0$. Let $\rho$ be the signed distance to $\partial\Omega$, positive outside, and $h = \rho\circ\gamma \le 0$; at $t \in Z$, $h$ attains its maximum, so $\nu\cdot\gamma' = 0$. The component of $\gamma_n''$ orthogonal to $\nu_u$ is bounded by $\Lambda M|\nu_u\cdot\gamma_n'| \le \Lambda M C_3\sqrt{\delta_n}$ in the collar by Lemma 3, and its $\nu_u$ component is $f'(u)|\nabla u|(1 - (\nu_u\cdot\gamma_n')^2) \ge 0$. Hence $\gamma'' = \kappa\nu$ a.e. on $Z$ with $\kappa \ge 0$. Since $h \in C^{1,1}$ vanishes on $Z$, $h'' = 0$ a.e. on $Z$, and $h'' = D^2\rho(\gamma',\gamma') + \nu\cdot\gamma''$ gives $\kappa = -\mathrm{II}(\gamma',\gamma') \ge 0$ a.e. on $Z$. If $\mathrm{II}(\gamma',\gamma') \ge \varepsilon > 0$ near some $t_0 \in Z$, then $h'' \ge \varepsilon$ a.e. near $t_0$ (on $Z$ because $\kappa \ge 0$, off $Z$ because $\gamma'' = 0$), so $h > 0$ near $t_0$, a contradiction. For broken bicharacteristics, a reflection changes $\gamma'$ by $2a_i\nu$ with $a_i \le C_3\sqrt{\delta_n}$, and the sum of the $a_i$ is controlled as follows. After a reflection at elevation $a_i$ the ray cannot meet $\partial\Omega$ again before $W$ has decreased to $0$. Here $W = |\nabla u|e^{\varphi}(\nu_u\cdot T)$ is at least $c_1e^{-2\Lambda}a_i$ just after the reflection, it decreases at rate at most $C_2$ in unit $\tilde g_\delta$ time, and $dt = e^{\varphi}ds \le ds$. So there is no contact during the Euclidean length $(c_1e^{-2\Lambda}/C_2)a_i$ after the reflection. These intervals are disjoint for different reflections, so over any finite family of reflections in an interval $I$ the sum of the $a_i$ is at most $(C_2e^{2\Lambda}/c_1)|I| + C_3\sqrt{\delta_n}$, where the last term accounts for the last reflection. The bound does not depend on the family, so it holds for all reflections in $I$, including the case of infinitely many that accumulate. On a gliding interval the ray is a geodesic of $\partial\Omega$, since the metric is a constant multiple of the Euclidean one there to infinite order, and $\gamma_n'' = -\mathrm{II}(\gamma_n',\gamma_n')\nu$ is bounded by $\sup|\mathrm{II}|$, with a non-negative coefficient of $\nu$. The total variation of $\gamma_n'$ on an interval $I$ is $O(|I| + \sqrt{\delta_n})$; Helly's selection theorem gives a limit with $\gamma'' = \kappa\nu$, $\kappa \ge 0$ of bounded density, and $h \equiv 0$ gives $\kappa = -\mathrm{II}(\gamma',\gamma')$ and zero tangential acceleration. $\square$

*The borderline $\mathrm{II} = 0$.* Every step is non-strict: the limit lands in the closed set $\Sigma_-$, which contains inflection directions in $d = 2$ and asymptotic directions in $d \ge 3$. No non-degeneracy hypothesis on the zero set of $\mathrm{II}$ is needed.

```{=latex}
\begin{theorem}[Non-trapping]\label{thm:nontrap}
```
Under (T) and (H\*) there is $\delta_0 > 0$ such that for every $\delta \in (0,\delta_0)$ every generalized broken bicharacteristic of $(\Omega^c,\tilde g_\delta)$ and every geodesic of $(\mathbb{R}^d,\tilde g_\delta)$ leaves every compact set, and there is $T_\delta < \infty$ such that all of them starting in a fixed ball $B_{R_3}$ leave it before time $T_\delta$.
```{=latex}
\end{theorem}
```

<!-- statement
id: thm-nontrap
label: PROVED
-->

*Proof.* Otherwise there are $\delta_n \to 0$ and trapped rays, eventually confined to $\overline\Omega\cup K_{\delta_n}$ by Lemma 2; Lemma 4 gives a forward-infinite hugging path, contradicting (H\*). For fixed $\delta$, the set of generalized broken bicharacteristics through $S^*B_{R_3}$ is compact [MS78, Section 3], and the escape time is upper semicontinuous on it. $\square$

The constants $\delta_0$ and $T_\delta$ come from compactness and are not effective. This is harmless: in the assembly the limits are taken in the order $k \to \infty$, then the cutoff parameter $\varepsilon \to 0$, then $\delta \to 0$, and $T_\delta$ only needs to be finite for each fixed $\delta$.

# Transfer to Counting Functions and Proof of Theorem \ref{thm:main} {#sec.proof}

The proof of [Per26] uses star-shape through the radial foliation of the exterior (its Lemma 1) and through non-trapping of the conformal exterior metric together with escape of non-grazing rays (its Lemmas 2 and 3). Lemma 1, Theorem 3 and the second part of Lemma 3 now supply these. The next proposition states what the rest of the argument needs from the exterior metric.

*Notation.* Let $\mathcal{B}$ be the billiard map of $\Omega$ (called $\beta$ in [Per26]). It acts on the inward unit vectors $\{(y,v) : y \in \partial\Omega,\ |v| = 1,\ v\cdot\nu(y) < 0\}$. The *Santaló measure* $\mu_{\mathrm{Sant}}$ on this set has density $|v\cdot\nu(y)|\,d\sigma(y)\,dv$; it is invariant under $\mathcal{B}$, and we call it normalized when it is divided by its total mass. $\mathrm{Fix}\,\mathcal{B}^p$ is the set of points fixed by $\mathcal{B}^p$.

```{=latex}
\begin{proposition}[Transfer]\label{prop:transfer}
```
Let $d \ge 2$, let $\Omega \subset \mathbb{R}^d$ be bounded with $C^\infty$ boundary and connected complement, and let $\tilde g_\delta$, $0 < \delta < \delta_0$, be smooth metrics on $\mathbb{R}^d$ conformal to the Euclidean one such that:

(A) $\tilde g_\delta$ is a constant multiple of the Euclidean metric on $\overline\Omega$, agrees with this multiple to infinite order along $\partial\Omega$, and is Euclidean for $|x| \ge R_3$, with $R_3$ independent of $\delta$;

(B) the generalized broken bicharacteristics of $(\Omega^c,\tilde g_\delta)$ are determined by their initial data, and for each $\delta$ those of $(\Omega^c,\tilde g_\delta)$ and the geodesics of $(\mathbb{R}^d,\tilde g_\delta)$ leave $\{|x| < R_3\}$ after a finite time $T_\delta$;

(C) there is $C_3$ independent of $\delta$ such that a ray that leaves $\partial\Omega$ into the exterior, forward or backward in time, at elevation greater than $C_3\sqrt\delta$ never meets $\partial\Omega$ again;

(D) $\mu_{\mathrm{Sant}}(\mathrm{Fix}\,\mathcal{B}^p) = 0$ for $1 \le p \le N$.

Then for every minorant $P_N$ of degree $N$ with mean $\mu_0$, as $k \to \infty$,
$$N_D(\Omega,k^2) \le W_d - (4\mu_0-1)B_d + o(k^{d-1}), \qquad N_N(\Omega,k^2) \ge W_d + (4\mu_0-1)B_d + o(k^{d-1}).$$
```{=latex}
\end{proposition}
```

<!-- statement
id: prop-transfer
label: PROVED
-->

*Proof of Proposition \ref{prop:transfer}.* We make the entire spectral transfer self-contained and unconditional in four steps at each fixed $\delta \in (0, \delta_0)$, using only (A), (B), (C), and (D) (removing any unproved dependence on [Per26]). By (A), $\tilde g_\delta = a^2 g_0$ on $\overline\Omega$ (and to infinite order along $\partial\Omega$) for a constant $a = a(\delta) > 0$, so setting $\tilde k := k / a$ gives exact rescaling invariance $N(\widetilde{H}_{\mathrm{int},\delta}^\bullet, \tilde k^2) = N_\bullet(\Omega, k^2)$, $\mathrm{Vol}_{\tilde g_\delta}(\Omega)\tilde k^d = |\Omega| k^d$, and $\mathrm{Area}_{\tilde g_\delta}(\partial\Omega)\tilde k^{d-1} = |\partial\Omega| k^{d-1}$ for $\bullet \in \{D, N\}$. Write $\widetilde{H}_{\mathrm{ref},\delta} := -\Delta_{(\mathbb{R}^d, \tilde g_\delta)}$ and $\widetilde{H}^\bullet := \widetilde{H}_{\mathrm{int},\delta}^\bullet \oplus \widetilde{H}_{\mathrm{ext},\delta}^\bullet$ on $\mathcal{H}_\delta := L^2(\mathbb{R}^d, d\mathrm{vol}_{\tilde g_\delta})$, with relative scattering matrix $S_{\mathrm{rel},\delta}^\bullet(\tilde k) := S_{\mathrm{ref},\delta}(\tilde k)^* S_{\mathrm{ext},\delta}^\bullet(\tilde k)$ and relative spectral shift $\sigma_\delta^\bullet(\lambda) := s_{\mathrm{ext},\delta}^\bullet(\lambda) - s_{\mathrm{ref},\delta}(\lambda)$ (normalized to $0$ on $(-\infty, 0)$, $\det S_{\mathrm{rel},\delta}^\bullet(\tilde k) = e^{-2\pi i \sigma_\delta^\bullet(\tilde k^2)}$).

*Step 1: Unconditional relative inside-outside spectral duality (curved shell scattering, uniform forbidden arc, and normalized lift [Yaf07]).* Set $H_0 := -\Delta_{\mathbb{R}^d}$ on $L^2(\mathbb{R}^d, dx)$ and let $U_\delta : L^2(\mathbb{R}^d, dx) \to \mathcal{H}_\delta$ be the unitary map $(U_\delta f)(x) := (\det \tilde g_\delta(x))^{-1/4} f(x)$ (equal to $I$ outside $B_{R_3}$, where $\tilde g_\delta = g_0$). The wave operators $W_\pm(\widetilde{H}_{\mathrm{ref},\delta}, H_0; U_\delta)$ and $W_\pm(\widetilde{H}_{\mathrm{ext},\delta}^\bullet, H_0; U_\delta)$ exist and are complete [Yaf92], with purely absolutely continuous spectra on $[0, \infty)$ (by the limiting absorption principle [Vai75], Rellich uniqueness outside $B_{R_3}$, and Carleman unique continuation [Aro57, Hor85, Theorem 17.2.6] on connected $\mathbb{R}^d$ and $\Omega^c$). Let $(F_0(\tilde k) f)(\omega) := \frac{\tilde k^{(d-2)/2}}{\sqrt{2}(2\pi)^{d/2}}\int_{\mathbb{R}^d} e^{-i\tilde k x\cdot\omega} f(x)\,dx$ be the free spectral restriction ($\mathrm{Im}\,R_0(\tilde k^2 + i0) = \pi F_0(\tilde k)^* F_0(\tilde k)$), and define the incoming ($-$) and outgoing ($+$) distorted spectral restrictions of $\widetilde{H}_{\mathrm{ref},\delta}$ by
$$\widetilde{F}_1^\pm(\tilde k) := F_0(\tilde k)\,W_\pm(\widetilde{H}_{\mathrm{ref},\delta}, H_0; U_\delta)^* : \mathcal{H}_{\delta,\mathrm{comp}} \to L^2(S^{d-1}).$$
From $W_+^* = S_{\mathrm{ref},\delta} W_-^*$ and $F_0(\tilde k) S_{\mathrm{ref},\delta} = S_{\mathrm{ref},\delta}(\tilde k) F_0(\tilde k)$, we have $\widetilde{F}_1^+(\tilde k) = S_{\mathrm{ref},\delta}(\tilde k)\widetilde{F}_1^-(\tilde k)$, and Stone's formula gives $\mathrm{Im}\,R_1(\tilde k^2 + i0) = \pi\,\widetilde{F}_1^-(\tilde k)^*\widetilde{F}_1^-(\tilde k)$ where $R_1(z) := (\widetilde{H}_{\mathrm{ref},\delta} - z)^{-1}$. Set $c_d(\tilde k) := e^{-i\pi(d-1)/4}/(2\sqrt{\pi\tilde k})$. By stationary phase on $S^{d-1}$, the outgoing spherical-wave part of $(F_0(\tilde k)^* g)(R\theta)$ as $R \to \infty$ is $c_d(\tilde k) R^{-(d-1)/2} e^{i\tilde k R} g(\theta)$. Since $\widetilde{F}_1^-(\tilde k)^* g = \widetilde{F}_1^+(\tilde k)^*(S_{\mathrm{ref},\delta}(\tilde k) g)$ equals $F_0(\tilde k)^* g$ plus an outgoing wave and $F_0(\tilde k)^*(S_{\mathrm{ref},\delta}(\tilde k) g)$ plus an incoming wave [Yaf92, Section 5.2], it is the unique generalized eigenfunction of $\widetilde{H}_{\mathrm{ref},\delta}$ with incoming profile $g$ and outgoing spherical-wave coefficient $S_{\mathrm{ref},\delta}(\tilde k) g$. Moreover, for any compactly supported distribution $f$ supported in $B_{R_3}$ and outgoing solution $u = R_1(\tilde k^2 + i0) f$, Green's identity for $\langle (\widetilde{H}_{\mathrm{ref},\delta} - \tilde k^2) u, \widetilde{F}_1^+(\tilde k)^* h \rangle$ on $B_R$ as $R \to \infty$ (where the incoming part of $\widetilde{F}_1^+(\tilde k)^* h$ drops out and $(-2i\tilde k)(2\pi i |c_d(\tilde k)|^2) = 1$) yields the outgoing asymptotic
$$u(R\theta) = 2\pi i\, c_d(\tilde k)\, R^{-(d-1)/2} e^{i\tilde k R}\,\big(\widetilde{F}_1^+(\tilde k) f\big)(\theta) + O(R^{-(d+1)/2}).$$

Interpolate between $\widetilde{H}_{\mathrm{ref},\delta}$ ($r = \infty$) and $\widetilde{H}^\bullet$ ($r = 0$) via the monotone $\delta$-shell ($D$: $\widetilde{H}_\alpha^D$ with $[u] = 0$, $\partial_{\tilde\nu} u_+ - \partial_{\tilde\nu} u_- = \alpha u$, $r = \alpha^{-1}$, $\varepsilon = +1$, $j = 0$, $B = \widetilde{V} := \tilde\tau_0 \tilde\gamma_0(\bar z)^* : H^{-1/2} \to H^{1/2}$, $\sigma_D = +1/2$, $D_0 = \Lambda_b$) and $\delta'$-shell ($N$: $\widetilde{H}_\beta^N$ with $\partial_{\tilde\nu} u_- = \partial_{\tilde\nu} u_+ = \beta(u_+ - u_-)$, $r = \beta$, $\varepsilon = -1$, $j = 1$, $B = \widetilde{T} := -\tilde\tau_1 \tilde\gamma_1(\bar z)^* : H^{1/2} \to H^{-1/2}$ finite-part normal trace of the double layer, $\sigma_N = -1/2$, $D_0 = \Lambda_b^{-1}$) quadratic forms [Sim78, BLL13, BEL14], where $\tilde\tau_0 u := u|_{\partial\Omega}$, $\tilde\tau_1 u := \partial_{\tilde\nu} u|_{\partial\Omega}$, $\tilde\gamma_j(z) := \tilde\tau_j R_1(z)$, and $\Lambda_b := (1 - \Delta_{(\partial\Omega, \tilde g_\delta)})^{1/2}$. Conjugating $B(z) + r I$ on both sides by $\Lambda_b^{\sigma_\bullet}$ on $L^2(\partial\Omega)$ gives $M_r^\bullet(z) := \Lambda_b^{\sigma_\bullet}(B(z) + r I)\Lambda_b^{\sigma_\bullet}$, $H_i^\bullet := \Lambda_b^{\sigma_\bullet} B(-1)\Lambda_b^{\sigma_\bullet} \ge c_0 I$, $A_r^\bullet := H_i^\bullet + r D_0 \ge c_0 I$, and Krein's resolvent formula
$$D_r^\bullet(z) := (\widetilde{H}^{(r),\bullet} - z)^{-1} - R_1(z) = -\varepsilon\, K_+^\bullet(z)\, M_r^\bullet(z)^{-1}\, K_-^\bullet(z) \qquad (r \in [0, \infty)),$$
with $K_+^\bullet(z) := \tilde\gamma_j(\bar z)^* \Lambda_b^{\sigma_\bullet}$ and $K_-^\bullet(z) := \Lambda_b^{\sigma_\bullet} \tilde\gamma_j(z)$ (both with $+\sigma_\bullet$, so $(B(z) + r I)^{-1} = \Lambda_b^{\sigma_\bullet} M_r^\bullet(z)^{-1} \Lambda_b^{\sigma_\bullet}$ and $K_-^\bullet(z) K_+^\bullet(z) = \varepsilon (M_r^\bullet)'(z)$). Define the distorted boundary traces
$$\widetilde{L}_j^\pm(\tilde k) := \tilde\tau_j \widetilde{F}_1^\pm(\tilde k)^* : L^2(S^{d-1}) \to C^\infty(\partial\Omega), \qquad G_\bullet(\tilde k) := \sqrt{\pi}\,\Lambda_b^{\sigma_\bullet}\widetilde{L}_j^-(\tilde k) \in \mathfrak{S}_1,$$
so $\widetilde{F}_1^+(\tilde k) = S_{\mathrm{ref},\delta}(\tilde k)\widetilde{F}_1^-(\tilde k)$ gives $\widetilde{L}_j^+(\tilde k) = \widetilde{L}_j^-(\tilde k) S_{\mathrm{ref},\delta}(\tilde k)^*$ and $\widetilde{L}_j^+(\tilde k)^* = S_{\mathrm{ref},\delta}(\tilde k)\widetilde{L}_j^-(\tilde k)^*$. Setting $C_\bullet(\tilde k) := G_\bullet(\tilde k) G_\bullet(\tilde k)^* \ge 0$ and $H_\bullet(\tilde k) := \Lambda_b^{\sigma_\bullet}\mathrm{Re}\,B(\tilde k^2 + i0)\Lambda_b^{\sigma_\bullet}$, the resolvent identity $R_1(\tilde k^2 + i0) - R_1(-1) = (\tilde k^2 + 1) R_1(\tilde k^2 + i0) R_1(-1)$ gives a two-order gain on $\partial\Omega$, so $P_\bullet(\tilde k) := \Lambda_b^{\sigma_\bullet}(B(\tilde k^2 + i0) - B(-1))\Lambda_b^{\sigma_\bullet} = -K_\bullet(\tilde k) + i\varepsilon C_\bullet(\tilde k)$ is norm-continuous into $\mathfrak{S}_\infty(L^2(\partial\Omega))$ and
$$M_r^\bullet(\tilde k) := M_r^\bullet(\tilde k^2 + i0) = H_\bullet(\tilde k) + r D_0 + i\varepsilon C_\bullet(\tilde k), \qquad H_\bullet(\tilde k) = H_i^\bullet - K_\bullet(\tilde k) \ge c_0 I - K_\bullet(\tilde k).$$
To derive the curved-metric shell scattering formula directly, fix $g \in L^2(S^{d-1})$ and write the generalized eigenfunction of $\widetilde{H}^{(r),\bullet}$ with the same incoming wave as $u_{\mathrm{ref}} := \widetilde{F}_1^-(\tilde k)^* g$ as $u_r := u_{\mathrm{ref}} + \tilde\gamma_j(\tilde k^2 - i0)^*\phi_r$, where $\tilde\gamma_j(\tilde k^2 - i0)^*\phi_r = R_1(\tilde k^2 + i0)(\tilde\tau_j^*\phi_r)$ is purely outgoing. Imposing the shell transmission condition ($\partial_{\tilde\nu} u_{r,-} - \partial_{\tilde\nu} u_{r,+} = \phi_r = -r^{-1}\tilde\tau_0 u_r$ for $D$, and $u_{r,+} - u_{r,-} = \phi_r = r^{-1}\tilde\tau_1 u_r$ for $N$) yields $(B(\tilde k^2 + i0) + r I)\phi_r = -\varepsilon \tilde\tau_j u_{\mathrm{ref}} = -\varepsilon \widetilde{L}_j^-(\tilde k) g$, hence $\phi_r = -\varepsilon\,\Lambda_b^{\sigma_\bullet} M_r^\bullet(\tilde k)^{-1}\Lambda_b^{\sigma_\bullet}\widetilde{L}_j^-(\tilde k) g$ whenever $M_r^\bullet(\tilde k)$ is invertible. Applying the outgoing spherical-wave formula above to $f = \tilde\tau_j^*\phi_r$ (whose pairing with $\widetilde{F}_1^+(\tilde k)^* h$ is $\langle \phi_r, \widetilde{L}_j^+(\tilde k) h\rangle = \langle \widetilde{L}_j^+(\tilde k)^*\phi_r, h\rangle$) gives the total outgoing coefficient $S^{(r),\bullet}(\tilde k) g = S_{\mathrm{ref},\delta}(\tilde k) g + 2\pi i\,\widetilde{L}_j^+(\tilde k)^*\phi_r$. Multiplying on the left by $S_{\mathrm{ref},\delta}(\tilde k)^*$ and using $S_{\mathrm{ref},\delta}(\tilde k)^*\widetilde{L}_j^+(\tilde k)^* = \widetilde{L}_j^-(\tilde k)^*$ yields
$$S_{\mathrm{rel}}^{(r),\bullet}(\tilde k) := S_{\mathrm{ref},\delta}(\tilde k)^* S^{(r),\bullet}(\tilde k) = I - 2i\varepsilon\, G_\bullet(\tilde k)^* M_r^\bullet(\tilde k)^{-1} G_\bullet(\tilde k).$$

Fix any compact interval $J \subset (0, \infty)$ with $J^2$ disjoint from $\sigma(\widetilde{H}_{\mathrm{int},\delta}^\bullet)$. First, $\ker C_\bullet(\tilde k) = \{0\}$ on $L^2(\partial\Omega)$ for every $\tilde k \in J$: if $C_\bullet(\tilde k) u = 0$, then $G_\bullet(\tilde k)^* u = 0$, so $\phi := \Lambda_b^{\sigma_\bullet} u$ satisfies $\widetilde{L}_j^-(\tilde k)^*\phi = 0$ and hence $\widetilde{L}_j^+(\tilde k)^*\phi = S_{\mathrm{ref},\delta}(\tilde k)\widetilde{L}_j^-(\tilde k)^*\phi = 0$; the outgoing layer potential $w := \tilde\gamma_j(\tilde k^2 - i0)^*\phi$ then has zero outgoing far-field pattern outside $B_{R_3}$, so Rellich uniqueness outside $B_{R_3}$ and Carleman unique continuation [Aro57, Hor85, Theorem 17.2.6] on connected $\Omega^c$ give $w \equiv 0$ in $\Omega^c$, interior uniqueness off $\sigma(\widetilde{H}_{\mathrm{int},\delta}^\bullet)$ gives $w \equiv 0$ in $\Omega$, and the layer jump relation forces $\phi = 0$ and $u = 0$. Therefore $M_r^\bullet(\tilde k) = A_r^\bullet(I + (A_r^\bullet)^{-1} P_\bullet(\tilde k))$ is Fredholm of index $0$ and injective ($\mathrm{Im}\langle u, M_r^\bullet u\rangle = \varepsilon\langle u, C_\bullet u\rangle = 0 \implies u = 0$), hence boundedly invertible on $J \times [0, \infty)$. Second (separately, since injectivity of $C_\bullet = G_\bullet G_\bullet^*$ yields dense range of $G_\bullet$ rather than injectivity of $G_\bullet$), $1 \notin \sigma_p(S_{\mathrm{rel}}^{(r),\bullet}(\tilde k))$ on $J \times [0, \infty)$ by distorted incident-wave uniqueness: if $S_{\mathrm{rel}}^{(r),\bullet}(\tilde k) g = g$ for $g \in L^2(S^{d-1})$, then $\psi := M_r^\bullet(\tilde k)^{-1} G_\bullet(\tilde k) g$ obeys $2i\varepsilon G_\bullet(\tilde k)^*\psi = 0$, so $C_\bullet(\tilde k)\psi = G_\bullet(\tilde k) G_\bullet(\tilde k)^*\psi = 0$, whence $\psi = 0$ by injectivity of $C_\bullet(\tilde k)$ and invertibility of $M_r^\bullet(\tilde k)$ gives $G_\bullet(\tilde k) g = 0$, i.e. $\widetilde{L}_j^-(\tilde k) g = 0$. The distorted incident wave $u_g := \widetilde{F}_1^-(\tilde k)^* g \in H^2_{\mathrm{loc}}(\mathbb{R}^d)$ solves $(-\Delta_{\tilde g_\delta} - \tilde k^2) u_g = 0$ on $\mathbb{R}^d$ with $\tilde\tau_j u_g = 0$ on $\partial\Omega$; interior uniqueness off $\sigma(\widetilde{H}_{\mathrm{int},\delta}^\bullet)$ forces $u_g \equiv 0$ on $\Omega$, and Carleman unique continuation on connected $\mathbb{R}^d$ forces $u_g \equiv 0$ on $\mathbb{R}^d$. Picking $\theta_0 \in C^\infty(\mathbb{R}^d)$ equal to $0$ on $B_{R_3}$ and $1$ outside $B_{R_3 + 1}$, the outgoing Lippmann-Schwinger cutoff identity $\theta_0 u_g = F_0(\tilde k)^* g + R_0(\tilde k^2 + i0)([-\Delta, \theta_0] u_g)$ (extending from $C^\infty(S^{d-1})$ to $L^2(S^{d-1})$ by the limiting absorption principle [Yaf92, Section 5.2]) reduces to $F_0(\tilde k)^* g \equiv 0$, forcing $g = 0$ in $L^2(S^{d-1})$ by injectivity of the Fourier transform on $\mathcal{S}'(\mathbb{R}^d)$.

By weak compactness on $J$ (since $\ker C_\bullet(\tilde k_*) = \{0\}$ and $K_\bullet \in \mathfrak{S}_\infty$), there exists $L = L(\Omega, \delta, J) > 0$ uniform on $J$ such that $H_\bullet(\tilde k) + L C_\bullet(\tilde k) \ge 0$ on $L^2(\partial\Omega)$. For any eigenvalue $s = e^{-i\varepsilon a} \in \sigma(S_{\mathrm{rel}}^{(r),\bullet}(\tilde k)) \setminus \{1\}$ ($a \in (0, 2\pi)$) with eigenvector $g$, setting $\psi := M_r^\bullet(\tilde k)^{-1} G_\bullet(\tilde k) g \neq 0$ and multiplying $(s - 1) g = -2i\varepsilon G_\bullet^*\psi$ by $G_\bullet$ yields $(H_\bullet(\tilde k) + r D_0)\psi = \cot(a/2)\, C_\bullet(\tilde k)\psi$, whence $\cot(a/2) \ge -L$ uniformly on $J \times [0, \infty]$. Thus $a \in [0, 2\pi - \gamma_0(J)]$ ($\gamma_0(J) = 2\,\mathrm{arccot}(L) \in (0, \pi)$), preventing any eigenphase turn from vanishing at the essential spectrum point $1$. Strong continuity of $(H_i^\bullet + r D_0)^{-1}$ on $[0, \infty]$ (to $0$ at $r = \infty$ by injectivity of $D_0$) and $G_\bullet \in \mathfrak{S}_1$ give joint $\mathfrak{S}_1$-continuity of $(\tilde k, r) \mapsto S_{\mathrm{rel}}^{(r),\bullet}(\tilde k) - I$ on $J \times [0, \infty]$. Holomorphic functional calculus cut in the omitted arc produces the trace-norm continuous normalized lift $F^\bullet(\lambda, r) = \varepsilon\sum_j a_j^\bullet(r, \sqrt\lambda)/(2\pi)$ on $J^2 \times [0, \infty]$ with $F^\bullet(\lambda, \infty) = 0$ and $\det S_{\mathrm{rel}}^{(r),\bullet}(\sqrt\lambda) = e^{-2\pi i F^\bullet(\lambda, r)}$.

Fix an integer $m > d + 2$. Differentiating Krein's resolvent formula $(m - 1)$ times at $z = -1$ shows that $r \mapsto T_r^\bullet - T_\infty^\bullet := -(\widetilde{H}^{(r),\bullet} + 1)^{-m} + (\widetilde{H}_{\mathrm{ref},\delta} + 1)^{-m}$ is $\mathfrak{S}_1$-continuous on $[0, \infty]$ and vanishes at $r = \infty$ (every word has total boundary order $-2m < -(d - 1)$). Applying Yafaev [Yaf07, Theorem 2.6 and Corollary 2.7] yields $L^1(J^2)$-continuity of $r \mapsto \xi(\cdot; \widetilde{H}^{(r),\bullet}, \widetilde{H}_{\mathrm{ref},\delta})$ and $\Phi_r^\bullet(z) := \mathrm{Tr}_{\mathcal{H}_\delta}((\widetilde{H}^{(r),\bullet} - z)^{-m} - (\widetilde{H}_{\mathrm{ref},\delta} - z)^{-m}) = -m\int_0^\infty \xi(\lambda)(\lambda - z)^{-m-1}\,d\lambda$. Differentiating Krein's formula $(m - 1)$ times before cycling the trace (using $K_-^\bullet K_+^\bullet = \varepsilon(M_r^\bullet)'$, which cancels the $-\varepsilon$ in $D_r^\bullet$) gives $\Phi_r^\bullet(z) = -\frac{1}{(m-1)!}\mathrm{Tr}_{L^2(\partial\Omega)}(\partial_z^{m-1}(M_r^\bullet(z)^{-1}(M_r^\bullet)'(z)))$, whose upper boundary values $\Phi_r^\bullet(\lambda + i0)$ lie in $C^\infty(J^2)$ because the outgoing reference kernel on a compact collar continues smoothly across $J^2 + i0$ via the free outgoing kernel and compact elliptic Fredholm gluing (with no real poles). Taking imaginary boundary values in $\mathcal{D}'(\mathrm{int}(J^2))$ yields $-\frac{\pi}{(m-1)!}\xi^{(m)} = \mathrm{Im}\,\Phi_r^\bullet(\lambda + i0) \in C^\infty(\mathrm{int}(J^2))$, so $\xi$ has a $C^\infty$ representative on $\mathrm{int}(J^2)$. Hence $n^\bullet(\lambda, r) := \xi - F^\bullet \in \mathbb{Z}$ is constant on $\mathrm{int}(J^2)$ and continuous on $r \in [0, \infty]$, forcing $n^\bullet \equiv 0$. Extending exterior test functions by $0$ on $L^2(\Omega, d\mathrm{vol}_{\tilde g_\delta})$ and subtracting the interior trace (including the Neumann zero mode $\mu_0 = 0$) gives $\sigma_\delta^\bullet(\lambda) = \xi(\lambda; \widetilde{H}^\bullet, \widetilde{H}_{\mathrm{ref},\delta}) + N(\widetilde{H}_{\mathrm{int},\delta}^\bullet, \lambda)$ a.e., while block elimination of $M_0^\bullet(z)^{-1}$ cancels the interior pole $\mu_0(\lambda_0 - z)^{-m}$ at every interior eigenvalue so $\sigma_\delta^\bullet$ extends smoothly across all $\lambda > 0$. Setting $Q_{D,\delta}(\tilde k) := P_N(-\Theta_{\mathrm{rel},\delta}^D(\tilde k)/(2\pi))$ and $Q_{N,\delta}(\tilde k) := P_N(+\Theta_{\mathrm{rel},\delta}^N(\tilde k)/(2\pi))$ (with operator signs $a_p + i b_p$ for $D$ and $a_p - i b_p$ for $N$ inside $-\sum \mathrm{Re}_{\mathrm{op}}((a_p \pm i b_p)(S_{\mathrm{rel},\delta}^\bullet{}^p - I))$) and taking right limits $k_n \downarrow k_0$ yields for all $k > 0$:
$$N_D(\Omega, k^2) \le \sigma_\delta^D(\tilde k^2) - \mathrm{Tr}\,Q_{D,\delta}(\tilde k), \qquad N_N(\Omega, k^2) \ge \sigma_\delta^N(\tilde k^2) + \mathrm{Tr}\,Q_{N,\delta}(\tilde k).$$

*Step 2: Unsmoothed two-term relative spectral-shift asymptotics in all $d \ge 2$.* Put $P_X := \widetilde{H}_{\mathrm{ext},\delta}^\bullet$ (extended by $0$ on $\Omega$), $P_Y := \widetilde{H}_{\mathrm{ref},\delta}$, and $\sigma(r) := \sigma_\delta^\bullet(r^2)$ for $r > 0$. Take even non-negative Schwartz $\rho$ of mass $1$, positive on $[-1, 1]$, with $\mathrm{supp}\,\widehat\rho \subset (-1, 1)$, and set $\rho_T(s) := T\rho(Ts)$ for fixed $T \ge 1$. Close $\mathbb{R}^d$ on a flat torus $\mathbb{T}_L^d$ of side $L \gg R_3 + 10T$ (also large compared with maximum coordinate speed times $T$), keeping $\Omega$ and $\tilde g_\delta$ unchanged inside $B_{R_3}$. By (B), no regular periodic geodesic or billiard orbit of length $\le T$ exists on $(\mathbb{T}_L^d \setminus \overline\Omega, \tilde g_\delta)$ or $(\mathbb{T}_L^d, \tilde g_\delta)$. Applying Safarov [Saf89, Theorem 1.2, (1.7), Section 5 (dispensing with Condition 2), Propositions 2.3 and 2.4, and proof of (2.10)] and convolving with $\rho_T$ eliminates all surviving periodic sawtooth terms (whose frequencies exceed $T$). By finite propagation speed for $|t| < T$, the smoothed odd primitive transfers to $\mathbb{R}^d$, cancelling the exterior $\tilde g_\delta$-volume identically and yielding $(\rho_T * \sigma)(\tilde k) = W_d(\Omega, k^2) \pm B_d(\Omega, k^2) + o_{\delta, T}(k^{d-1})$ ($+$ for $D$, $-$ for $N$).

Next, fix real smooth $\chi, \psi$ with $\chi^2 + \psi^2 = 1$ and $\chi = 1$ on $B_{R_3}$ independently of $T$. Microlocal splitting of $\psi^2$ on the torus cap via [Saf89, (2.8)-(2.10)] shows that the $\psi^2$-weighted smoothed count has leading coefficient $c_d\int\psi^2\,d\mathrm{vol}_{\tilde g_\delta}$ and zero second term; subtracting from the global smoothed count cancels the $T$-growing torus volume and transfers to open space by finite speed, giving $\limsup_{r\to\infty} r^{1-d}\mathrm{Tr}(\chi E_{\sqrt P}([r - 1/T, r + 1/T])\chi) \le C_{\chi,\delta}/T$ for $P \in \{P_X, P_Y\}$ with $C_{\chi,\delta}$ independent of $T$. To unsmooth without assuming positivity of $d\sigma$, apply the dilation-commutator identity [DG14]: let $A$ equal $x\cdot\partial_x + d/2$ outside $B_{R_3 + 2}$ and $0$ on $B_{R_3 + 1}$, and put $C_P := P - \frac{1}{2}[P, A]$ (compactly supported in coefficients and equal to $P$ near $\partial\Omega$). Truncating $A$ far beyond propagation range and comparing on a large torus (where $\langle [P, A] u_j, u_j \rangle = 0$ since $A = 0$ near $\partial\Omega$) proves $\mathrm{Tr}_{\mathrm{rel}}(P_X f(\sqrt{P_X}) - P_Y f(\sqrt{P_Y})) = \mathrm{Tr}(C_X f(\sqrt{P_X})) - \mathrm{Tr}(C_Y f(\sqrt{P_Y}))$ for even Schwartz $f$. Away from zero, $r^2 d\sigma$ is therefore the difference of localized weighted spectral measures. Interior elliptic estimates $\|C_P u\| \le C_\delta(1 + r^2)\|\tilde\chi u\|$ on $P u = r^2 u$ (with Hilbert-Schmidt factorization and Cauchy-Schwarz over partitions) give $\limsup_{r\to\infty} r^{1-d}|d\sigma|([r - 1/T, r + 1/T]) \le C_{1,\delta}/T$ (and polynomial growth at $T = 1$). Telescoping $|\sigma(\tilde k) - \sigma(\tilde k - s/T)|$ in at most $1 + |s|$ windows and integrating against $\rho(s)$ yields $\limsup_{\tilde k\to\infty} \tilde k^{1-d}|\sigma(\tilde k) - (\rho_T * \sigma)(\tilde k)| \le C'_\delta/T$ with $C'_\delta$ independent of $T$. Sending $T \to \infty$ proves
$$\sigma_\delta^D(\tilde k^2) = W_d(\Omega, k^2) + B_d(\Omega, k^2) + o_\delta(k^{d-1}), \qquad \sigma_\delta^N(\tilde k^2) = W_d(\Omega, k^2) - B_d(\Omega, k^2) + o_\delta(k^{d-1}).$$

*Step 3: Vasy total-field propagation, plane-transform outgoing extraction, and missing-line decay.* Set $h := 1/\tilde k$ and $H_h f(x) := \int_{S^{d-1}} e^{ix\cdot\omega/h} f(\omega)\,d\omega$. For $P \in \{\widetilde{H}_{\mathrm{ref},\delta}, \widetilde{H}_{\mathrm{ext},\delta}^\bullet\}$, let $u$ solve $(h^2 P - 1) u = 0$ with homogeneous $\bullet$-data (for $\widetilde{H}_{\mathrm{ext},\delta}^\bullet$) and $u - H_h f$ outgoing. Choosing $\theta \in C^\infty(\mathbb{R}^d)$ equal to $0$ on $B_{R_3 + 1}$ and $1$ outside $B_{R_3 + 2}$ gives $\theta u = H_h f + R_{0,h}^+([-h^2\Delta, \theta] u)$ on $\mathbb{R}^d$ ($R_{0,h}^+ := (-h^2\Delta - 1 - i0)^{-1}$), carrying no inward wavefront outside $\mathrm{supp}(\nabla\theta)$. For any polynomially locally bounded family solving $(h^2 P - 1) u_h = O(h^\infty)$ smoothly with homogeneous $\bullet$-data, lifting a lacunary subsequence $\tilde k_{j+1} > 4\tilde k_j$ to the spacetime wave $U(t, x) := \sum_j \tilde k_j^{-M} e^{-i\tilde k_j t} u_{1/\tilde k_j}(x)$ (obeying the weak Neumann identity [Vas08, (8.1)] or Dirichlet condition termwise) and applying Vasy's propagation theorem [Vas08, Definition 1.1(iii), Theorems 8.1 and 8.5] with time-cutoff Fourier extraction at $\tau = -\tilde k_j$ propagates any failure of rapid microlocal decay backward along generalized broken bicharacteristics to the incoming end. By non-trapping (B), normalizing along any sequence with superpolynomial local $L^2$-growth yields empty incoming wavefront and hence empty wavefront everywhere, a contradiction; thus $u$ obeys polynomial local bounds and $O(h^\infty)$ compact smooth forcing produces $O(h^\infty)$ local solutions and $O(h^\infty)$ outgoing far-field amplitude.

Fix $\chi \in C_c^\infty([0, 1/2]; [0, 1])$ with $\chi \equiv 1$ on $[0, 1/4]$ and take $\tilde k \ge 16$. For any unit rotational-cap packet $\phi_z(\omega; \tilde k) := b_{\tilde k}(\omega; \omega_0) e^{-i\eta_0\cdot\omega/h}$ ($\|\phi_z\|_{L^2(S^{d-1})} = 1$, $b_{\tilde k}(\omega; \omega_0) := \widetilde{A}_{\tilde k}\chi(\tilde k^{1/4}|\omega - \omega_0|) e^{-\frac{\tilde k}{2}|\omega - \omega_0|^2}$) at a transverse point $z$ (or a polynomially smooth family microlocalized at $z$), $H_h\phi_z$ has wavefront solely along $L(z)$ and the total solution $u_{\mathrm{ext}}$ has outgoing wavefront solely along $L(\kappa_{\mathrm{ext},\delta}(z))$. On a plane $x = R e + y$ ($y \perp e$) beyond $\mathrm{supp}(\nabla\theta)$, the semiclassical $y$-Fourier transform $\widehat u_{\mathrm{ext}}(R, p)$ ($q = \sqrt{1 - |p|^2}$, $|p| < 1$) extracts the **total** outgoing field directly:
$$\big(S_{\mathrm{ext},\delta}^\bullet(\tilde k) f\big)(p + q e) = q\, e^{-i R q/h}\,\tfrac{1}{2}\big(1 + h D_R / q\big)\,\widehat u_{\mathrm{ext}}(R, p), \qquad D_R := -i\partial_R,$$
annihilating the negative root of $H_h f$ identically and localizing $y$ to a bounded set in charts $q > c > 0$ modulo $O(h^\infty\langle y \rangle^{-\infty})$ by non-stationary phase. Hence $S_{\mathrm{ext},\delta}^\bullet(\tilde k)\phi_z$ has $L^2$-norm $O(h^\infty)$ outside every neighborhood of $\kappa_{\mathrm{ext},\delta}(z)$. By time reversal $(J f)(\omega) := \overline{f(-\omega)}$, $S_{\mathrm{ref},\delta}(\tilde k)^* = J S_{\mathrm{ref},\delta}(\tilde k) J$, so applying the identical propagation and plane extraction to $(\mathbb{R}^d, \tilde g_\delta)$ localizes $S_{\mathrm{rel},\delta}^\bullet(\tilde k)\phi_z = S_{\mathrm{ref},\delta}^* S_{\mathrm{ext},\delta}^\bullet \phi_z$ to $\kappa_{\mathrm{rel},\delta}(z) := \kappa_{\mathrm{ref},\delta}^{-1}(\kappa_{\mathrm{ext},\delta}(z))$. Iterating $1 \le m \le N$ times via microlocal localization and unitarity localizes $S_{\mathrm{rel},\delta}^\bullet(\tilde k)^m \phi_z$ to $\kappa_{\mathrm{rel},\delta}^m(z)$, giving $\langle \phi_z, S_{\mathrm{rel},\delta}^\bullet(\tilde k)^m \phi_z \rangle \to 0$ whenever $\kappa_{\mathrm{rel},\delta}^m(z) \neq z$. For a bounded missing ray $z \in T^* S^{d-1} \setminus \overline{\mathcal{I}_\delta}$ whose reference geodesic misses $\overline\Omega$, the reference solution $u_z^{\mathrm{ref}}$ is $O_{z,\delta}(h^\infty)$ near $\partial\Omega$; cutting it to $0$ on a neighborhood of $\partial\Omega$ satisfies both homogeneous $D$ and $N$ boundary conditions identically (zero omitted Neumann cutoff derivative!) with compact $O_{z,\delta}(h^\infty)$ forcing, giving $\|(S_{\mathrm{rel},\delta}^\bullet - I)\phi_z\|_{L^2} = O_{z,\delta}(h^\infty)$. For $|\eta_0| > 2 R_3 + 2$, cutting $H_h\phi_z$ to $0$ on $B_{R_3 + 1/2}$ yields $(h^{1/2}/|\eta_0|)^K$ angular non-stationary decay and hence $\|(S_{\mathrm{rel},\delta}^\bullet - I)\phi_z\|_{L^2} \le C_{M,\delta}\tilde k^{-M}(1 + |\eta_0|)^{-M}$ for every $M \ge 1$.

*Step 4: First-entry map, conjugacy, unit-packet frame, Fatou lower bound, and limit $\delta \downarrow 0^+$.* By (A) and (B), every incoming asymptotic ray $z = (\omega, \eta) \in T^* S^{d-1} := \{(\omega, \eta) \in S^{d-1} \times \mathbb{R}^d : \omega\cdot\eta = 0\}$ determines a unique unit-speed $\tilde g_\delta$-geodesic $\gamma_z^{\mathrm{ref}}(t)$ coinciding with $\eta + t\omega$ for $t \ll -1$, with Liouville volume $dz = d\omega\,d\eta$. Let $\mathcal{I}_\delta := \{z \in T^* S^{d-1} : \gamma_z^{\mathrm{ref}}(\mathbb{R}) \cap \Omega \neq \emptyset\}$ be the open $\tilde g_\delta$-shadow set, set $t_1(z) := \inf\{t \in \mathbb{R} : \gamma_z^{\mathrm{ref}}(t) \in \overline\Omega\}$, and define the open transverse first-entry subset $\mathcal{I}_\delta^{\mathrm{trans}} := \{z \in \mathcal{I}_\delta : \dot\gamma_z^{\mathrm{ref}}(t_1(z))\cdot\nu(\gamma_z^{\mathrm{ref}}(t_1(z))) < 0\}$ and the first-entry map
$$\Psi_\delta : \mathcal{I}_\delta^{\mathrm{trans}} \longrightarrow \mathcal{B}_-(\partial\Omega, \tilde g_\delta) := \big\{(y, \tilde v) \in S(\mathbb{R}^d, \tilde g_\delta)|_{\partial\Omega} : \tilde g_\delta(\tilde v, \tilde\nu(y)) < 0\big\}, \qquad \Psi_\delta(z) := \big(\gamma_z^{\mathrm{ref}}(t_1(z)),\, \dot\gamma_z^{\mathrm{ref}}(t_1(z))\big).$$
First, $\Psi_\delta$ is injective: if $\Psi_\delta(z_1) = \Psi_\delta(z_2)$, geodesic uniqueness equates $\gamma_{z_1}^{\mathrm{ref}}(t_1(z_1) + s) = \gamma_{z_2}^{\mathrm{ref}}(t_1(z_2) + s)$ for all $s \in \mathbb{R}$, so matching the incoming straight lines $\eta_j + (t_1(z_j) + s)\omega_j$ for $s \ll -1$ gives $\omega_1 = \omega_2$ and (projecting onto $\omega_1^\perp$) $\eta_1 = \eta_2$. Second, by transversality and the implicit function theorem, $t_1$ and $\Psi_\delta$ are $C^\infty$ and $\Psi_\delta$ is a diffeomorphism onto its open image $\Psi_\delta(\mathcal{I}_\delta^{\mathrm{trans}})$. Since the geodesic flow $\Phi_s$ on $S(\mathbb{R}^d, \tilde g_\delta)$ preserves the Liouville volume form $\mathrm{vol}_{\mathrm{Liouv}}$ and its generator $X_H$, the transverse flux $(2d - 2)$-form $|\iota_{X_H}\mathrm{vol}_{\mathrm{Liouv}}|$ is preserved between the flat incoming section $\Sigma_{\mathrm{in}} := \{(\eta - R\omega, \omega) : (\omega, \eta) \in T^* S^{d-1}\}$ ($R > R_3$, where $\mathrm{vol}_{\mathrm{Liouv}} = dt\,d\eta\,d\omega$ gives $dz = d\omega\,d\eta$) and the boundary section $\mathcal{B}_-(\partial\Omega, \tilde g_\delta)$ (where in $\tilde g_\delta$-normal coordinates $(y, b)$, $\mathrm{vol}_{\mathrm{Liouv}} = db\,d\sigma_{\tilde g_\delta}(y)\,d\tilde v$ and $|\dot b| = |\tilde g_\delta(\tilde v, \tilde\nu(y))|$, giving the Santaló flux measure $d\mu_{\mathrm{Sant},\tilde g_\delta} = |\tilde g_\delta(\tilde v, \tilde\nu(y))|\,d\sigma_{\tilde g_\delta}(y)\,d\tilde v$). Hence $\Psi_\delta^*(d\mu_{\mathrm{Sant},\tilde g_\delta}) = dz$ on $\mathcal{I}_\delta^{\mathrm{trans}}$, i.e. $\mathrm{Vol}_{2d-2}(\Psi_\delta^{-1}(E)) = \mu_{\mathrm{Sant},\tilde g_\delta}(E)$ for every measurable $E \subset \Psi_\delta(\mathcal{I}_\delta^{\mathrm{trans}})$. Identifying $\mathcal{B}_-(\partial\Omega, \tilde g_\delta)$ with the Euclidean inward phase space $\mathcal{B}_-(\partial\Omega) := \{(y, v) \in \partial\Omega \times S^{d-1} : v\cdot\nu(y) < 0\}$ via $\tilde v = a^{-1} v$ scales Santaló measure by the exact constant $a^{d-1}$ ($\mathrm{Area}_{\tilde g_\delta}(\partial\Omega) = a^{d-1}|\partial\Omega|$, total mass $\omega_{d-1}\mathrm{Area}_{\tilde g_\delta}(\partial\Omega)$). Third, every high-elevation state $(y, v) \in \mathcal{B}_-^{\mathrm{entry},\delta} := \{(y, v) \in \mathcal{B}_-(\partial\Omega) : -v\cdot\nu(y) > C_3\sqrt\delta\}$ lies in $\Psi_\delta(\mathcal{I}_\delta^{\mathrm{trans}})$: launching the reversed $\tilde g_\delta$-geodesic from $(y, a^{-1}v)$ into $\Omega^c$ with outward elevation $\nu(y)\cdot(-v) > C_3\sqrt\delta$, Hypothesis (C) prevents any re-intersection with $\partial\Omega$ and (A)-(B) carry it outside $B_{R_3}$ along a unique incoming ray $z \in \mathcal{I}_\delta^{\mathrm{trans}}$ with $\Psi_\delta(z) = (y, a^{-1}v)$. Fourth, tangencies have measure zero in incoming coordinates: every $z \in (\mathcal{I}_\delta \setminus \mathcal{I}_\delta^{\mathrm{trans}}) \cup \partial\mathcal{I}_\delta$ has a reference geodesic $\gamma_z^{\mathrm{ref}}$ tangent to $\partial\Omega$ at some time (at $t_1(z)$ on $\mathcal{I}_\delta \setminus \mathcal{I}_\delta^{\mathrm{trans}}$, and by compactness of $\overline\Omega$ with uniform escape time $T_\delta$ from (B) on $\partial\mathcal{I}_\delta$). Fixing $T > T_\delta$, the backward flow $\Phi_{-T}$ maps the compact $(2d - 3)$-dimensional unit tangent bundle $S(T\partial\Omega, \tilde g_\delta)$ smoothly into $S^*(\mathbb{R}^d \setminus \overline{B_{R_3}})$ (an outward straight line outside $B_{R_3}$ never re-enters), and composing with $(x, \omega) \mapsto (\omega, x - (x\cdot\omega)\omega)$ produces a smooth map $\Pi_{\mathrm{in}} : S(T\partial\Omega, \tilde g_\delta) \to T^* S^{d-1}$ whose image contains $(\mathcal{I}_\delta \setminus \mathcal{I}_\delta^{\mathrm{trans}}) \cup \partial\mathcal{I}_\delta$; since $2d - 3 < 2d - 2$, Sard's theorem gives $\mathrm{Vol}_{2d-2}(\mathcal{I}_\delta \setminus \mathcal{I}_\delta^{\mathrm{trans}}) = \mathrm{Vol}_{2d-2}(\partial\mathcal{I}_\delta) = 0$. In particular, $\mathrm{Vol}_{2d-2}(\overline{\mathcal{I}_\delta}) = \mathrm{Vol}_{2d-2}(\mathcal{I}_\delta^{\mathrm{trans}}) = \mu_{\mathrm{Sant},\tilde g_\delta}(\Psi_\delta(\mathcal{I}_\delta^{\mathrm{trans}})) \le \omega_{d-1}\mathrm{Area}_{\tilde g_\delta}(\partial\Omega)$.

Define $\mathcal{B}_-^{\mathrm{good},\delta,N} := \{(y, v) \in \mathcal{B}_-(\partial\Omega) : \mathcal{B}^{-j}(y, v) \in \mathcal{B}_-^{\mathrm{entry},\delta} \text{ for } j = 0, \dots, N\}$ and $\mathcal{U}_{\mathrm{good},\delta}^{(N)} := \Psi_\delta^{-1}(\mathcal{B}_-^{\mathrm{good},\delta,N}) \subset \mathcal{I}_\delta^{\mathrm{trans}}$. Since $-v_j\cdot\nu(y_j) > C_3\sqrt\delta > 0$ at every step $j = 0, \dots, N$, all interior chords cross $\partial\Omega$ transversely (automatically excluding internal tangencies), $\mathcal{B}_-^{\mathrm{good},\delta,N}$ is open and contained in $\mathcal{B}_-^{\mathrm{entry},\delta} \subset \Psi_\delta(\mathcal{I}_\delta^{\mathrm{trans}})$, and forward escape (C) of the reflected exterior ray together with backward escape (C) of the subsequent entry chord gives exact $N$-step conjugacy $\Psi_\delta(\kappa_{\mathrm{rel},\delta}^m(z)) = \mathcal{B}^{-m}(\Psi_\delta(z))$ on $\mathcal{U}_{\mathrm{good},\delta}^{(N)}$ ($1 \le m \le N$). The low-elevation band $\mathcal{B}_- \setminus \mathcal{B}_-^{\mathrm{entry},\delta}$ has normalized Santaló measure $\eta_d(\delta) := \omega_{d-1}^{-1}\int_{0 < s \le \tau} s\,|S^{d-2}|(1 - s^2)^{(d-3)/2}\,ds = 1 - (1 - \tau^2)^{(d-1)/2}$ ($\tau := \min(1, C_3\sqrt\delta)$). By exact measure preservation of $\Psi_\delta$ and $\mathcal{B}$-invariance of $\mu_{\mathrm{Sant}}$, we obtain both the lower bound on the positive main term,
$$\mathrm{Vol}_{2d-2}\big(\mathcal{U}_{\mathrm{good},\delta}^{(N)}\big) = \mu_{\mathrm{Sant},\tilde g_\delta}\big(\mathcal{B}_-^{\mathrm{good},\delta,N}\big) \;\ge\; \big(1 - (N + 1)\eta_d(\delta)\big)\,\omega_{d-1}\mathrm{Area}_{\tilde g_\delta}(\partial\Omega),$$
and, subtracting from $\mathrm{Vol}_{2d-2}(\overline{\mathcal{I}_\delta}) \le \omega_{d-1}\mathrm{Area}_{\tilde g_\delta}(\partial\Omega)$, the complementary upper bound $\mathrm{Vol}_{2d-2}(\overline{\mathcal{I}_\delta} \setminus \mathcal{U}_{\mathrm{good},\delta}^{(N)}) \le (N + 1)\eta_d(\delta)\,\omega_{d-1}\mathrm{Area}_{\tilde g_\delta}(\partial\Omega)$.

For the unit packets $\phi_z(\omega; \tilde k) = b_{\tilde k}(\omega; \omega_0) e^{-i\tilde k \eta_0\cdot\omega}$ ($\mathrm{supp}\,b_{\tilde k}(\cdot; \omega_0) \subset \{|\omega - \omega_0| \le \frac{1}{2}\tilde k^{-1/4} \le \frac{1}{4}\}$), applying Fourier inversion in $\eta_0 \in \omega_0^\perp$ on the upper hemisphere with projection Jacobian $1/|\omega\cdot\omega_0|$ and defining the rotation-invariant normalization scalar
$$I_{\tilde k} := \int_{S^{d-1}} \frac{|b_{\tilde k}(\omega; \omega_0)|^2}{|\omega\cdot\omega_0|}\,d\omega_0 \;=\; 1 + O(\tilde k^{-1})$$
(independent of $\omega \in S^{d-1}$ by $O(d)$-invariance of $b_{\tilde k}$ and unit $L^2$-normalization) gives the exact frame trace formula $\mathrm{Tr}(A) = c_{\tilde k}\int_{T^* S^{d-1}} \langle \phi_z, A\phi_z \rangle\, dz$ for all $A \in \mathfrak{S}_1(L^2(S^{d-1}))$ with $c_{\tilde k} := (\tilde k/(2\pi))^{d-1}/I_{\tilde k} = (\tilde k/(2\pi))^{d-1}(1 + O(\tilde k^{-1}))$. Split $\mathrm{Tr}\,Q_{\bullet,\delta}(\tilde k)$ into $\{|\eta_0| > 2 R_3 + 2\}$ (which contributes $O_\delta(\tilde k^{-\infty})$ by Step 3) and the compact impact set $B_{R_3}^{\mathrm{imp}} := \{|\eta_0| \le 2 R_3 + 2\} \supset \overline{\mathcal{I}_\delta}$. By (D) and measure preservation of $\Psi_\delta$, $\kappa_{\mathrm{rel},\delta}^m(z) \neq z$ ($1 \le m \le N$) holds a.e. on $\mathcal{U}_{\mathrm{good},\delta}^{(N)}$, so $\langle \phi_z, Q_{\bullet,\delta}(\tilde k)\phi_z \rangle \to \mu_0$ a.e. on $\mathcal{U}_{\mathrm{good},\delta}^{(N)}$ and $\to 0$ on $B_{R_3}^{\mathrm{imp}} \setminus \overline{\mathcal{I}_\delta}$ by Step 3, while $\langle \phi_z, Q_{\bullet,\delta}(\tilde k)\phi_z \rangle + m \ge 0$ everywhere by $P_N \ge -m$. Applying Fatou's lemma to $\langle \phi_z, Q_{\bullet,\delta}(\tilde k)\phi_z \rangle + m$ on $B_{R_3}^{\mathrm{imp}}$, subtracting $m\,\mathrm{Vol}_{2d-2}(B_{R_3}^{\mathrm{imp}})$, substituting the lower bound on $\mathrm{Vol}_{2d-2}(\mathcal{U}_{\mathrm{good},\delta}^{(N)})$ and the upper bound on $\mathrm{Vol}_{2d-2}(\overline{\mathcal{I}_\delta} \setminus \mathcal{U}_{\mathrm{good},\delta}^{(N)})$, and dividing by $4 B_d(\Omega, k^2)$ (using $c_{\tilde k}\omega_{d-1}\mathrm{Area}_{\tilde g_\delta}(\partial\Omega)/(4 B_d(\Omega, k^2)) = 1/I_{\tilde k} \to 1$) yields at fixed $\delta$:
$$\liminf_{k\to\infty} \frac{\mathrm{Tr}\,Q_{\bullet,\delta}(\tilde k)}{4 B_d(\Omega, k^2)} \;\ge\; \mu_0\big(1 - (N + 1)\,\eta_d(\delta)\big) - m(N + 1)\,\eta_d(\delta) \;=\; \mu_0 - (\mu_0 + m)(N + 1)\,\eta_d(\delta).$$
Combining this with Steps 1 and 2 gives
$$N_D(\Omega, k^2) \le W_d - (4\mu_0 - 1)B_d + 4(\mu_0 + m)(N + 1)\,\eta_d(\delta)\,B_d + o_\delta(k^{d-1}),$$
and the symmetric Neumann bound. Taking $k \to \infty$ first at each fixed $\delta$ and then letting $\delta \downarrow 0^+$ (since the left-hand side is independent of $\delta$ and $\eta_d(\delta) \to 0$) completes the proof. $\square$

*Proof of Theorem \ref{thm:main}.* We check the hypotheses of Proposition \ref{prop:transfer} for the metrics $\tilde g_\delta$ of Section \ref{sec.conformal}. The complement of $\Omega$ is connected by (T), and (A) holds by construction.

*Hypothesis (B).* Finite escape time is Theorem 3. Hypothesis (F) is not assumed in [Per26]. We assume it so that generalized broken bicharacteristics are uniquely determined by their initial data [MS78]. The conformal factor is constant to infinite order along $\partial\Omega$, so a $\tilde g_\delta$ geodesic tangent to $\partial\Omega$ agrees with its tangent line to infinite order at the contact point, and finite contact for lines gives finite contact for these geodesics. Theorem 3 does not use (F).

*Hypothesis (C).* This is the second part of Lemma 3, applied to the ray and to the reversed ray.

*Hypothesis (D).* For $p = 1$ the set $\mathrm{Fix}\,\mathcal{B}$ is empty. For $p = 2$, $\mathrm{Fix}\,\mathcal{B}^2$ consists of normal-incidence rays, a null set for every smooth domain. For $p = 3$ Vorobets [Vor94] proves the null property in every dimension without convexity, for a class of boundaries that contains the smooth ones. For $p = 4$ in the plane Glutsyuk and Kudryashov [GK12] prove it for piecewise $C^4$ boundaries without convexity.

*Constants.* The minorants of [Vaa85] and [Per26] give
$$(\mu_0, c) = \big(\tfrac13, \tfrac13\big),\ \big(\tfrac{119}{400}, \tfrac{19}{100}\big),\ \big(\tfrac{17}{50}, \tfrac{9}{25}\big),\ \big(\tfrac38, \tfrac12\big),\ \big(\tfrac25, \tfrac35\big), \qquad c = 4\mu_0 - 1,$$
with floors $m_2 < 0.071$, $0$, $0$, $m_3 \le 0.09$ and $m_4 < 0.096$. For the statement on holes, let $\Omega = \Omega_{\mathrm{out}}\setminus\bigcup_i\overline{H_i}$ with holes as in [Per26, Corollary 1]. Neumann bracketing gives $N_N(\Omega) \ge N_N(\Omega_{\mathrm{out}}) - \sum_i N_N(H_i)$; apply the bound above to $\Omega_{\mathrm{out}}$ and the assumed bound $N_N(H_i,k^2) \le W_d + B_d + o(k^{d-1})$ to each hole. For holes of fixed size this bound is a hypothesis, as in [Per26, Corollary 1]; it holds for example under Ivrii's condition on each hole [Ivr80], [SV97, Theorem 1.6.1]. $\square$

# Explicit Non-Star-Shaped Families {#sec.examples}

*Proof of Theorem \ref{thm:examples}.* The three subsections below prove the three items in order.

## Bent ellipsoids {#sec.bent}

Let $A, B, \beta > 0$ and $\Phi(x_1,x'') = (x_1 - \beta|x''|^2, x'')$, a polynomial diffeomorphism with polynomial inverse. Put $E = \{x_1^2/A^2 + |x''|^2/B^2 < 1\}$ and $\Omega = \Phi(E)$. Then (T) holds, and (F) holds because $\partial\Omega$ is a real algebraic hypersurface whose preimage under $\Phi$ is an ellipsoid, which contains no segment and no planar parabola arc.

The planar profile is $c(t) = (A\cos t - \beta B^2\sin^2 t,\ B\sin t)$ with $c'\times c'' = B(A + 2\beta B^2\cos^3 t)$, so with $b_0 = 2\beta B^2/A$ the boundary is concave exactly where $\cos^3 t < -1/b_0$. The outward normal is $n(t) = (B\cos t,\ \sin t\,(A + 2\beta B^2\cos t))$ and, for $p = (X,Y)$,
$$D(t) := (c(t) - p)\cdot n(t) = B\,S_X(t) - Y\sin t\,(A + 2\beta B^2\cos t), \qquad S_X(t) := A + \cos t\,(\beta B^2\sin^2 t - X).$$

*Criterion (V).* For $x_0 = (\beta B^2, 0)$, $S_X(t) = A - \beta B^2\cos^3 t \ge A$ where $\cos t \le 0$, which contains the concave arc. In $d \ge 3$, $\Omega$ is the body of revolution of the profile about the $x_1$ axis; its principal curvatures have the signs of $A + 2\beta B^2\cos^3 t$ (meridian) and $A + 2\beta B^2\cos t$ (parallel), so every point carrying a direction with $\mathrm{II} \le 0$ has $\cos t < 0$, where $(x - x_0)\cdot\nu > 0$ by the planar computation. So (V) holds in every dimension and for every $b_0$.

*Not star-shaped.* Since the $Y$ term is odd in $t$, $D(t) + D(-t) = 2BS_X(t)$. If $X > A$ then $D(0) = B(A - X) < 0$. If $X \le A$, at $\cos t = -1/\sqrt3$,
$$S_X \le A\Big(1 + \frac{1}{\sqrt3}\Big) - \frac{2\beta B^2}{3\sqrt3} < 0 \iff b_0 > 3 + 3\sqrt3 \approx 8.196.$$
Either way some $D(\pm t) < 0$, which is impossible on the boundary of a domain star-shaped about $p$. In $d \ge 3$ the kernel of a star-shaped body of revolution is convex and rotation invariant, so it meets the axis and the planar argument applies. With $A = B = 1$, $\beta = 5$ we get $b_0 = 10$.

## Deep C-shapes and U-shapes {#sec.cshape}

Take the annular sector $\{1 < r < 2,\ |\theta| < \theta_0\}$ capped by half disks of radius $1/2$ centered at $\tfrac32 e_r(\pm\theta_0)$, with $\theta_0 = 3\pi/4$ (a C) or $5\pi/8$ (a U). The model lies in $|\theta| \le \theta_0 + \arcsin\tfrac13 < 2.75$. Let $f = g(r) + 2\theta^2$ with $g(r) = -r + 128(r-1)^2$. In the polar orthonormal frame, $H_{rr} = 256$, $H_{\theta\theta} \ge (4 - r)/r^2 \ge 1/2$ on $1 \le r \le 2$, and $|H_{r\theta}| = 4|\theta|/r^2 \le 11$, so $\det H \ge 7$, $\mathrm{tr} H \le 515$, and $D^2 f \ge \tfrac{7}{515} I$. Also $|\nabla f| < 270$. The only concave boundary part of the model is the inner arc $r = 1$, where $\nu = -e_r$ and $\partial_\nu f = -g'(1) = 1$. Smooth the four junctions so that boundary points and unit normals move by at most $\eta < 1/1000$, every point with curvature $\le 0$ stays within $\eta$ of the inner arc, and the curvature has only simple zeros. At such a point the gradient of $f$ changes by at most $515\eta$ and the normal by at most $\eta$, so $\partial_\nu f \ge 1 - 785\eta > 0$. So (V$_h$) holds, and (F) holds since the curvature has only simple zeros. The two-bounce orbit of Section \ref{sec.obstructions}(a) is in the exterior, and the normals $(0,-1)$ at $(0,1)$ and $(0,1)$ at $(0,-1)$ exclude every star center, since the two values of $(x-x_0)\cdot\nu$ add up to $-2$.

## Thin Fermi spindles {#sec.spindles}

Let $\sigma : [-L, L] \to \mathbb{R}^d$ be an embedded unit-speed curve with curvature vector $\varkappa(s)$ in a Bishop frame, $K = \sup|\varkappa|$, $K' = \sup|\varkappa'|$, let $\rho$ be so small that the Fermi map $(s,y) \mapsto \sigma(s) + y$ is a diffeomorphism near the closed spindle, and let $\Omega = \{\sigma(s) + y : s^2/L^2 + |y|^2/\rho^2 < 1,\ y \perp \sigma'(s)\}$. With $f = s^2 + q|y|^2$ in Fermi coordinates, $J = 1 - y\cdot\varkappa$, $q = \max(1, 288L^2K^2)$, and $\rho K \le 1/2$, $\rho \le 1/(8LK')$, $\rho \le 1/(6qK)$, the Hessian in an orthonormal frame has $H_{11} \ge 1/J^2 \ge 4/9$, off-diagonal block of norm $\le 8LK$, and lower block $2q I$; the Schur test gives $D^2 f \ge \tfrac29 I$. The outward normal is parallel to the gradient of $s^2/L^2 + |y|^2/\rho^2$, and $\partial_\nu f$ is a positive multiple of $4s^2/(L^2J^2) + 4q|y|^2/\rho^2 > 0$, so (V$_h$) holds everywhere on $\partial\Omega$. Now let $\sigma$ be a planar curve, let $s_1, s_2 \in (-L,L)$ have parallel tangent lines, and put $m = \min_i\sqrt{1 - s_i^2/L^2}$. The boundary points of $\Omega$ over $s_1$ and $s_2$ on the sides facing each other have normals within slope $2\rho/(Lm)$ of the common normal direction. If the tangent lines are more than $2\rho(1 + 2\mathrm{diam}\Omega/(Lm))$ apart, a star center would have to lie in two half-spaces whose intersection misses $\Omega$, so $\Omega$ is not star-shaped. For fixed $s_1, s_2$ with distinct tangent lines this holds for all small $\rho$. It applies to $\sigma(x) = (x, a\sin x)$ on $[-\pi,\pi]$, to logarithmic spiral arcs $r = e^{b\theta}$ of turning $> \pi$, and to circular arcs of turning $> \pi$.

For (F), note first that a bounded domain with real analytic boundary satisfies it. Suppose a line $\ell$ meets $\partial\Omega$ to infinite order at a point. A real analytic local defining function then vanishes on $\ell$ near that point, so the interior of $\{t : \ell(t) \in \partial\Omega\}$ is not empty. This interior is open, and it is also closed, since at a limit point the local defining function vanishes along $\ell$ on an interval and hence near the point. So $\ell \subset \partial\Omega$, which is impossible for a bounded domain. In the three examples $\sigma$ is real analytic up to and past its endpoints, so the Bishop frame and the Fermi map are real analytic, and $\partial\Omega$ is the image of an ellipsoid under a real analytic diffeomorphism. So (F) holds in every dimension. $\square$

# Lean 4 Formalization {#sec.lean}

The algebraic layer is formalized in a standalone zero-Mathlib Lean 4 package `PolyaBeyondStarShaped` (toolchain `v4.36.0`) over an abstract ordered field with an exact-rational instance. It contains: the reflection jump $-a \mapsto a$ and the resulting monotonicity of $W$ across reflections (Lemma 2(3)); the conformal scaling identity $-C_2 + \Lambda c_1^2 = 1$ for $\Lambda = (C_2 + 1)/c_1^2$ and the lower bounds of Lemma 2(1); the five constants $c = 4\mu_0 - 1$ of Theorem \ref{thm:main} as exact rationals with their strict ordering $19/100 < 1/3 < 9/25 < 1/2 < 3/5$; and the two-term reduction showing that a surplus $c > 0$ and an error $e$ with $e < c$ give a strict Weyl gap. The analytic steps (Sections 3 and 4) are not formalized. The package builds with `lake build` under the pinned toolchain with no `sorry` and no `admit`. For the ten theorems listed in `AxiomsCheck.lean`, `#print axioms` reports no axiom for three and only `propext` for the other seven.

# Concluding remarks {#sec.concluding}

Under (T), (F) and (H\*) the conformal exterior method gives an independent, self-contained proof of the bounds of Theorem \ref{thm:main} as $k \to \infty$. For bounded simply connected smooth planar domains (H\*) always holds (Proposition 2). In higher dimensions star-shape is one sufficient condition among many; a more flexible one is a strictly convex function that increases off the non-convex part of the boundary. The deep bowl shows that for some domains no metric equal to a constant multiple of the Euclidean one on $\overline\Omega$ removes every trapped exterior ray, so no extension to arbitrary smooth domains follows from this conformal exterior mechanism. Stronger unconditional asymptotic bounds ($c = 1/2$ in all $d \ge 2$ and $c = 3/5$ in $d = 2$) for all bounded smooth Euclidean domains were already proved by Filonov and Safarov [FS10, Theorem 1.4 and proof of Theorem 2.1 at (2.3)] (with [Vor94]) and Glutsyuk and Kudryashov [GK12, Theorem 2]; no priority claim is made over those results.

# Version history {#sec.version-history .unnumbered}

**Version 1.1 (26 December 2026).** Makes Proposition \ref{prop:transfer} completely self-contained and unconditional (removing reliance on unrefereed imports from [Per26]): installs the uniform forbidden-arc form comparison and resolvent-power trace smoothness proof of relative inside-outside duality [Yaf07] (Step 1), the compact-torus comparison [Saf89] and dilation-commutator unsmoothing [DG14] proof of two-term relative spectral-shift asymptotics across all $d \ge 2$ (Step 2), Vasy total-field propagation [Vas08] with plane-transform outgoing extraction and zero-boundary-derivative missing-line cutoffs (Step 3), and exact unit-packet frame Fatou/dominated-convergence assembly (Step 4). Notes the distributional positive outward conormal reaction in Lemma 2 and pairwise disjoint hole closures in Theorem 1. Explicitly credits Filonov and Safarov [FS10, Theorem 1.4 and proof of Theorem 2.1 at (2.3)] and Glutsyuk and Kudryashov [GK12, Theorem 2] across the manuscript, reframing the paper as an independent conformal-exterior-metric proof.

**Version 1.0.1 (23 December 2026).** Stamped the Zenodo DOI and bibliographic metadata.

# Code and data {#sec.code}

The paper uses no data. The directory `lean/`, distributed with this paper, holds the Lean 4 package (`OrderedField.lean`, `ReflectionMonotonicity.lean`, `ConformalScaling.lean`, `TierConstants.lean`, `Assembly.lean`, `AxiomsCheck.lean`) and its `README.md`. The directory `code/` holds two short Python scripts and their outputs: an exact rational check of the constants of Theorem \ref{thm:main}, and a floating point sanity check of the five minorants on a grid, which is not a proof.

The code and data are archived at https://github.com/mik-tf/polya-beyond-starshaped (DOI: 10.5281/zenodo.25569903).

# Use of AI {#sec.ai .unnumbered}

Claude (Anthropic) and Gemini (Google) were used in December 2026, under the author's direction, for derivations, code, checks, literature search and drafting.

# References {#sec.refs .unnumbered}

[ABB87] S. B. Alexander, I. D. Berg, R. L. Bishop, "The Riemannian obstacle problem", Illinois J. Math. 31 (1987), 167-184. https://doi.org/10.1215/ijm/1255989406

[Ale24] J. W. Alexander, "On the subdivision of 3-space by a polyhedron", Proc. Nat. Acad. Sci. USA 10 (1924), 6-8. https://doi.org/10.1073/pnas.10.1.6

[Aro57] N. Aronszajn, "A unique continuation theorem for solutions of elliptic partial differential equations or inequalities of second order", J. Math. Pures Appl. (9) 36 (1957), 235-249.

[BEL14] J. Behrndt, P. Exner, V. Lotoreichik, "Schrödinger operators with $\delta$ and $\delta'$-interactions on Lipschitz surfaces and chromatic numbers of associated partitions", Rev. Math. Phys. 26 (2014), 1450015. https://doi.org/10.1142/S0129055X14500159

[BLL13] J. Behrndt, M. Langer, V. Lotoreichik, "Schrödinger operators with $\delta$ and $\delta'$-potentials supported on hypersurfaces", Ann. Henri Poincaré 14 (2013), 385-423. https://doi.org/10.1007/s00023-012-0189-5

[DG14] S. Dyatlov, C. Guillarmou, "Microlocal limits of plane waves and Eisenstein functions", Ann. Sci. Éc. Norm. Supér. (4) 47 (2014), 371-448 (and "Scattering phase asymptotics", preprint). https://doi.org/10.24033/asens.2217

[FLPS23] N. Filonov, M. Levitin, I. Polterovich, D. A. Sher, "Pólya's conjecture for Euclidean balls", Invent. Math. 234 (2023), 129-169. https://doi.org/10.1007/s00222-023-01198-1

[FS10] N. D. Filonov, Yu. G. Safarov, "Asymptotic estimates of the difference between the Dirichlet and Neumann counting functions", Funct. Anal. Appl. 44 (2010), 286-294. https://doi.org/10.1007/s10688-010-0039-5

[GK12] A. Glutsyuk, Yu. Kudryashov, "No planar billiard possesses an open set of quadrilateral trajectories", J. Mod. Dyn. 6 (2012), 287-326.

[Hat] A. Hatcher, *Notes on Basic 3-Manifold Topology*, Theorem 1.1. https://pi.math.cornell.edu/~hatcher/3M/3Mdownloads.html

[HHZ26] H. Hu, L. H. Huang, W. Zou, "Ivrii's conjecture and the two-term Weyl law in the plane", arXiv:2612.30032 (2026). https://arxiv.org/abs/2612.30032

[Hor85] L. Hörmander, *The Analysis of Linear Partial Differential Operators III*, Grundlehren der mathematischen Wissenschaften 274, Springer, Berlin, 1985.

[Ivr80] V. Ja. Ivrii, "Second term of the spectral asymptotic expansion of the Laplace-Beltrami operator on manifolds with boundary", Funct. Anal. Appl. 14 (1980), 98-106. https://doi.org/10.1007/BF01086550

[KM63] M. A. Kervaire, J. W. Milnor, "Groups of homotopy spheres. I", Ann. of Math. 77 (1963), 504-537. https://doi.org/10.2307/1970128

[Li26] Y. Li, "Pólya's Conjecture for the Neumann Eigenvalues on Euclidean Balls", arXiv:2607.25958 (2026). https://arxiv.org/abs/2607.25958

[Mil63] J. Milnor, *Morse Theory*, Annals of Mathematics Studies 51, Princeton University Press, 1963.

[Mil65] J. Milnor, *Lectures on the h-Cobordism Theorem*, Princeton University Press, 1965.

[Moi77] E. E. Moise, *Geometric Topology in Dimensions 2 and 3*, Graduate Texts in Mathematics 47, Springer, 1977.

[MS78] R. B. Melrose, J. Sjöstrand, "Singularities of boundary value problems. I", Comm. Pure Appl. Math. 31 (1978), 593-617. https://doi.org/10.1002/cpa.3160310504

[MS82] R. B. Melrose, J. Sjöstrand, "Singularities of boundary value problems. II", Comm. Pure Appl. Math. 35 (1982), 129-168. https://doi.org/10.1002/cpa.3160350202

[Pal60] R. S. Palais, "Extending diffeomorphisms", Proc. Amer. Math. Soc. 11 (1960), 274-277. https://doi.org/10.2307/2032968

[Per26] M. Perreault, "Asymptotic Dirichlet and Neumann Pólya Bounds for All Smooth Strictly Star-Shaped Domains in All Dimensions via Conformal Exterior Metrics", Zenodo (2026). https://doi.org/10.5281/zenodo.25467547

[Pol54] G. Pólya, *Mathematics and Plausible Reasoning*, Vol. II, Princeton University Press, 1954.

[Pol61] G. Pólya, "On the eigenvalues of vibrating membranes", Proc. London Math. Soc. (3) 11 (1961), 419-433. https://doi.org/10.1112/plms/s3-11.1.419

[Pom92] Ch. Pommerenke, *Boundary Behaviour of Conformal Maps*, Grundlehren der mathematischen Wissenschaften 299, Springer, 1992.

[Rob94] D. Robert, "Relative time-delay for perturbations of elliptic operators and semiclassical asymptotics", J. Funct. Anal. 126 (1994), 36-82. https://doi.org/10.1006/jfan.1994.1141

[Saf89] Yu. G. Safarov, "Exact asymptotics of the spectrum of a boundary value problem, and periodic billiards", Math. USSR Izv. 33 (1989), 553-573. https://doi.org/10.1070/IM1989v033n03ABEH000856

[See80] R. Seeley, "An estimate near the boundary for the spectral function of the Laplace operator", Amer. J. Math. 102 (1980), 869-902. https://doi.org/10.2307/2374196

[Sim78] B. Simon, "A canonical decomposition for quadratic forms with applications to monotone convergence theorems", J. Funct. Anal. 28 (1978), 377-385. https://doi.org/10.1016/0022-1236(78)90094-0

[SV97] Yu. Safarov, D. Vassiliev, *The Asymptotic Distribution of Eigenvalues of Partial Differential Operators*, Transl. Math. Monographs 155, AMS, 1997.

[TW26a] Q. Tang, Z. Wang, "Strict Dirichlet Pólya Inequality for Simply Connected Planar Domains", arXiv:2610.13139 (2026). https://arxiv.org/abs/2610.13139

[TW26b] Q. Tang, Z. Wang, "Strict Neumann Pólya Inequality for Simply Connected Planar Lipschitz Domains", arXiv:2612.14211 (2026). https://arxiv.org/abs/2612.14211

[Vaa85] J. D. Vaaler, "Some extremal functions in Fourier analysis", Bull. Amer. Math. Soc. 12 (1985), 183-216. https://doi.org/10.1090/S0273-0979-1985-15349-2

[Vai75] B. R. Vainberg, "On the short wave asymptotic behaviour of solutions of stationary problems and the asymptotic behaviour as t to infinity of solutions of non-stationary problems", Russian Math. Surveys 30 (1975), 1-58. https://doi.org/10.1070/RM1975v030n02ABEH001406

[Vas08] A. Vasy, "Propagation of singularities for the wave equation on manifolds with corners", Ann. of Math. (2) 168 (2008), 749-812. https://doi.org/10.4007/annals.2008.168.749

[Vor94] Ya. B. Vorobets, "On the measure of the set of periodic points of the billiard", Math. Notes 55 (1994), 455-460. https://doi.org/10.1007/BF02110371

[WP26] P. Wu, Q. Peng, A Uniform Perimeter Deficit for the Dirichlet Counting Function on Planar Convex Domains, version 1.1.0, Zenodo (2026). https://doi.org/10.5281/zenodo.25321093

[Yaf92] D. R. Yafaev, *Mathematical Scattering Theory: General Theory*, Transl. Math. Monographs 105, AMS, Providence, RI, 1992.

[Yaf07] D. R. Yafaev, "The Schrödinger operator: perturbation determinants, the spectral shift function, trace identities, and more", Funct. Anal. Appl. 41 (2007), 217-236; arXiv:math/0701301. https://doi.org/10.1007/s10688-007-0019-6
