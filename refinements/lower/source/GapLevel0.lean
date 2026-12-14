import GapLevel0Part1
import GapLevel0Part2
import GapLevel0Part3
import GapLevel0Part4
import GapLevel0Part5
import GapLevel0Part6
import GapLevel0Part7

namespace Wide.Trace.Saved.K0
open EdenBaseFast
theorem complete : ∀ a ≤ cut 0, Done (actual 0 a) (stop 0) := by
  intro a ha
  change a ≤ 13 at ha
  match a with
  | 0 => exact done_0
  | 1 => exact done_1
  | 2 => exact done_2
  | 3 => exact done_3
  | 4 => exact done_4
  | 5 => exact done_5
  | 6 => exact done_6
  | 7 => exact done_7
  | 8 => exact done_8
  | 9 => exact done_9
  | 10 => exact done_10
  | 11 => exact done_11
  | 12 => exact done_12
  | 13 => exact done_13
  | _+14 => omega
#print axioms complete

end Wide.Trace.Saved.K0
