import Q7SepOrigins
import Q7SepBook
import Q7SForest11110

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R11110 (inkL inkR)

theorem i11110L : Strips inkL (bonus (left 11 1) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o111Valid o001Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o111 o001 (left 11 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i11110R : Strips inkR (bonus (left 0 1) (left 11 1)) := by
  have ok := fund_ok book_proved.valid o001Valid o111Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o001 o111 (left 0 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i11110L
#print axioms EdenQuad.GridFee.i11110R
