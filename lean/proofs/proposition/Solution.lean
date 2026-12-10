-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.PrefixHamming.ExactDimension

theorem wishpool_solution : wishpool_target_prop := by
  intro n d hn
  have prefixSet_eq (p : Equiv.Perm (Fin n)) (k : ℕ) :
      RossiPrefixHamming.prefixSet p k =
        D5.S3.Combinatorics.Graph.PrefixHamming.prefixSet p k := by
    apply Finset.ext
    intro x
    simp only [RossiPrefixHamming.prefixSet,
      D5.S3.Combinatorics.Graph.PrefixHamming.prefixSet, Finset.mem_image,
      Finset.mem_filter, Finset.mem_univ, true_and]
  have h := D5.S3.Combinatorics.Graph.PrefixHamming.minimum_hamming_dimension n d hn
  constructor
  · rintro ⟨f, hf⟩
    apply h.mp
    refine ⟨f, ?_⟩
    intro p q
    refine (hf p q).trans ?_
    refine congrArg (fun s : Finset (RossiPrefixHamming.ProperRank n) => 2 * s.card) ?_
    apply Finset.ext
    intro k
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, prefixSet_eq]
  · intro hd
    obtain ⟨f, hf⟩ := h.mpr hd
    refine ⟨f, ?_⟩
    intro p q
    refine (hf p q).trans ?_
    refine congrArg (fun s : Finset (RossiPrefixHamming.ProperRank n) => 2 * s.card) ?_
    apply Finset.ext
    intro k
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, prefixSet_eq]
