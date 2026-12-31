import Q7SepOrigins
import Q7SepBook
import Q7SForest00230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R00230 (inkL inkR)

theorem i00230L : Strips inkL (bonus (left 0 2) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o002Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o002 o003 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i00230R : Strips inkR (bonus (left 0 3) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o003Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o002 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i00230L
#print axioms EdenQuad.GridFee.i00230R
