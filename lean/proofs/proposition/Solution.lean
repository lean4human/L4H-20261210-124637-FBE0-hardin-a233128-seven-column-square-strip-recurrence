-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233128SquareStrip

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233128Count_eq (height : ℕ) :
    hardinA233128Count height = HardinA233128SquareStrip.a height := by
  classical
  unfold hardinA233128Count HardinA233128SquareStrip.a
  apply congrArg Finset.card
  apply Finset.ext
  intro A
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n
  simpa only [hardinA233128Count_eq] using HardinA233128SquareStrip.result n
