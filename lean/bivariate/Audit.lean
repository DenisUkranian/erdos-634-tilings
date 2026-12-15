import EP634

open EP634 EP634.Plane

#print EP634.FilledTriangle
#print EP634.OrdinaryTiling
#print EP634.Plane.Tileable
#print EP634.Plane.Covers
#check EP634.classification
#check EP634.quadratic
#check EP634.least_seeds
#check EP634.infinite_seeds
#check EP634.check_iff
#check EP634.count_iff
#check EP634.variable_count
#check EP634.linear_degree

#print axioms EP634.classification
#print axioms EP634.check_iff
#print axioms EP634.generator
#print axioms EP634.quadratic
#print axioms EP634.least_seeds
#print axioms EP634.infinite_seeds
#print axioms EP634.count_iff
#print axioms EP634.linear_degree
#print axioms EP634.variable_count
#print axioms EP634.Plane.covers_iff_matched
#print axioms EP634.Plane.Poly.tileable_iff_cubic
#print axioms EP634.Opt.uniform_threshold
#print axioms EP634.Box.limit_le
#print axioms EP634.Opt.hits_iff

#check EP634.filled_iff
#check EP634.ordinary_iff
#check EP634.Plane.covers_iff_euclid
#check EP634.Plane.congruent_iff_hullRigid
#check EP634.Plane.inside_eq_interior
#check EP634.Plane.euclid_nonempty_iff
#check EP634.Plane.covers_iff_matched
#check EP634.Plane.matched_iff_perm
#check EP634.Plane.key_eq_iff
#check EP634.Proj.interpolate
#check EP634.Plane.Poly.mismatch_iff
#check EP634.Plane.Poly.tileable_iff_cubic
#check EP634.Plane.equal_det
#check EP634.Plane.matched_det
#check EP634.Plane.normal_form
#check EP634.Slim.eval_slim
#check EP634.Slim.degree_slim
#check EP634.Slim.card_key
#check EP634.Slim.form_iff
#check EP634.Slim.tileable_iff_slim
#check EP634.Box.factorial_rows_lt
#check EP634.Box.root_rows_lt
#check EP634.Box.floorRoot_spec
#check EP634.Box.rootCap_pow_le
#check EP634.Box.rootCap_hundred
#check EP634.Box.root_kernel
#check EP634.Box.root_relation
#check EP634.Opt.bounded_iff_zero
#check EP634.Opt.minimum_relation
#check EP634.Opt.uniform_threshold
#check EP634.Box.rootGrid_iff
#check EP634.Opt.hits_iff
#check EP634.fineCount_iff
#check EP634.Box.cost_card
#check EP634.Box.grid_gain
#check EP634.compare_counts
#check EP634.selected_min
#check EP634.selected_gain
#check EP634.compact_gain
#check EP634.quick_eq
#check EP634.quick_trials_thousand
#check EP634.strong_classification
#check EP634.compact_iff
#check EP634.strongCheck_iff
#check EP634.ordinary_quadratic
#check EP634.ordinary_least
#check EP634.strongSeed_infinite
#check EP634.full_chain

