-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.PrefixHamming.ExactDimension

theorem wishpool_solution : wishpool_target_prop := by
  intro n d hn
  simpa only [RossiPrefixHamming.prefixSet, D5.S3.Combinatorics.Graph.PrefixHamming.prefixSet] using
    D5.S3.Combinatorics.Graph.PrefixHamming.minimum_hamming_dimension n d hn
