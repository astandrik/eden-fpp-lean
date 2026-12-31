import Q7SepOrigins
import Q7SepBook
import Q7SForest15300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R15300 (inkL inkR)

theorem i15300L : Strips inkL (bonus (left 15 3) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o153Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o153 o000 (left 15 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i15300R : Strips inkR (bonus (left 0 0) (left 15 3)) := by
  have ok := fund_ok book_proved.valid o000Valid o153Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o153 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i15300L
#print axioms EdenQuad.GridFee.i15300R
