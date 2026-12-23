---
title: "Asymptotic Dirichlet and Neumann Pólya Bounds Beyond Star-Shaped Domains via Conformal Exterior Metrics"
description: "Asymptotic Dirichlet and Neumann Polya inequalities with explicit two-term boundary constants for smooth non-star-shaped domains in all dimensions, including C-shapes, U-shapes, S-shapes and spirals with trapping Euclidean exteriors, under a ball topology hypothesis, finite contact and a checkable no-hugging condition."
author: "Michaël Perreault"
date: "2026-12-23"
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

**Abstract.** Let $\Omega \subset \mathbb{R}^d$, $d \ge 2$, be a bounded domain with $C^\infty$ boundary whose closure is diffeomorphic to a closed ball, whose boundary contains no straight segment and has finite order of contact with every line, and which admits no forward-infinite *hugging path*: a unit-speed $C^{1,1}$ curve in $\overline\Omega$ that is straight in $\Omega$ and runs along $\partial\Omega$ only as a geodesic of $\partial\Omega$ in directions where the second fundamental form is non-positive. For every such $\Omega$ we prove, without Ivrii's periodic-billiard hypothesis, the asymptotic two-term Pólya bounds $N_D(\Omega,k^2) \le W_d - c\,B_d + o(k^{d-1})$ and $N_N(\Omega,k^2) \ge W_d + c\,B_d + o(k^{d-1})$ with $c = 1/3$, $19/100$, $9/25$ and $1/2$ in every dimension and $c = 3/5$ in the plane. The class contains C-shapes, U-shapes, S-shapes, spirals and bent ellipsoids that are not star-shaped about any point, including planar domains whose Euclidean exteriors are trapping. In the plane the no-hugging hypothesis holds for every smooth simply connected domain. In higher dimensions it has a convex-function sufficient criterion that we verify algebraically on an explicit non-star-shaped family in every dimension. We also show that the hypothesis cannot be dropped from the method: for a deep spherical bowl in $\mathbb{R}^3$, every smooth metric equal to a constant multiple of the Euclidean metric on $\overline\Omega$ has a trapped gliding ray. The geometric part is proved here. The spectral part builds on the author's preprint [Per26], which has not been refereed; we state exactly what is taken from it and prove the one estimate that needs a version with an obstacle. In the plane the bounds would also follow from the two-term law announced in the recent preprint arXiv:2612.30032, if that law is correct; the case $d \ge 3$ is not covered there. The proof extends the conformal exterior metric of the star-shaped case, replacing the radial Morawetz identity by a monotone quantity that jumps upward at every reflection for an arbitrary domain, and closing two compactness lemmas with explicit constants.

**Keywords.** Pólya's conjecture; Dirichlet and Neumann Laplacians; non-star-shaped domains; conformal exterior metric; gliding rays; trapping; Weyl asymptotics; Lean 4.

