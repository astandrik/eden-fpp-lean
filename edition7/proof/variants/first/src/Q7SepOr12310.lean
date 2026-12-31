import Q7SepOrigins
import Q7SepBook
import Q7SForest12310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R12310 (inkL inkR)

theorem i12310L : Strips inkL (bonus (left 12 3) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o123Valid o001Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o123 o001 (left 12 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i12310R : Strips inkR (bonus (left 0 1) (left 12 3)) := by
  have ok := fund_ok book_proved.valid o001Valid o123Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o001 o123 (left 0 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i12310L
#print axioms EdenQuad.GridFee.i12310R
