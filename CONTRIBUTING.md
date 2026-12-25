# Contributing

Everyone may propose changes via a fork and pull request. Contributions in English are preferred for international collaboration.

1. Install Elan and clone your fork.
2. Create a branch for a small, focused contribution.
3. Add definitions or lemmas in the relevant module and import new modules from PNPPSPACE.lean.
4. Run `lake build` and `lake env lean PNPPSPACE/Audit.lean`.
5. Add `#print axioms` for substantive new results to the audit module and inspect its output.
6. Open a pull request describing what is proven and any remaining assumptions.

Do not introduce `sorry`, `admit`, or unproved axioms into the verified modules. Keep open obligations as definitions or in the roadmap. Clearly distinguish object-level paraconsistent semantics from Lean's host logic and abstract interfaces from concrete machine models. A green CI result is necessary but not a substitute for mathematical review.

Please keep discussion respectful and avoid sharing personal information. 
