import Q7SepOrigins
import Q7SepBook
import Q7SForest08320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R08320 (inkL inkR)

theorem i08320L : Strips inkL (bonus (left 8 3) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o083Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o083 o002 (left 8 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i08320R : Strips inkR (bonus (left 0 2) (left 8 3)) := by
  have ok := fund_ok book_proved.valid o002Valid o083Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o083 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i08320L
#print axioms EdenQuad.GridFee.i08320R