*Version 1.0.1, 2026-12-23. DOI: [10.5281/zenodo.25569903](https://doi.org/10.5281/zenodo.25569903). Preprint. This work is licensed under CC BY 4.0.*

# Introduction and Main Results {#sec.intro}

Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded open domain with $C^\infty$ boundary, outward unit normal $\nu$, and second fundamental form $\mathrm{II}$ taken with respect to $\nu$ (so $\mathrm{II} > 0$ on a convex boundary). Let $N_D(\Omega,k^2)$ and $N_N(\Omega,k^2)$ count Dirichlet and Neumann eigenvalues $\le k^2$, the latter including the zero mode, and put
$$W_d(k) := \frac{\omega_d\,|\Omega|}{(2\pi)^d}\,k^d, \qquad B_d(k) := \frac{\omega_{d-1}\,|\partial\Omega|}{4(2\pi)^{d-1}}\,k^{d-1}.$$
Pólya's conjecture [Pol54] asserts $N_D \le W_d \le N_N$ for every $k$. It is known for tiling domains [Pol61], for balls in every dimension in the Dirichlet case and for the disk in the Neumann case [FLPS23], and for simply connected planar domains [TW26a, TW26b]. For the Neumann problem on balls in every dimension a proof is announced in the preprint [Li26]. Under Ivrii's hypothesis that periodic billiard trajectories have measure zero, the two-term asymptotics $N_{D/N} = W_d \mp B_d + o(k^{d-1})$ [Ivr80], [SV97, Theorem 1.6.1] give the conjecture for large $k$. That hypothesis is open for general smooth domains in dimension $d \ge 3$. For $d = 2$ a recent preprint [HHZ26], not yet refereed, announces a proof for every smooth bounded planar domain; we do not use it.

In a previous paper [Per26] we proved asymptotic two-term Pólya bounds with explicit constants for every smooth strictly star-shaped domain in every dimension, with no periodic-orbit hypothesis. The method replaces the Euclidean exterior of $\Omega$ by a conformally modified exterior metric that is non-trapping, and transfers the problem through relative inside-outside duality. Star-shape entered through the exterior metric: it supplied the radial foliation of the exterior, and it made the metric non-trapping, through a radial Morawetz identity and the sign of $x\cdot\nu$ at reflections. This paper asks how far beyond star-shape the method goes, and answers with a checkable sufficient condition. The paper [Per26] is a preprint and has not been refereed. Proposition \ref{prop:transfer} states what we take from it.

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

In particular $N_D(\Omega,k^2) < W_d(k) < N_N(\Omega,k^2)$ for all sufficiently large $k$. The Neumann bound for domains with holes [Per26, Corollary 1] also holds with the outer domain in this class, under the hypothesis made there on the holes: each hole $H_i$ satisfies the two-term upper bound $N_N(H_i,k^2) \le W_d + B_d + o(k^{d-1})$, with $W_d$ and $B_d$ those of $H_i$.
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

*Star-shaped case.* Strictly star-shaped domains satisfy (T) and criterion (V), so those with property (F) are covered here with the same constants as in [Per26]. [Per26] does not assume (F): a smooth star-shaped domain with a flat boundary piece is covered there and not here.

*Tang and Wang.* [TW26a, TW26b] prove the full Dirichlet and Neumann Pólya inequalities for all $k$ for simply connected planar domains (Lipschitz in the Neumann case). In $d = 2$ their result is stronger than ours on that class: ours is asymptotic, with a two-term surplus. Our result gives a quantitative boundary surplus, and it covers $d \ge 3$, where non-star-shaped domains such as bent ellipsoids are new. Neither result contains the other.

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

*Proof.* The geodesic equation gives $W' = \hat\xi^{T}D^2u\,\hat\xi + f_\delta'(u)|\nabla u|^2$ with $|\hat\xi| \le 1$, which gives (1) and (2) from $|\nabla u| \ge c_1$, $\|D^2u\| \le C_2$, $0 \le f_\delta' \le \Lambda$ and $D^2u \ge 0$ for $u \ge 2$. At a reflection point $\nabla u$ is a positive multiple of $\nu$ since $\partial\Omega = \{u = 1\}$ and $u > 1$ outside; the law of reflection flips the normal component of $\xi$ from inward to outward, which is (3). $\square$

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

*Proof of Proposition \ref{prop:transfer}.* The argument is that of [Per26, Sections 2 to 4]. It uses star-shape only through (B) and (C). One estimate is cited there from [Rob94, Proposition 2.4], which treats operators on the whole space and not the exterior of an obstacle. Step 1 proves this estimate with an obstacle, for both boundary conditions and every $d \ge 2$. Step 2 lists where each hypothesis enters the rest.

*Step 1: the spectral shift bound.* Fix $\delta$. Let $X$ be $\mathbb{R}^d$ or $\Omega^c$ with the Dirichlet or the Neumann condition, let $P$ be the Laplace-Beltrami operator of $\tilde g_\delta$ on $X$, taken non-negative, and let $s(k^2)$ be its scattering phase relative to $-\Delta$ on $\mathbb{R}^d$. We claim that there are $C_\delta$ and $k_\delta$ with
$$\Big|\frac{d}{dk}\,s(k^2)\Big| \le C_\delta\,k^{d-1}, \qquad k \ge k_\delta. \tag{4.1}$$
For $g \in C^\infty(S^{d-1})$ let $u = u_g$ be the solution of $(P-k^2)u = 0$ on $X$ with the boundary condition and
$$u = r^{-(d-1)/2}\big(e^{-ikr}g + e^{ikr}S(k)g\big) + O(r^{-(d+1)/2}), \qquad r \to \infty.$$
The operator $S(k)$ is unitary. It differs from the scattering matrix relative to $-\Delta$ by a constant unitary factor independent of $k$, and that matrix is the identity plus an operator with smooth kernel, real analytic in $k > 0$, since $P$ has no positive eigenvalue by Rellich's theorem and unique continuation. Its determinant is $e^{-2\pi i s(k^2)}$. So $Q(k) := -iS(k)^*S'(k)$ is self-adjoint and trace class, and $2\pi|ds(k^2)/dk| = |\mathrm{Tr}\,Q(k)|$.

Let $R > R_3$, $X_R = X \cap B_R$ and $S_R = \partial B_R$. The function $u' = \partial_k u$ satisfies $(P-k^2)u' = 2ku$ and the same boundary condition, so in Green's formula the terms on $\partial\Omega$ vanish for both conditions, and
$$2k\int_{X_R}|u|^2 = \int_{S_R}\big(u'\,\partial_r\bar u - \partial_r u'\,\bar u\big),$$
where the integral on the left is taken with the volume of $\tilde g_\delta$. For $r > R_3$ write $u(x) = k^{(d-1)/2}U_k(kx)$. Then
$$u' = \frac1k\,r\partial_r u + \frac{d-1}{2k}\,u + w, \qquad w(x) = k^{(d-1)/2}(\partial_k U_k)(kx),$$
and $w$ solves $(-\Delta-k^2)w = 0$ with $w = r^{-(d-1)/2}e^{ikr}S'(k)g + O(r^{-(d+1)/2})$. The flux of $u$ against itself is $0$ because $S(k)$ is unitary. The flux of $w$ against $u$ does not depend on $R$; letting $R \to \infty$ it equals $-2ik\langle S'g, Sg\rangle = 2k\langle Qg,g\rangle$. Hence
$$2k\langle Qg,g\rangle = 2k\int_{X_R}|u|^2 - \frac1k\int_{S_R}\big(r|\partial_r u|^2 - \partial_r(r\partial_r u)\,\bar u\big).$$
Average this over $R \in [R_3+1,R_3+2]$. By interior elliptic estimates for $(-\Delta-k^2)u = 0$ each derivative costs a factor $Ck$, so for $k \ge 1$
$$|\langle Qg,g\rangle| \le C\,\|u_g\|^2_{L^2(X_{R_3+3})}.$$

Let $u^0_g$ be the free solution on $\mathbb{R}^d$ with the same incoming data $g$, let $\chi_1 \in C_c^\infty$ be $1$ near $\overline{B_{R_3}}\cup\overline\Omega$, and let $\chi_3 \in C_c^\infty$ be $1$ near $\mathrm{supp}\,\chi_1\cup B_{R_3+3}$. Then
$$u_g = (1-\chi_1)u^0_g - (P-k^2-i0)^{-1}[\Delta,\chi_1]u^0_g .$$
By (B) the problem is non-trapping, so the cut-off resolvent is bounded on $L^2$ by $C_\delta/k$ for large $k$ [Vai75, MS78, MS82], as in [Per26, Lemma 6(1)]. Since $\|[\Delta,\chi_1]u^0_g\| \le Ck\|\chi_3u^0_g\|$, we get $\|u_g\|_{L^2(X_{R_3+3})} \le C_\delta\|\chi_3u^0_g\|$. So $-B \le Q \le B$ with $\langle Bg,g\rangle = C_\delta\|\chi_3u^0_g\|^2$. Up to a constant phase,
$$u^0_g(x) = \Big(\frac{k}{2\pi}\Big)^{(d-1)/2}\int_{S^{d-1}}e^{ikx\cdot\omega}g(-\omega)\,d\omega,$$
so $B$ is trace class with $\mathrm{Tr}\,B = C_\delta(2\pi)^{-(d-1)}|S^{d-1}|\,k^{d-1}\int\chi_3^2$. Summing $|\langle Qe_j,e_j\rangle| \le \langle Be_j,e_j\rangle$ over an orthonormal basis of eigenvectors of $Q$ gives $|\mathrm{Tr}\,Q| \le \mathrm{Tr}\,B$, which is (4.1). Only large $k$ is used, so the behaviour of the resolvent at $k = 0$, which is special for $d = 2$, plays no role.

*Step 2: the rest of the argument.* Let $\sigma^{D}$ and $\sigma^N$ be the scattering phases of $(\Omega^c,\tilde g_\delta)$ with the two boundary conditions minus the phase of $(\mathbb{R}^d,\tilde g_\delta)$. By (A) the interior problem for $\tilde g_\delta$ is the Euclidean one up to a rescaling of $k$, which leaves $W_d$ and $B_d$ unchanged [Per26, Section 2.2].

1. The duality identities and the resulting inequalities for a minorant [Per26, Lemma 4(1),(2)] use a smooth compactly supported perturbation, a smooth boundary and a connected complement. They hold by (A).
2. The two-term law $\sigma^{D} = W_d + B_d + o(k^{d-1})$ and $\sigma^N = W_d - B_d + o(k^{d-1})$ for fixed $\delta$ [Per26, Lemma 4(3)] uses that no ray is trapped, so that the relative wave trace is smooth away from $t = 0$ on compact time intervals [MS78, MS82, Vai75]; this is (B). It also uses the expansion at $t = 0$ [Ivr80], [SV97, Theorem 1.6.1], and a Tauberian theorem. For the last, (4.1) for the two phases shows that $M(\mu) := \sigma(\mu^2) + (C_\delta/d)\mu^d$ is non-decreasing for large $\mu$, and [SV97, Theorem B.2.1] applies to $M$.
3. The conjugacy of the relative scattering map with $\mathcal{B}^{-1}$, up to $N$ steps [Per26, Lemma 5], uses (C) and the Euclidean interior; we give the details below, since $\Omega$ is now more general.
4. The resolvent and parametrix estimates [Per26, Lemma 6] use (A) and non-trapping, with the escape time $T_\delta$ of (B) in place of the explicit one. The trace norm bound $O(k^{d-1})$ [Per26, Lemma 7] uses items 1 and 2 and [See80].
5. The lower bound for the traces [Per26, Lemma 8] uses items 3 and 4 and (D). The final limits [Per26, Lemma 9] use only the previous items.

Items 1, 4 and 5 are taken from [Per26] with the changes stated and are not proved again here.

*Conjugacy.* By (C), a ray that leaves $\partial\Omega$ outward at elevation $\nu\cdot T > C_3\sqrt\delta$ does not return, and by reversibility a ray that arrives at such an elevation has not met $\partial\Omega$ before. A chord of $\Omega$ may touch $\partial\Omega$ at an intermediate point when $\Omega$ is not convex. Such chords lie on lines tangent to $\partial\Omega$, which form the image of a manifold of dimension $2d - 3$ in the $(2d-2)$-dimensional space of lines, so they are a null set, and we discard it together with its first $N$ images and preimages under $\mathcal{B}$. Hence, where the elevations of the $\mathcal{B}$-iterates $0,\dots,N$ all exceed $C_3\sqrt\delta$, the relative scattering map is exactly conjugate to $\mathcal{B}^{-1}$, and so are its iterates up to order $N$, as in [Per26, Lemma 5]. One low-elevation set has normalized Santaló measure at most $\eta_d(\delta) := 1 - (1-\tau^2)^{(d-1)/2}$ with $\tau := \min(1, C_3\sqrt\delta)$. Since $\mathcal{B}$ preserves the measure, the excluded set has measure at most $(N+1)\,\eta_d(\delta)$, and $\eta_d(\delta) \to 0$.

*Conclusion.* With $-m$ a lower bound of $P_N$, items 1 to 5 give
$$N_D \le W_d - (4\mu_0 - 1)B_d + 4(\mu_0 + m)(N+1)\,\eta_d(\delta)\,B_d + o(k^{d-1}),$$
and the symmetric Neumann bound. Letting $k \to \infty$, then the cut-off parameter $\varepsilon$ of [Per26, Lemma 9] to $0$, then $\delta \to 0$ removes the middle term. $\square$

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

Under (T), (F) and (H\*) the conformal exterior method gives the bounds of Theorem \ref{thm:main} as $k \to \infty$. For bounded simply connected smooth planar domains (H\*) always holds (Proposition 2). In higher dimensions star-shape is one sufficient condition among many; a more flexible one is a strictly convex function that increases off the non-convex part of the boundary. The deep bowl shows that for some domains no metric equal to a constant multiple of the Euclidean one on $\overline\Omega$ removes every trapped exterior ray.

# Code and data {#sec.code}

The paper uses no data. The directory `lean/`, distributed with this paper, holds the Lean 4 package (`OrderedField.lean`, `ReflectionMonotonicity.lean`, `ConformalScaling.lean`, `TierConstants.lean`, `Assembly.lean`, `AxiomsCheck.lean`) and its `README.md`. The directory `code/` holds two short Python scripts and their outputs: an exact rational check of the constants of Theorem \ref{thm:main}, and a floating point sanity check of the five minorants on a grid, which is not a proof.

The code and data are archived at https://github.com/mik-tf/polya-beyond-starshaped (DOI: 10.5281/zenodo.25569903).

# Use of AI {#sec.ai .unnumbered}

Claude (Anthropic) and Gemini (Google) were used in December 2026, under the author's direction, for derivations, code, checks, literature search and drafting.

# References {#sec.refs .unnumbered}

[ABB87] S. B. Alexander, I. D. Berg, R. L. Bishop, "The Riemannian obstacle problem", Illinois J. Math. 31 (1987), 167-184. https://doi.org/10.1215/ijm/1255989406

[Ale24] J. W. Alexander, "On the subdivision of 3-space by a polyhedron", Proc. Nat. Acad. Sci. USA 10 (1924), 6-8. https://doi.org/10.1073/pnas.10.1.6

[FLPS23] N. Filonov, M. Levitin, I. Polterovich, D. A. Sher, "Pólya's conjecture for Euclidean balls", Invent. Math. 234 (2023), 129-169. https://doi.org/10.1007/s00222-023-01198-1

[GK12] A. Glutsyuk, Yu. Kudryashov, "No planar billiard possesses an open set of quadrilateral trajectories", J. Mod. Dyn. 6 (2012), 287-326.

[Hat] A. Hatcher, *Notes on Basic 3-Manifold Topology*, Theorem 1.1. https://pi.math.cornell.edu/~hatcher/3M/3Mdownloads.html

[HHZ26] H. Hu, L. H. Huang, W. Zou, "Ivrii's conjecture and the two-term Weyl law in the plane", arXiv:2612.30032 (2026). https://arxiv.org/abs/2612.30032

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

[See80] R. Seeley, "An estimate near the boundary for the spectral function of the Laplace operator", Amer. J. Math. 102 (1980), 869-902. https://doi.org/10.2307/2374196

[SV97] Yu. Safarov, D. Vassiliev, *The Asymptotic Distribution of Eigenvalues of Partial Differential Operators*, Transl. Math. Monographs 155, AMS, 1997.

[TW26a] Q. Tang, Z. Wang, "Strict Dirichlet Pólya Inequality for Simply Connected Planar Domains", arXiv:2610.13139 (2026). https://arxiv.org/abs/2610.13139

[TW26b] Q. Tang, Z. Wang, "Strict Neumann Pólya Inequality for Simply Connected Planar Lipschitz Domains", arXiv:2612.14211 (2026). https://arxiv.org/abs/2612.14211

[Vaa85] J. D. Vaaler, "Some extremal functions in Fourier analysis", Bull. Amer. Math. Soc. 12 (1985), 183-216. https://doi.org/10.1090/S0273-0979-1985-15349-2

[Vai75] B. R. Vainberg, "On the short wave asymptotic behaviour of solutions of stationary problems and the asymptotic behaviour as t to infinity of solutions of non-stationary problems", Russian Math. Surveys 30 (1975), 1-58. https://doi.org/10.1070/RM1975v030n02ABEH001406

[Vor94] Ya. B. Vorobets, "On the measure of the set of periodic points of the billiard", Math. Notes 55 (1994), 455-460. https://doi.org/10.1007/BF02110371

[WP26] P. Wu, Q. Peng, A Uniform Perimeter Deficit for the Dirichlet Counting Function on Planar Convex Domains, version 1.1.0, Zenodo (2026). https://doi.org/10.5281/zenodo.25321093
