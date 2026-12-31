import Q7SepOrigins
import Q7SepBook
import Q7SForest03300

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R03300 (inkL inkR)

theorem i03300L : Strips inkL (bonus (left 3 3) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o033Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o033 o000 (left 3 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i03300R : Strips inkR (bonus (left 0 0) (left 3 3)) := by
  have ok := fund_ok book_proved.valid o000Valid o033Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o033 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i03300L
#print axioms EdenQuad.GridFee.i03300R
