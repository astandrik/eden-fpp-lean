import Q7SepOrigins
import Q7SepBook
import Q7SForest13000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R13000 (inkL inkR)

theorem i13000L : Strips inkL (bonus (left 13 0) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o130Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o130 o000 (left 13 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i13000R : Strips inkR (bonus (left 0 0) (left 13 0)) := by
  have ok := fund_ok book_proved.valid o000Valid o130Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o130 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i13000L
#print axioms EdenQuad.GridFee.i13000R
