-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Dice.RankingProfileRealization

universe u

theorem wishpool_solution : wishpool_target_prop.{u} := by
  intro v hv
  exact D5.S3.Combinatorics.Dice.RankingProfileRealization.problem_five v hv
