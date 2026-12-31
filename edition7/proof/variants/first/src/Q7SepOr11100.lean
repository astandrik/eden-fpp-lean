import Q7SepOrigins
import Q7SepBook
import Q7SForest11100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R11100 (inkL inkR)

theorem i11100L : Strips inkL (bonus (left 11 1) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o111Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o111 o000 (left 11 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i11100R : Strips inkR (bonus (left 0 0) (left 11 1)) := by
  have ok := fund_ok book_proved.valid o000Valid o111Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o111 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i11100L
#print axioms EdenQuad.GridFee.i11100R