#print axioms EP634.filled_iff
#print axioms EP634.ordinary_iff
#print axioms EP634.Plane.covers_iff_euclid
#print axioms EP634.Plane.congruent_iff_hullRigid
#print axioms EP634.Plane.inside_eq_interior
#print axioms EP634.Plane.euclid_nonempty_iff
#print axioms EP634.Plane.matched_iff_perm
#print axioms EP634.Plane.key_eq_iff
#print axioms EP634.Proj.interpolate
#print axioms EP634.Plane.Poly.mismatch_iff
#print axioms EP634.Plane.equal_det
#print axioms EP634.Plane.matched_det
#print axioms EP634.Plane.normal_form
#print axioms EP634.Slim.eval_slim
#print axioms EP634.Slim.degree_slim
#print axioms EP634.Slim.card_key
#print axioms EP634.Slim.form_iff
#print axioms EP634.Slim.tileable_iff_slim
#print axioms EP634.Box.factorial_rows_lt
#print axioms EP634.Box.root_rows_lt
#print axioms EP634.Box.floorRoot_spec
#print axioms EP634.Box.rootCap_pow_le
#print axioms EP634.Box.rootCap_hundred
#print axioms EP634.Box.root_kernel
#print axioms EP634.Box.root_relation
#print axioms EP634.Opt.bounded_iff_zero
#print axioms EP634.Opt.minimum_relation
#print axioms EP634.Box.rootGrid_iff
#print axioms EP634.fineCount_iff
#print axioms EP634.Box.cost_card
#print axioms EP634.Box.grid_gain
#print axioms EP634.compare_counts
#print axioms EP634.selected_min
#print axioms EP634.selected_gain
#print axioms EP634.compact_gain
#print axioms EP634.quick_eq
#print axioms EP634.quick_trials_thousand
#print axioms EP634.strong_classification
#print axioms EP634.compact_iff
#print axioms EP634.strongCheck_iff
#print axioms EP634.ordinary_quadratic
#print axioms EP634.ordinary_least
#print axioms EP634.strongSeed_infinite
#print axioms EP634.full_chain

#check EP634.exact_budget
#print axioms EP634.exact_budget
#check EP634.witness_iff
#print axioms EP634.witness_iff
#check EP634.uniform_gain
#print axioms EP634.uniform_gain
#check EP634.positive_case
#print axioms EP634.positive_case

#eval ([0,1,2,3,4,5,6,8,9,10,12,13,18,24,25,29,36,48,50,325] : List ℕ).map EP634.check
#eval EP634.classify 0
def examplePoly (c : ℤ) : MvPolynomial (Fin 1) ℤ :=
  Exec.plus (Exec.powE (Exec.var 0) 2) (Exec.con c)
#eval (Opt.hits (examplePoly 3) 2, Opt.hits (examplePoly 4) 2)
def testRow : Fin 7 → ℤ := ![0,0,1,0,0,1,1]
#eval Poly.cubicR (n := 1) (fun _ => testRow)
#eval Poly.cubicR (n := 1) (fun i => if i.isSome then ![1,0,2,0,1,1,1] else testRow)

