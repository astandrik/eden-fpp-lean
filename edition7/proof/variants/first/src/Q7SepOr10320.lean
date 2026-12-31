import Q7SepOrigins
import Q7SepBook
import Q7SForest10320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R10320 (inkL inkR)

theorem i10320L : Strips inkL (bonus (left 10 3) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o103Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o103 o002 (left 10 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i10320R : Strips inkR (bonus (left 0 2) (left 10 3)) := by
  have ok := fund_ok book_proved.valid o002Valid o103Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o103 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i10320L
#print axioms EdenQuad.GridFee.i10320R
