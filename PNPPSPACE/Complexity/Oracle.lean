/-!
# Oracle complexity: open formalization interface
These are abstract interfaces, not yet machine-based definitions of P, NP or PSPACE.
No oracle-erasure hypothesis is assumed.
-/
namespace PNPPSPACE.Complexity

abbrev Language := List Bool → Prop
abbrev ComplexityClass := Language → Prop

structure Classes where
  P : ComplexityClass
  NP : ComplexityClass
  PSPACE : ComplexityClass

def Collapse (c : Classes) : Prop :=
  c.P = c.NP ∧ c.P = c.PSPACE

/-- The proposed bridge from oracle-relative to unrelativized collapse.
    This is a definition of an open proof obligation, not a theorem. -/
def OracleErasure (ordinary relative : Classes) : Prop :=
  Collapse relative → Collapse ordinary

end PNPPSPACE.Complexity
