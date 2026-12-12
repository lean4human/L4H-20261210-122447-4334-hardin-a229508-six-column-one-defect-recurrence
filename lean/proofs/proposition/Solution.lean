-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.StatisticalMechanics.Potts.DiagonalStripDefects.HardinA229508Strip

theorem wishpool_solution : wishpool_target_prop := by
  have sameCount : hardin229508Count = D5.S3.StatisticalMechanics.Potts.DiagonalStripDefects.HardinA229508Strip.a := by
    with_unfolding_all rfl
  unfold wishpool_target_prop
  rw [sameCount]
  exact D5.S3.StatisticalMechanics.Potts.DiagonalStripDefects.HardinA229508Strip.result
