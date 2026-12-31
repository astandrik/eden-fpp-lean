import Q7SepOrigins
import Q7SepBook
import Q7SForest04100

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R04100 (inkL inkR)

theorem i04100L : Strips inkL (bonus (left 4 1) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o041Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o041 o000 (left 4 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i04100R : Strips inkR (bonus (left 0 0) (left 4 1)) := by
  have ok := fund_ok book_proved.valid o000Valid o041Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o041 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i04100L
#print axioms EdenQuad.GridFee.i04100R
