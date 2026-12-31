import Q7SepOrigins
import Q7SepBook
import Q7SForest03230

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R03230 (inkL inkR)

theorem i03230L : Strips inkL (bonus (left 3 2) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o032Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o032 o003 (left 3 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i03230R : Strips inkR (bonus (left 0 3) (left 3 2)) := by
  have ok := fund_ok book_proved.valid o003Valid o032Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o032 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i03230L
#print axioms EdenQuad.GridFee.i03230R
