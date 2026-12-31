import Q7SepOrigins
import Q7SepBook
import Q7SForest10200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R10200 (inkL inkR)

theorem i10200L : Strips inkL (bonus (left 10 2) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o102Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o102 o000 (left 10 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i10200R : Strips inkR (bonus (left 0 0) (left 10 2)) := by
  have ok := fund_ok book_proved.valid o000Valid o102Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o102 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i10200L
#print axioms EdenQuad.GridFee.i10200R
