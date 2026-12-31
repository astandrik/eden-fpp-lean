import Q7SepOrigins
import Q7SepBook
import Q7SForest02020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R02020 (inkL inkR)

theorem i02020L : Strips inkL (bonus (left 2 0) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o020Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o020 o002 (left 2 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i02020R : Strips inkR (bonus (left 0 2) (left 2 0)) := by
  have ok := fund_ok book_proved.valid o002Valid o020Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o020 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i02020L
#print axioms EdenQuad.GridFee.i02020R
