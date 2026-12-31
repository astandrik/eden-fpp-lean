import Q7SepOrigins
import Q7SepBook
import Q7SForest15110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R15110 (inkL inkR)

theorem i15110L : Strips inkL (bonus (left 15 1) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o151Valid o001Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o151 o001 (left 15 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i15110R : Strips inkR (bonus (left 0 1) (left 15 1)) := by
  have ok := fund_ok book_proved.valid o001Valid o151Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o001 o151 (left 0 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i15110L
#print axioms EdenQuad.GridFee.i15110R
