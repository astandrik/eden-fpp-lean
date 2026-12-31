import Q7SepOrigins
import Q7SepBook
import Q7SForest03020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R03020 (inkL inkR)

theorem i03020L : Strips inkL (bonus (left 3 0) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o030Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o030 o002 (left 3 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i03020R : Strips inkR (bonus (left 0 2) (left 3 0)) := by
  have ok := fund_ok book_proved.valid o002Valid o030Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o030 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i03020L
#print axioms EdenQuad.GridFee.i03020R
