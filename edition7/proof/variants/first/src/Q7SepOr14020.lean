import Q7SepOrigins
import Q7SepBook
import Q7SForest14020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R14020 (inkL inkR)

theorem i14020L : Strips inkL (bonus (left 14 0) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o140Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o140 o002 (left 14 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i14020R : Strips inkR (bonus (left 0 2) (left 14 0)) := by
  have ok := fund_ok book_proved.valid o002Valid o140Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o140 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i14020L
#print axioms EdenQuad.GridFee.i14020R
