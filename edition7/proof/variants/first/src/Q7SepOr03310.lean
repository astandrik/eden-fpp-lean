import Q7SepOrigins
import Q7SepBook
import Q7SForest03310

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R03310 (inkL inkR)

theorem i03310L : Strips inkL (bonus (left 3 3) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o033Valid o001Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o033 o001 (left 3 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i03310R : Strips inkR (bonus (left 0 1) (left 3 3)) := by
  have ok := fund_ok book_proved.valid o001Valid o033Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o001 o033 (left 0 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i03310L
#print axioms EdenQuad.GridFee.i03310R
