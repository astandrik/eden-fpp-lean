import Q7SepOrigins
import Q7SepBook
import Q7SForest10210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R10210 (inkL inkR)

theorem i10210L : Strips inkL (bonus (left 10 2) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o102Valid o001Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o102 o001 (left 10 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i10210R : Strips inkR (bonus (left 0 1) (left 10 2)) := by
  have ok := fund_ok book_proved.valid o001Valid o102Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o001 o102 (left 0 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i10210L
#print axioms EdenQuad.GridFee.i10210R
