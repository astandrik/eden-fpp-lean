import Q7SepOrigins
import Q7SepBook
import Q7SForest03000

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R03000 (inkL inkR)

theorem i03000L : Strips inkL (bonus (left 3 0) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o030Valid o000Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o030 o000 (left 3 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i03000R : Strips inkR (bonus (left 0 0) (left 3 0)) := by
  have ok := fund_ok book_proved.valid o000Valid o030Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o000 o030 (left 0 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i03000L
#print axioms EdenQuad.GridFee.i03000R
