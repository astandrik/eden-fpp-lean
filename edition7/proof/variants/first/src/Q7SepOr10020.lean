import Q7SepOrigins
import Q7SepBook
import Q7SForest10020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R10020 (inkL inkR)

theorem i10020L : Strips inkL (bonus (left 10 0) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o100Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o100 o002 (left 10 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i10020R : Strips inkR (bonus (left 0 2) (left 10 0)) := by
  have ok := fund_ok book_proved.valid o002Valid o100Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o100 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i10020L
#print axioms EdenQuad.GridFee.i10020R
