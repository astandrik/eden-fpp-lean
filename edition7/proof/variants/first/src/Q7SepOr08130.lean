import Q7SepOrigins
import Q7SepBook
import Q7SForest08130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R08130 (inkL inkR)

theorem i08130L : Strips inkL (bonus (left 8 1) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o081Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o081 o003 (left 8 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i08130R : Strips inkR (bonus (left 0 3) (left 8 1)) := by
  have ok := fund_ok book_proved.valid o003Valid o081Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o081 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i08130L
#print axioms EdenQuad.GridFee.i08130R
