import Q7SepOrigins
import Q7SepBook
import Q7SForest14030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R14030 (inkL inkR)

theorem i14030L : Strips inkL (bonus (left 14 0) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o140Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o140 o003 (left 14 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i14030R : Strips inkR (bonus (left 0 3) (left 14 0)) := by
  have ok := fund_ok book_proved.valid o003Valid o140Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o140 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i14030L
#print axioms EdenQuad.GridFee.i14030R
