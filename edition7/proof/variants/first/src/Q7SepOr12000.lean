import Q7SepOrigins
import Q7SepBook
import Q7SForest12000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R12000 (inkL inkR)

theorem i12000L : Strips inkL (bonus (left 12 0) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o120Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o120 o000 (left 12 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i12000R : Strips inkR (bonus (left 0 0) (left 12 0)) := by
  have ok := fund_ok book_proved.valid o000Valid o120Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o120 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i12000L
#print axioms EdenQuad.GridFee.i12000R
