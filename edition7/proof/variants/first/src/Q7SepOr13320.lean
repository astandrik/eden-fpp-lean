import Q7SepOrigins
import Q7SepBook
import Q7SForest13320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R13320 (inkL inkR)

theorem i13320L : Strips inkL (bonus (left 13 3) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o133Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o133 o002 (left 13 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i13320R : Strips inkR (bonus (left 0 2) (left 13 3)) := by
  have ok := fund_ok book_proved.valid o002Valid o133Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o133 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i13320L
#print axioms EdenQuad.GridFee.i13320R
