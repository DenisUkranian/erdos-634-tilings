import Erdos634Formal.CriterionArithmetic

/-!
# Erdős 634 Criterion §3.2: exact bracket-field decoding and a sample

The 96-letter alphabet uses 24 digits per bracket kind (P+, P-, Q+,
Q-). For each bracket family, a deterministic stack depth checker
verifies whether its subword is a balanced parenthesis sequence.

The manuscript's explicit N=2 word is checked for:
* correct length L=6(N+1);
* each digit in the base-96 alphabet;
* balanced P and Q bracket subwords.

This is a SMALL COMBINATORIAL CHECK, NOT a proof that the full
N=2 example passes every vertex/seam/shape constraint; nor does it
prove the universal port-to-geometric-dissection theorem.
-/

namespace Erdos634
namespace BracketWords

open CriterionArithmetic

/-- Digit field 0=P+, 1=P-, 2=Q+, 3=Q-. -/
def bracketTag (digit : ℕ) : ℕ := digit / 24

theorem bracket_tag_of_letter (j s c l f : ℕ)
    (hs : s < 2) (hc : c < 2) (hl : l < 3) (hf : f < 2) :
    bracketTag (letterCode j s c l f) = j := by
  unfold bracketTag letterCode
  omega

theorem bracket_tag_lt_four (digit : ℕ) (hd : digit < 96) :
    bracketTag digit < 4 := by
  unfold bracketTag
  omega

/-- Stack depth update, where None denotes a previous unmatched close. -/
def bracketStep (openTag closeTag digit : ℕ)
    (depth : Option ℕ) : Option ℕ :=
  match depth with
  | none => none
  | some k =>
      if bracketTag digit = openTag then
        some (k + 1)
      else if bracketTag digit = closeTag then
        if k = 0 then none else some (k - 1)
      else some k

/-- Purely combinatorial balanced-parentheses checker for one family. -/
abbrev validBrackets (openTag closeTag : ℕ) (xs : List ℕ) : Prop :=
  xs.foldl (fun depth d => bracketStep openTag closeTag d depth)
    (some 0) = some 0

/-- The 18-digit illustrative certificate printed in Criterion §5. -/
def exampleN2 : List ℕ :=
  [20, 62, 49, 64, 50, 60, 28, 78, 22,
   84, 74, 89, 48, 62, 28, 80, 90, 82]

theorem exampleN2_has_required_length :
    exampleN2.length = numPorts 2 := by
  decide

theorem exampleN2_alphabet :
    ∀ digit ∈ exampleN2, digit < 96 := by
  decide

theorem exampleN2_both_bracket_families_balanced :
    validBrackets 0 1 exampleN2 ∧
    validBrackets 2 3 exampleN2 := by
  decide

end BracketWords
end Erdos634
