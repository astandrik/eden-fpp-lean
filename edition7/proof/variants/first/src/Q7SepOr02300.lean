import Q7SepOrigins
import Q7SepBook
import Q7SForest02300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R02300 (inkL inkR)

theorem i02300L : Strips inkL (bonus (left 2 3) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o023Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o023 o000 (left 2 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i02300R : Strips inkR (bonus (left 0 0) (left 2 3)) := by
  have ok := fund_ok book_proved.valid o000Valid o023Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o023 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i02300L
#print axioms EdenQuad.GridFee.i02300R
