import Q7SepOrigins
import Q7SepBook
import Q7SForest08220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R08220 (inkL inkR)

theorem i08220L : Strips inkL (bonus (left 8 2) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o082Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o082 o002 (left 8 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i08220R : Strips inkR (bonus (left 0 2) (left 8 2)) := by
  have ok := fund_ok book_proved.valid o002Valid o082Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o082 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i08220L
#print axioms EdenQuad.GridFee.i08220R
