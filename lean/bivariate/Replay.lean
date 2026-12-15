import Lean
import Lean.Replay

/-!
Replay the project declarations in a fresh environment containing
only the external dependencies.
-/
open Lean

def main : IO Unit := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{module := `EP634}] {}
  let mut ds : Std.HashMap Name ConstantInfo := {}
  let mut deps : Array Import := #[]
  let mut mods := 0
  let mut skipped := 0
  for name in env.header.moduleNames, data in env.header.moduleData do
    if (`EP634).isPrefixOf name then
      mods := mods + 1
      for imp in data.imports do
        if !(`EP634).isPrefixOf imp.module && !(deps.any (·.module == imp.module)) then
          deps := deps.push imp
      for c in data.constants do
        if c.isUnsafe || c.isPartial then
          skipped := skipped + 1
        else if let .axiomInfo _ := c then throw <| IO.userError s!"Unexpected safe axiom {c.name}"
        ds := ds.insert c.name c
  let clean ← importModules deps {}
  if clean.header.moduleNames.any ((`EP634).isPrefixOf ·) then
    throw <| IO.userError "The base environment already contains a project module."
  IO.println s!"Project modules {mods}, logical declarations {ds.size - skipped}, compiler artifacts skipped {skipped}"
  let checked ← Lean.Environment.replay ds clean
  let mut closure : CollectAxioms.State := {}
  let mut total := 0
  let mut thms := 0
  for (n,c) in ds.toList do
    if !c.isUnsafe && !c.isPartial then
      if (clean.find? n).isSome || (checked.find? n).isNone then
        throw <| IO.userError s!"Declaration not replayed: {n}"
      total := total + 1
      if let .thmInfo _ := c then thms := thms + 1
      closure := (((CollectAxioms.collect n).run checked).run closure).2
  let ok := [`propext, `Classical.choice, `Quot.sound]
  for a in closure.axioms do
    if !ok.contains a then throw <| IO.userError s!"Forbidden axiom {a}"
  IO.println s!"ALL SAFE DECLARATIONS PASS {total}, theorem declarations {thms}"
  IO.println s!"AXIOM CLOSURE PASS {closure.axioms}"
  let (_, mainDeps) := ((CollectAxioms.collect `EP634.Structure.classification).run checked).run {}
  let mut count := 0
  for (n,c) in ds.toList do
    if !c.isUnsafe && !c.isPartial && mainDeps.visited.contains n then
      count := count + 1
  IO.println s!"Transitive EP634 declarations reached by Structure.classification including itself: {count}"
  let mut trace := #[]
  for (n,c) in ds.toList do
    if !c.isUnsafe && !c.isPartial then
      let flag := if mainDeps.visited.contains n then "yes" else "no"
      let kind := if let .thmInfo _ := c then "theorem" else "other"
      let direct := c.getUsedConstantsAsSet.toList.filter (fun x => ds.contains x)
      let depsString := String.intercalate " " ((direct.map toString).mergeSort)
      trace := trace.push s!"{n}\t{kind}\t{flag}\t{depsString}"
  IO.println "DEPENDENCIES BEGIN"
  IO.println "declaration\tkind\tclassification\tdirect_project_dependencies"
  for line in trace.qsort (· < ·) do IO.println line
  IO.println "DEPENDENCIES END"
  for n in [`EP634.classification,`EP634.check_iff,`EP634.quadratic,`EP634.infinite_seeds,
            `EP634.least_seeds,`EP634.linear_degree,`EP634.count_iff,
            `EP634.filled_iff,
            `EP634.ordinary_iff,
            `EP634.Plane.covers_iff_euclid,
            `EP634.Plane.congruent_iff_hullRigid,
            `EP634.Plane.inside_eq_interior,
            `EP634.Plane.euclid_nonempty_iff,
            `EP634.Plane.covers_iff_matched,
            `EP634.Plane.matched_iff_perm,
            `EP634.Plane.key_eq_iff,
            `EP634.Proj.interpolate,
            `EP634.Plane.Poly.mismatch_iff,
            `EP634.Plane.Poly.tileable_iff_cubic,
            `EP634.Plane.equal_det,
            `EP634.Plane.matched_det,
            `EP634.Plane.normal_form,
            `EP634.Slim.eval_slim,
            `EP634.Slim.degree_slim,
            `EP634.Slim.card_key,
            `EP634.Slim.form_iff,
            `EP634.Slim.tileable_iff_slim,
            `EP634.Box.factorial_rows_lt,
            `EP634.Box.root_rows_lt,
            `EP634.Box.floorRoot_spec,
            `EP634.Box.rootCap_pow_le,
            `EP634.Box.rootCap_hundred,
            `EP634.Box.root_kernel,
            `EP634.Box.root_relation,
            `EP634.Opt.bounded_iff_zero,
            `EP634.Opt.minimum_relation,
            `EP634.Opt.uniform_threshold,
            `EP634.Box.rootGrid_iff,
            `EP634.Opt.hits_iff,
            `EP634.fineCount_iff,
            `EP634.Box.cost_card,
            `EP634.Box.grid_gain,
            `EP634.compare_counts,
            `EP634.selected_min,
            `EP634.selected_gain,
            `EP634.compact_gain,
            `EP634.quick_eq,
            `EP634.quick_trials_thousand,
            `EP634.strong_classification,
            `EP634.compact_iff,
            `EP634.strongCheck_iff,
            `EP634.ordinary_quadratic,
            `EP634.ordinary_least,
            `EP634.strongSeed_infinite,
            `EP634.full_chain,
            `EP634.exact_budget,
            `EP634.witness_iff,
            `EP634.uniform_gain,
            `EP634.positive_case,
            `EP634.Plane.no_closed_pack,
            `EP634.Plane.hinge_exists,
            `EP634.Plane.walk_all,
            `EP634.Code.canonical,
            `EP634.Code.one_letter,
            `EP634.Code.walk_ticket,
            `EP634.Code.card_ticket,
            `EP634.Code.travel_small,
            `EP634.Code.exists_seven,
            `EP634.Code.sevenDirect_eq,
            `EP634.Code.eval_sevenPoly,
            `EP634.Code.seven_iff,
            `EP634.Code.degree_seven_poly,
            `EP634.Code.weight_seven_poly_quadratic,
            `EP634.Box.radix_bits_seven,
            `EP634.Box.bitSeven_growth,
            `EP634.Code.ticketAt_bijective,
            `EP634.Code.testPoly_real,
            `EP634.Code.testPoly_support,
            `EP634.Code.bits_le,
            `EP634.Code.eight_integers,
            `EP634.Code.decide634_iff,
            `EP634.Code.certificate,
            `EP634.Code.polynomial_certificate,
            `EP634.Code.square_progressions,
            `EP634.Code.least,
            `EP634.Code.infinite,
            `EP634.Code.quotient,
            `EP634.Code.digit,
            `EP634.Code.all_counts,
            `EP634.Code.card_plan,
            `EP634.Code.plan_le,
            `EP634.Code.plan_le_ticket,
            `EP634.Code.slots_build,
            `EP634.Code.Slots.sizes,
            `EP634.Code.Slots.permute,
            `EP634.Code.unroll_eq,
            `EP634.Code.signals_surjective,
            `EP634.Code.signals_injective,
            `EP634.Code.walk_plan,
            `EP634.Code.travel_plan,
            `EP634.Code.plan_real,
            `EP634.Code.planAt_bijective,
            `EP634.Ordered.count_bound,
            `EP634.Ordered.count_old,
            `EP634.Ordered.gain,
            `EP634.Ordered.gain_2875,
            `EP634.Ordered.real_iff,
            `EP634.Ordered.bounds,
            `EP634.Ordered.sum_iff,
            `EP634.Ordered.check_iff,
            `EP634.Ordered.grid_iff,
            `EP634.Ordered.quotient,
            `EP634.Ordered.digit,
            `EP634.Ordered.certificate,
            `EP634.Ordered.limit_le,
            `EP634.Ordered.square_progressions,
            `EP634.Ordered.least,
            `EP634.Ordered.infinite,
            `EP634.Ordered.classification,
            `EP634.Code.boundary_sharp,
            `EP634.Code.shape_lengths,
            `EP634.Code.fixed_shapes,
            `EP634.Code.ordinary_shapes,
            `EP634.Code.fixed_layouts,
            `EP634.Code.targets_bound,
            `EP634.Code.all_layouts,
            `EP634.Code.all_positive_layouts,
            `EP634.Code.prescribed_tile,
            `EP634.Code.square_shapes,
            `EP634.Heron.identity_square,
            `EP634.Heron.identity_iff_permutation,
            `EP634.Heron.identity_iff_signed,
            `EP634.Heron.defect_homogeneous,
            `EP634.Heron.search_pencil,
            `EP634.Heron.nontrivialDefect_iff,
            `EP634.Four.q_iff,
            `EP634.Four.exists_q,
            `EP634.Four.bounds,
            `EP634.Three.q3_iff,
            `EP634.Three.bounds,
            `EP634.Two.cover_three,
            `EP634.Two.K_pos,
            `EP634.Two.H_vertex,
            `EP634.Two.q2_iff,
            `EP634.Two.bounds,
            `EP634.Two.bounds_sharp,
            `EP634.Two.residual_bound,
            `EP634.Two.locus_spec,
            `EP634.Box.shortGrid_iff,
            `EP634.Box.radix_bits_two,
            `EP634.Box.bitTwo_growth,
            `EP634.Structure.card_bound,
            `EP634.Structure.constraint,
            `EP634.Structure.dichotomy,
            `EP634.Structure.all_proper,
            `EP634.Structure.pencil_spec,
            `EP634.Structure.chart,
            `EP634.Structure.slice_iff,
            `EP634.Structure.slice_card,
            `EP634.Structure.interval_iff,
            `EP634.Structure.shape_iff,
            `EP634.Structure.universal_iff,
            `EP634.Structure.nonstandard_relation,
            `EP634.Structure.generic_counts,
            `EP634.Structure.generic_standard,
            `EP634.Structure.powerTile_spec,
            `EP634.Structure.power_counts,
            `EP634.Structure.rational_denominator,
            `EP634.Structure.rat_counts,
            `EP634.Structure.isosceles_quartic,
            `EP634.Structure.isosceles_list,
            `EP634.Structure.isosceles_iff,
            `EP634.Structure.isoRatios_square,
            `EP634.Structure.isoRatios_other,
            `EP634.Structure.isoFinite_bound,
            `EP634.Structure.isosceles_infinite_iff,
            `EP634.Structure.three_iff,
            `EP634.Structure.two_iff,
            `EP634.Structure.eq_sharp,
            `EP634.Structure.terms,
            `EP634.Structure.number,
            `EP634.Structure.obstruction_spec,
            `EP634.Structure.small_grid,
            `EP634.Structure.grid_iff,
            `EP634.Structure.sum_iff,
            `EP634.Structure.check_iff,
            `EP634.Structure.certificate,
            `EP634.Structure.limit_le,
            `EP634.Structure.width_le,
            `EP634.Structure.width_gain,
            `EP634.Structure.classification] do
    if (clean.find? n).isSome || (checked.find? n).isNone then
      throw <| IO.userError s!"Missing replay for {n}"
    IO.println s!"REPLAY PASS  {n}"
