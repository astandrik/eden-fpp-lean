import Q7SepOrigins
import Q7SepBook
import Q7SForest09330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R09330 (inkL inkR)

theorem i09330L : Strips inkL (bonus (left 9 3) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o093Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o093 o003 (left 9 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i09330R : Strips inkR (bonus (left 0 3) (left 9 3)) := by
  have ok := fund_ok book_proved.valid o003Valid o093Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o093 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i09330L
#print axioms EdenQuad.GridFee.i09330R
