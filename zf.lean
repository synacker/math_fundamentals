universe zf

opaque V : Type zf
opaque belongs : V → V → Prop

axiom zf_extensionality :
  ∀ a b : V,
    (∀ x : V, belongs x a ↔ belongs x b) →
    a = b

axiom zf_empty : ∃ x : V, ∀ y : V, ¬belongs y x

axiom zf_pairing : ∀ a b : V, ∃ p : V, belongs a p ∧ belongs b p
