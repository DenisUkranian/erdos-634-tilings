# Polynomial identities for actual tile positions at a short lift

At an ordinary positioned short lift choose a short-lattice origin, write its integral axial coordinates x,y, and let f(x,y) be any polynomial over the integers of total degree at most c−3. Each triangle Δ has short sides a,b, common unsigned doubled axial area ab and orientation sign ε. Write Avg for the uniform integral average over the indicated triangle or segment. Then

    Σ_Δ ab Avg_Δ f = 0                 (mod c),
    Σ_Δ ε (a Avg_{a-side} f − b Avg_{b-side} f) = 0    (mod c).

At the axial lift C choose the board origin. The right sides are respectively the doubled axial area of the entire board times its average of f, and the sum of the two axial wall lengths times their respective averages of f. No exterior slant term is included in the second right side. The statements allow arbitrary orientations and translations within the physical tiling. The constant equations recover area and signed divisibility. The higher coefficients constrain positions even when both signs occur everywhere.

All the integrals displayed here are rational with denominators prime to c. This follows from affine integration on a segment or triangle, whose barycentric monomial averages of degree k have denominator dividing (k+1)! or (k+2)!, respectively. In the chosen range these factorials are units. Polynomial coefficients and the triangle vertices may therefore be reduced after integration.

## Signed short-side identity

Along each of the three unoriented short axes multiply the integral with respect to oriented length by the alternating direction character: a step U_j has weight (−1)^j times its length. Reversal changes the sign of the weighted length. In a CCW tile the a-side contributes εa times its average, and the b-side contributes −εb times its average, independently of the hand. At the lifted marker, cancellation over each interval of positive contact replaces all such short sides by the exterior at that marker minus the complementary long sides with that marker. Every complementary long side has length c in the chart, integral endpoints and integral displacement, so its weighted integral vanishes modulo c. A full slant at T has length c² and vanishes as well. Both axial wall headings are even in the standard frame; they give the stated source at C.

## Unsigned area identity

Use split coordinates u=x+ry, v=x+sy with r=−a/b and s=1−r in the field of c elements. These form an invertible change on the residue plane. Use integer representatives for the calculation before reduction and linearity afterward. It suffices to treat u^i v^j with i+j≤c−3. Green's formula uses the one-form

    ω = u^(i+1) v^j dv / (i+1).

Its exterior derivative is the desired monomial times du ∧ dv, a fixed invertible multiple of dx ∧ dy modulo c. The sum of the actual CCW boundaries at a lift is its own long banks minus the complementary long banks, plus any assigned exterior. First sum over the physical subdivisions and only then reduce the whole sides in the short chart. This avoids treating artificial T-vertices as lattice points of the through tile.

A complementary long step has zero residue displacement and contributes zero. On the short lift's own long banks one of Δu, Δv vanishes modulo c, with the choice determined by the hand. A step with Δv=0 contributes zero. A step at u=t contributes the endpoint difference of t^(i+1) v^(j+1)/((i+1)(j+1)). These evaluations are valid by direct integration of the affine segment parameter; denominators up to i+j+2 are units.

For a fixed gate the full cut is an endpoint-balanced chain. Modulo cR the opposite-bank steps do not affect its endpoint boundary. Therefore the sum of the endpoint differences just obtained on the gate is zero, except possibly for the endpoint source of a complete native slant. In the ordinary native short charts (heights 1 or 2) the slant endpoints agree modulo cR. This also removes the assigned exterior side if the short lift is T. Remote cuts have no exterior source.

At C the B gate supplies precisely the missing slant integral. Take the slant side of BC, whose cut chain has the slant plus the B-owned bank minus the C-owned bank. In the axial chart the slant step is ρ(a+bρ)², hence Δu=0. Its endpoints lie on the same gate fiber as the acute endpoints of that C-owned bank. Taking the endpoint boundary shows that the bank and the oriented slant have the same integral of ω modulo c. Adding the two axial walls closes the board triangle. Green's formula gives the stated whole-board source. The axial conclusion is an identity for the mass at C alone and does not require placing the other lifts' tiles in an integral axial chart.

## How many independent inventory tests result?

For each monomial take the two rows on the vector of all oriented shapes and apex residues in D. Suppose their linear combination is zero, given by polynomials f for the unsigned row and h for the signed row. As functions of the translated apex p of any fixed template, the highest-degree homogeneous terms are

    ab f_top(p) + ε(a−b) h_top(p).

The triangular and line averages have this leading part because translating a bounded template replaces the polynomial by its value at p plus terms of lower degree in p. A polynomial of degree less than c in each variable that vanishes everywhere on D is zero, by univariate interpolation twice. Use templates of both signs. Since 2, ab and a−b are units, both highest parts vanish. Descending on the degree proves independence of the two families. There are (c−2)(c−1) rows: 1260 and 1722 on the two boards. This rank is measured among the displayed rows themselves. The integral supporting-line and gate equations used in their proof can already imply those rows.

In particular if just one template occurs per sign, induction on degree gives Σ f(p)=0 modulo c separately over the apices of each sign at an ordinary lift. At a given degree the lower translated terms use fixed template coefficients within each sign, so the induction hypothesis cancels them, and the two leading equations separate the signs. With arbitrarily many templates this last shortcut fails. On both complete 143 controls at the ordinary lift the positive and negative apex x sums are 3 and 4 modulo 7; the integral moments in the theorem still agree exactly. The choice of integral origin does not change these raw first moments because each sign count is a multiple of 7.

[control.py](control.py) evaluates the integrals from the original rational vertices by the barycentric formula, independently of the split-coordinate boundary proof. It tests every permitted monomial at every occupied short lift of both 143 tilings. The formulas give necessary information on the populations and their positions; they do not establish either target's nonexistence.
