import Q7SepOrigins
import Q7SepBook
import Q7SForest13110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R13110 (inkL inkR)

theorem i13110L : Strips inkL (bonus (left 13 1) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o131Valid o001Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o131 o001 (left 13 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i13110R : Strips inkR (bonus (left 0 1) (left 13 1)) := by
  have ok := fund_ok book_proved.valid o001Valid o131Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o001 o131 (left 0 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i13110L
#print axioms EdenQuad.GridFee.i13110R
