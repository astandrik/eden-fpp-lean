import Q7SepOrigins
import Q7SepBook
import Q7SForest07320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R07320 (inkL inkR)

theorem i07320L : Strips inkL (bonus (left 7 3) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o073Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o073 o002 (left 7 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i07320R : Strips inkR (bonus (left 0 2) (left 7 3)) := by
  have ok := fund_ok book_proved.valid o002Valid o073Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o073 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i07320L
#print axioms EdenQuad.GridFee.i07320R
