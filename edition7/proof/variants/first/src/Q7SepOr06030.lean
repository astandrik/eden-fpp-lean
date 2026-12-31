import Q7SepOrigins
import Q7SepBook
import Q7SForest06030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R06030 (inkL inkR)

theorem i06030L : Strips inkL (bonus (left 6 0) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o060Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o060 o003 (left 6 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i06030R : Strips inkR (bonus (left 0 3) (left 6 0)) := by
  have ok := fund_ok book_proved.valid o003Valid o060Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o060 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i06030L
#print axioms EdenQuad.GridFee.i06030R
