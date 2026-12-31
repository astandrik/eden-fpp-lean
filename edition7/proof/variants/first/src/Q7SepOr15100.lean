import Q7SepOrigins
import Q7SepBook
import Q7SForest15100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R15100 (inkL inkR)

theorem i15100L : Strips inkL (bonus (left 15 1) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o151Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o151 o000 (left 15 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i15100R : Strips inkR (bonus (left 0 0) (left 15 1)) := by
  have ok := fund_ok book_proved.valid o000Valid o151Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o151 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i15100L
#print axioms EdenQuad.GridFee.i15100R
