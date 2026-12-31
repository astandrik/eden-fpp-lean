import Q7SepOrigins
import Q7SepBook
import Q7SForest09030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R09030 (inkL inkR)

theorem i09030L : Strips inkL (bonus (left 9 0) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o090Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o090 o003 (left 9 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i09030R : Strips inkR (bonus (left 0 3) (left 9 0)) := by
  have ok := fund_ok book_proved.valid o003Valid o090Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o090 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i09030L
#print axioms EdenQuad.GridFee.i09030R
