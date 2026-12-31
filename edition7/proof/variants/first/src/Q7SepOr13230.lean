import Q7SepOrigins
import Q7SepBook
import Q7SForest13230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R13230 (inkL inkR)

theorem i13230L : Strips inkL (bonus (left 13 2) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o132Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o132 o003 (left 13 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i13230R : Strips inkR (bonus (left 0 3) (left 13 2)) := by
  have ok := fund_ok book_proved.valid o003Valid o132Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o132 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i13230L
#print axioms EdenQuad.GridFee.i13230R
