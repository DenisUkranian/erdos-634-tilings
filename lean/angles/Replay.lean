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
  let (_, mainDeps) := ((CollectAxioms.collect `EP634.Fan.result).run checked).run {}
  let mut count := 0
  for (n,c) in ds.toList do
    if !c.isUnsafe && !c.isPartial && mainDeps.visited.contains n then
      count := count + 1
  IO.println s!"Transitive EP634 declarations reached by Fan.result including itself: {count}"
  let mut trace := #[]
  for (n,c) in ds.toList do
    if !c.isUnsafe && !c.isPartial then
      let flag := if mainDeps.visited.contains n then "yes" else "no"
      let kind := if let .thmInfo _ := c then "theorem" else "other"
      let direct := c.getUsedConstantsAsSet.toList.filter (fun x => ds.contains x)
      let depsString := String.intercalate " " ((direct.map toString).mergeSort)
      trace := trace.push s!"{n}\t{kind}\t{flag}\t{depsString}"
  IO.println "DEPENDENCIES BEGIN"
  IO.println "declaration\tkind\tresult\tdirect_project_dependencies"
  for line in trace.qsort (· < ·) do IO.println line
  IO.println "DEPENDENCIES END"
  for n in [`EP634.Fan.result,
     `EP634.Fan.erdos634,
     `EP634.Fan.representative_bound,
     `EP634.Fan.all_pairs,
     `EP634.Fan.represented,
     `EP634.Fan.restore,
     `EP634.Fan.plainShort_le,
     `EP634.Fan.plainRat_le,
     `EP634.Fan.plainShort_sub,
     `EP634.Fan.plainRat_sub,
     `EP634.Structure.Rep.plain_le,
     `EP634.Structure.Rep.plain_sub,
     `EP634.Fan.classification,
     `EP634.Fan.finite_test,
     `EP634.Fan.tested_pair,
     `EP634.Fan.filtered,
     `EP634.Fan.shape_iff,
     `EP634.Fan.remainder_iff,
     `EP634.Fan.remainder_bound,
     `EP634.Fan.pool_complete,
     `EP634.Fan.pool_bound,
     `EP634.Fan.short_index_bound,
     `EP634.Fan.short_seeds_bound,
     `EP634.Fan.shortPool_bound,
     `EP634.Fan.short_sub,
     `EP634.Fan.angle_bound,
     `EP634.Fan.size_pair,
     `EP634.Fan.RootList.smallRows_bound,
     `EP634.Fan.count_iff,
     `EP634.Fan.outside,
     `EP634.Fan.pairs_infinite,
     `EP634.Fan.targets_infinite,
     `EP634.Fan.tiles_infinite,
     `EP634.Fan.reduction,
     `EP634.Fan.evidence,
     `EP634.Fan.corner_bound,
     `EP634.Fan.partition,
     `EP634.Fan.parameter,
     `EP634.Fan.fan_factor,
     `EP634.Fan.boundary_root,
     `EP634.Fan.gate_ne_of,
     `EP634.Fan.gate_degree,
     `EP634.Fan.gate_height,
     `EP634.Fan.gate_denominator,
     `EP634.Fan.gate_numerator,
     `EP634.Fan.six_mem,
     `EP634.Fan.rat_mem,
     `EP634.Fan.ratPool_bound,
     `EP634.Fan.folded_of_match,
     `EP634.Fan.folded_valid,
     `EP634.Fan.twice_shapes,
     `EP634.Fan.square_infinite,
     `EP634.ordinary_iff,
     `EP634.Code.ordinary_shapes,
     `EP634.Code.fixed_shapes,
     `EP634.Code.card_plan,
     `EP634.Code.boundary_sharp,
     `EP634.Plane.covers_iff_matched,
     `EP634.Plane.no_closed_pack,
     `EP634.Plane.Turn.balance,
     `EP634.Plane.Turn.inventory,
     `EP634.Structure.Rep.list_iff,
     `EP634.Structure.Rep.Short.split_rows,
     `EP634.Structure.Rep.Short.offset_bound,
     `EP634.Structure.Rep.pool_sub,
     `EP634.Structure.Rep.pool_le,
     `EP634.Structure.Rep.quadratic_bound,
     `EP634.Structure.standard_valid] do
    if (clean.find? n).isSome || (checked.find? n).isNone then
      throw <| IO.userError s!"Missing replay for {n}"
    IO.println s!"REPLAY PASS  {n}"
