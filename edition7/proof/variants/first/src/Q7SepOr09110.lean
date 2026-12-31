import Q7SepOrigins
import Q7SepBook
import Q7SForest09110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R09110 (inkL inkR)

theorem i09110L : Strips inkL (bonus (left 9 1) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o091Valid o001Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o091 o001 (left 9 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i09110R : Strips inkR (bonus (left 0 1) (left 9 1)) := by
  have ok := fund_ok book_proved.valid o001Valid o091Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o001 o091 (left 0 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i09110L
#print axioms EdenQuad.GridFee.i09110R
