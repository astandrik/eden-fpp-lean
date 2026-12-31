import Q7SepOrigins
import Q7SepBook
import Q7SForest01110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R01110 (inkL inkR)

theorem i01110L : Strips inkL (bonus (left 1 1) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o011Valid o001Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o011 o001 (left 1 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i01110R : Strips inkR (bonus (left 0 1) (left 1 1)) := by
  have ok := fund_ok book_proved.valid o001Valid o011Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o001 o011 (left 0 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i01110L
#print axioms EdenQuad.GridFee.i01110R
