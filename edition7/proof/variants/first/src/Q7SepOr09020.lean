import Q7SepOrigins
import Q7SepBook
import Q7SForest09020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R09020 (inkL inkR)

theorem i09020L : Strips inkL (bonus (left 9 0) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o090Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o090 o002 (left 9 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i09020R : Strips inkR (bonus (left 0 2) (left 9 0)) := by
  have ok := fund_ok book_proved.valid o002Valid o090Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o090 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i09020L
#print axioms EdenQuad.GridFee.i09020R
