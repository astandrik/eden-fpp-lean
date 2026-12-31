import Q7SepOrigins
import Q7SepBook
import Q7SForest09200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R09200 (inkL inkR)

theorem i09200L : Strips inkL (bonus (left 9 2) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o092Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o092 o000 (left 9 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i09200R : Strips inkR (bonus (left 0 0) (left 9 2)) := by
  have ok := fund_ok book_proved.valid o000Valid o092Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o092 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i09200L
#print axioms EdenQuad.GridFee.i09200R
