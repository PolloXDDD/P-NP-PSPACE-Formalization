/-!
# Four-valued semantics
A formula can have independent positive and negative evidence.
The host logic of Lean remains classical/constructive; this is an object-level semantics.
-/
namespace PNPPSPACE.Logic

structure TruthValue where
  positive : Bool
  negative : Bool
  deriving DecidableEq, Repr

def neg (v : TruthValue) : TruthValue := ⟨v.negative, v.positive⟩

def designated (v : TruthValue) : Prop := v.positive = true

def both : TruthValue := ⟨true, true⟩
def neither : TruthValue := ⟨false, false⟩

/-- First lemma: a value and its negation can both be designated. -/
theorem contradiction_designated : designated both ∧ designated (neg both) := by
  exact ⟨rfl, rfl⟩

/-- Non-explosion: a contradiction does not force every value to be designated. -/
theorem non_explosion :
    ∃ p q : TruthValue, designated p ∧ designated (neg p) ∧ ¬ designated q := by
  refine ⟨both, neither, rfl, rfl, ?_⟩
  change ¬ (false = true)
  decide

end PNPPSPACE.Logic
