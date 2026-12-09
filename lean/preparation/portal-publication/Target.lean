import Mathlib.InformationTheory.Hamming
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Order.Interval.Finset.Fin

/-- The unordered set of the first `k` entries of a permutation. -/
def RossiPrefixHamming.prefixSet {n : ℕ} (p : Equiv.Perm (Fin n)) (k : ℕ) : Finset (Fin n) :=
  (Finset.univ.filter fun i : Fin n => i.val < k).image p

/-- The lengths of the nonempty proper prefixes. -/
abbrev RossiPrefixHamming.ProperRank (n : ℕ) := {k : Fin n // 0 < k.val}

/-- Rossi's §10.3, item 8, at the scale of Theorem 5.10(1). -/
def wishpool_target_prop : Prop :=
  ∀ (n d : ℕ), 3 ≤ n →
    ((∃ f : Equiv.Perm (Fin n) → Fin d → Bool,
      ∀ p q, hammingDist (f p) (f q) =
        2 * (Finset.univ.filter fun k : RossiPrefixHamming.ProperRank n =>
          RossiPrefixHamming.prefixSet p k.val.val ≠ RossiPrefixHamming.prefixSet q k.val.val).card) ↔
      (if n = 4 then 12 else 2 ^ n - 2) ≤ d)
