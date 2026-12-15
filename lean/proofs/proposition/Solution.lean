-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.StatisticalMechanics.Potts.DiagonalStripDefects.HardinA229508Strip

open D5.S3.StatisticalMechanics.Potts.DiagonalStripDefects

theorem wishpool_solution : wishpool_target_prop := by
  have sameCount : hardin229508Count = HardinA229508Strip.a := by
    funext n
    unfold hardin229508Count HardinA229508Strip.a
    apply congrArg Finset.card
    apply Finset.ext
    intro f
    -- Membership depends only on the predicate of each filter.
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] <;>
      with_unfolding_all exact Iff.rfl
  unfold wishpool_target_prop
  rw [sameCount]
  exact HardinA229508Strip.result
