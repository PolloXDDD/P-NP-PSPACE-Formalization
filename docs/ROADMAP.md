# Formalization roadmap

The article proposes using a paraconsistent treatment of relativization and a TQBF oracle to derive unrelativized class equalities. Preserve that proposed argument while making its mathematical obligations explicit.

1. **Logic:** extend the initial four-valued semantics to formulas, valuations, connectives, and a consequence relation. Prove non-explosion for that relation.
2. **Machines:** formalize ordinary and oracle Turing machines, time and space bounds, and the definitions of P, NP, PSPACE and their relativized counterparts. The current Classes structure is an interface only.
3. **Relativization:** formalize the Baker–Gill–Solovay result and distinguish the statements for distinct oracles.
4. **TQBF:** formalize PSPACE-completeness and the relativized collapse for the TQBF oracle under the chosen model.
5. **Bridge:** prove or identify the additional assumptions necessary for the article's proposed equivalences between relativized and ordinary equalities. The coexistence of distinct oracle results alone does not supply this implication.
6. **Conclusion:** establish the target equalities only after the preceding obligations are discharged; audit all dependencies.

## Initial status

- [x] Define four-valued evidence and prove a non-explosion witness.
- [ ] Full object-language consequence relation.
- [ ] Concrete machine-based classes and oracle semantics.
- [ ] Relativization and TQBF theorems.
- [ ] Oracle-erasure bridge.
- [ ] Unrelativized collapse.

Countermodels, corrections and partial formalizations are welcome.