#eval EP634.strongCheck 0
#eval EP634.strongCheck 634
#eval EP634.quickReport 2875
#eval EP634.Box.floorRoot (5^200) 200
#eval EP634.Box.floorRoot (5^200 - 1) 200
#eval (List.range 81).all fun n => EP634.quick n == EP634.easy n
#check EP634.Plane.no_closed_pack
#print axioms EP634.Plane.no_closed_pack
#check EP634.Plane.hinge_exists
#print axioms EP634.Plane.hinge_exists
#check EP634.Plane.walk_all
#print axioms EP634.Plane.walk_all
#check EP634.Code.canonical
#print axioms EP634.Code.canonical
#check EP634.Code.one_letter
#print axioms EP634.Code.one_letter
#check EP634.Code.walk_ticket
#print axioms EP634.Code.walk_ticket
#check EP634.Code.card_ticket
#print axioms EP634.Code.card_ticket
#check EP634.Code.travel_small
#print axioms EP634.Code.travel_small
#check EP634.Code.exists_seven
#print axioms EP634.Code.exists_seven
#check EP634.Code.sevenDirect_eq
#print axioms EP634.Code.sevenDirect_eq
#check EP634.Code.eval_sevenPoly
#print axioms EP634.Code.eval_sevenPoly
#check EP634.Code.seven_iff
#print axioms EP634.Code.seven_iff
#check EP634.Code.degree_seven_poly
#print axioms EP634.Code.degree_seven_poly
#check EP634.Code.weight_seven_poly_quadratic
#print axioms EP634.Code.weight_seven_poly_quadratic
#check EP634.Box.radix_bits_seven
#print axioms EP634.Box.radix_bits_seven
#check EP634.Box.bitSeven_growth
#print axioms EP634.Box.bitSeven_growth
#check EP634.Code.ticketAt_bijective
#print axioms EP634.Code.ticketAt_bijective
#check EP634.Code.testPoly_real
#print axioms EP634.Code.testPoly_real
#check EP634.Code.testPoly_support
#print axioms EP634.Code.testPoly_support
#check EP634.Code.bits_le
#print axioms EP634.Code.bits_le
#check EP634.Code.eight_integers
#print axioms EP634.Code.eight_integers
#check EP634.Code.decide634_iff
#print axioms EP634.Code.decide634_iff
#check EP634.Code.certificate
#print axioms EP634.Code.certificate
#check EP634.Code.polynomial_certificate
#print axioms EP634.Code.polynomial_certificate
#check EP634.Code.square_progressions
#print axioms EP634.Code.square_progressions
#check EP634.Code.least
#print axioms EP634.Code.least
#check EP634.Code.infinite
#print axioms EP634.Code.infinite
#check EP634.Code.quotient
#print axioms EP634.Code.quotient
#check EP634.Code.digit
#print axioms EP634.Code.digit
#check EP634.Code.all_counts
#print axioms EP634.Code.all_counts
#eval EP634.Code.decide634 634
#eval EP634.Code.decide634 0
#check EP634.Code.card_plan
#print axioms EP634.Code.card_plan
#check EP634.Code.plan_le
#print axioms EP634.Code.plan_le
#check EP634.Code.plan_le_ticket
#print axioms EP634.Code.plan_le_ticket
#check EP634.Code.slots_build
#print axioms EP634.Code.slots_build
#check EP634.Code.Slots.sizes
#print axioms EP634.Code.Slots.sizes
#check EP634.Code.Slots.permute
#print axioms EP634.Code.Slots.permute
#check EP634.Code.unroll_eq
#print axioms EP634.Code.unroll_eq
#check EP634.Code.signals_surjective
#print axioms EP634.Code.signals_surjective
#check EP634.Code.signals_injective
#print axioms EP634.Code.signals_injective
#check EP634.Code.walk_plan
#print axioms EP634.Code.walk_plan
#check EP634.Code.travel_plan
#print axioms EP634.Code.travel_plan
#check EP634.Code.plan_real
#print axioms EP634.Code.plan_real
#check EP634.Code.planAt_bijective
#print axioms EP634.Code.planAt_bijective
#check EP634.Ordered.count_bound
#print axioms EP634.Ordered.count_bound
#check EP634.Ordered.count_old
#print axioms EP634.Ordered.count_old
#check EP634.Ordered.gain
#print axioms EP634.Ordered.gain
#check EP634.Ordered.gain_2875
#print axioms EP634.Ordered.gain_2875
#check EP634.Ordered.real_iff
#print axioms EP634.Ordered.real_iff
#check EP634.Ordered.bounds
#print axioms EP634.Ordered.bounds
#check EP634.Ordered.sum_iff
#print axioms EP634.Ordered.sum_iff
#check EP634.Ordered.check_iff
#print axioms EP634.Ordered.check_iff
#check EP634.Ordered.grid_iff
#print axioms EP634.Ordered.grid_iff
#check EP634.Ordered.quotient
#print axioms EP634.Ordered.quotient
#check EP634.Ordered.digit
#print axioms EP634.Ordered.digit
#check EP634.Ordered.certificate
#print axioms EP634.Ordered.certificate
#check EP634.Ordered.limit_le
#print axioms EP634.Ordered.limit_le
#check EP634.Ordered.square_progressions
#print axioms EP634.Ordered.square_progressions
#check EP634.Ordered.least
#print axioms EP634.Ordered.least
#check EP634.Ordered.infinite
#print axioms EP634.Ordered.infinite
#check EP634.Ordered.classification
#print axioms EP634.Ordered.classification

