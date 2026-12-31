import Q7SepOrigins
import Q7SepBook
import Q7SForest06100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R06100 (inkL inkR)

theorem i06100L : Strips inkL (bonus (left 6 1) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o061Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o061 o000 (left 6 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i06100R : Strips inkR (bonus (left 0 0) (left 6 1)) := by
  have ok := fund_ok book_proved.valid o000Valid o061Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o061 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i06100L
#print axioms EdenQuad.GridFee.i06100R
