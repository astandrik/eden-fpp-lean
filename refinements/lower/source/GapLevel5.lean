import GapLevel5Part1
import GapLevel5Part2
import GapLevel5Part3
import GapLevel5Part4

namespace Wide.Trace.Saved.K5
open EdenBaseFast
theorem complete : ∀ a ≤ cut 5, Done (actual 5 a) (stop 5) := by
  intro a ha
  change a ≤ 3 at ha
  match a with
  | 0 => exact done_0
  | 1 => exact done_1
  | 2 => exact done_2
  | 3 => exact done_3
  | _+4 => omega
#print axioms complete

end Wide.Trace.Saved.K5