#eval EP634.Ordered.check 634
#eval EP634.Ordered.check 0
#eval EP634.Code.count 16
def demo16 : EP634.Code.Plan 16 :=
  EP634.Code.planAt 16 ⟨126804855947108045405532826007, by decide⟩
#eval demo16.1.val.sort (· ≤ ·)
#eval (List.ofFn demo16.2).map (fun a => 6*a.1.toNat+2*a.2.1.val+a.2.2.toNat)

#print EP634.Code.ValidShape
#print EP634.Structure.standard
#print EP634.Structure.slice
#check EP634.Code.boundary_sharp
#print axioms EP634.Code.boundary_sharp
#check EP634.Code.shape_lengths
#print axioms EP634.Code.shape_lengths
#check EP634.Code.fixed_shapes
#print axioms EP634.Code.fixed_shapes
#check EP634.Code.ordinary_shapes
#print axioms EP634.Code.ordinary_shapes
#check EP634.Code.fixed_layouts
#print axioms EP634.Code.fixed_layouts
#check EP634.Code.targets_bound
#print axioms EP634.Code.targets_bound
#check EP634.Code.all_layouts
#print axioms EP634.Code.all_layouts
#check EP634.Code.all_positive_layouts
#print axioms EP634.Code.all_positive_layouts
#check EP634.Code.prescribed_tile
#print axioms EP634.Code.prescribed_tile
#check EP634.Code.square_shapes
#print axioms EP634.Code.square_shapes
#check EP634.Heron.identity_square
#print axioms EP634.Heron.identity_square
#check EP634.Heron.identity_iff_permutation
#print axioms EP634.Heron.identity_iff_permutation
#check EP634.Heron.identity_iff_signed
#print axioms EP634.Heron.identity_iff_signed
#check EP634.Heron.defect_homogeneous
#print axioms EP634.Heron.defect_homogeneous
#check EP634.Heron.search_pencil
#print axioms EP634.Heron.search_pencil
#check EP634.Heron.nontrivialDefect_iff
#print axioms EP634.Heron.nontrivialDefect_iff
#check EP634.Four.q_iff
#print axioms EP634.Four.q_iff
#check EP634.Four.exists_q
#print axioms EP634.Four.exists_q
#check EP634.Four.bounds
#print axioms EP634.Four.bounds
#check EP634.Three.q3_iff
#print axioms EP634.Three.q3_iff
#check EP634.Three.bounds
#print axioms EP634.Three.bounds
#check EP634.Two.cover_three
#print axioms EP634.Two.cover_three
#check EP634.Two.K_pos
#print axioms EP634.Two.K_pos
#check EP634.Two.H_vertex
#print axioms EP634.Two.H_vertex
#check EP634.Two.q2_iff
#print axioms EP634.Two.q2_iff
#check EP634.Two.bounds
#print axioms EP634.Two.bounds
#check EP634.Two.bounds_sharp
#print axioms EP634.Two.bounds_sharp
#check EP634.Two.residual_bound
#print axioms EP634.Two.residual_bound
#check EP634.Two.locus_spec
#print axioms EP634.Two.locus_spec
#check EP634.Box.shortGrid_iff
#print axioms EP634.Box.shortGrid_iff
#check EP634.Box.radix_bits_two
#print axioms EP634.Box.radix_bits_two
#check EP634.Box.bitTwo_growth
#print axioms EP634.Box.bitTwo_growth
#check EP634.Structure.card_bound
#print axioms EP634.Structure.card_bound
#check EP634.Structure.constraint
#print axioms EP634.Structure.constraint
#check EP634.Structure.dichotomy
#print axioms EP634.Structure.dichotomy
#check EP634.Structure.all_proper
#print axioms EP634.Structure.all_proper
#check EP634.Structure.pencil_spec
#print axioms EP634.Structure.pencil_spec
#check EP634.Structure.chart
#print axioms EP634.Structure.chart
#check EP634.Structure.slice_iff
#print axioms EP634.Structure.slice_iff
#check EP634.Structure.slice_card
#print axioms EP634.Structure.slice_card
#check EP634.Structure.interval_iff
#print axioms EP634.Structure.interval_iff
#check EP634.Structure.shape_iff
#print axioms EP634.Structure.shape_iff
#check EP634.Structure.universal_iff
#print axioms EP634.Structure.universal_iff
#check EP634.Structure.nonstandard_relation
#print axioms EP634.Structure.nonstandard_relation
#check EP634.Structure.generic_counts
#print axioms EP634.Structure.generic_counts
#check EP634.Structure.generic_standard
#print axioms EP634.Structure.generic_standard
#check EP634.Structure.powerTile_spec
#print axioms EP634.Structure.powerTile_spec
#check EP634.Structure.power_counts
#print axioms EP634.Structure.power_counts
#check EP634.Structure.rational_denominator
#print axioms EP634.Structure.rational_denominator
#check EP634.Structure.rat_counts
#print axioms EP634.Structure.rat_counts
#check EP634.Structure.isosceles_quartic
#print axioms EP634.Structure.isosceles_quartic
#check EP634.Structure.isosceles_list
#print axioms EP634.Structure.isosceles_list
#check EP634.Structure.isosceles_iff
#print axioms EP634.Structure.isosceles_iff
#check EP634.Structure.isoRatios_square
#print axioms EP634.Structure.isoRatios_square
#check EP634.Structure.isoRatios_other
#print axioms EP634.Structure.isoRatios_other
#check EP634.Structure.isoFinite_bound
#print axioms EP634.Structure.isoFinite_bound
#check EP634.Structure.isosceles_infinite_iff
#print axioms EP634.Structure.isosceles_infinite_iff
#check EP634.Structure.three_iff
#print axioms EP634.Structure.three_iff
#check EP634.Structure.two_iff
#print axioms EP634.Structure.two_iff
#check EP634.Structure.eq_sharp
#print axioms EP634.Structure.eq_sharp
#check EP634.Structure.terms
#print axioms EP634.Structure.terms
#check EP634.Structure.number
#print axioms EP634.Structure.number
#check EP634.Structure.obstruction_spec
#print axioms EP634.Structure.obstruction_spec
#check EP634.Structure.small_grid
#print axioms EP634.Structure.small_grid
#check EP634.Structure.grid_iff
#print axioms EP634.Structure.grid_iff
#check EP634.Structure.sum_iff
#print axioms EP634.Structure.sum_iff
#check EP634.Structure.check_iff
#print axioms EP634.Structure.check_iff
#check EP634.Structure.certificate
#print axioms EP634.Structure.certificate
#check EP634.Structure.limit_le
#print axioms EP634.Structure.limit_le
#check EP634.Structure.width_le
#print axioms EP634.Structure.width_le
#check EP634.Structure.width_gain
#print axioms EP634.Structure.width_gain
#check EP634.Structure.classification
#print axioms EP634.Structure.classification

def uneven : Fin 3 → Fin 3 → ℤ := ![![7,0,0],![0,5,0],![0,0,3]]
#eval EP634.Heron.Search.residual 15 uneven 1 1
#eval EP634.Heron.Search.residual 15 uneven 1 2
#eval EP634.Heron.direction 15 (EP634.Heron.proper 15 {uneven})
#eval EP634.Structure.check 634
#eval EP634.Structure.check 0
#eval EP634.Structure.width 1
#eval EP634.Structure.width 2875
#eval EP634.Structure.constant
#eval EP634.Box.bitSeven 1 1
#eval EP634.Code.bits 1
#eval EP634.Code.witnessBits 2875
#eval EP634.Code.constant
