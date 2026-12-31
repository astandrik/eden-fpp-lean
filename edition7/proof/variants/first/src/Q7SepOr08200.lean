import Q7SepOrigins
import Q7SepBook
import Q7SForest08200

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R08200 (inkL inkR)

theorem i08200L : Strips inkL (bonus (left 8 2) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o082Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o082 o000 (left 8 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i08200R : Strips inkR (bonus (left 0 0) (left 8 2)) := by
  have ok := fund_ok book_proved.valid o000Valid o082Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o082 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i08200L
#print axioms EdenQuad.GridFee.i08200R
