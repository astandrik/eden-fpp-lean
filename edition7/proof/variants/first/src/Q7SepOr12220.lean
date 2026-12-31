import Q7SepOrigins
import Q7SepBook
import Q7SForest12220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R12220 (inkL inkR)

theorem i12220L : Strips inkL (bonus (left 12 2) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o122Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o122 o002 (left 12 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i12220R : Strips inkR (bonus (left 0 2) (left 12 2)) := by
  have ok := fund_ok book_proved.valid o002Valid o122Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o122 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i12220L
#print axioms EdenQuad.GridFee.i12220R
