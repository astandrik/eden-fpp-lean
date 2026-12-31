import Q7SepOrigins
import Q7SepBook
import Q7SForest01330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R01330 (inkL inkR)

theorem i01330L : Strips inkL (bonus (left 1 3) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o013Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o013 o003 (left 1 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i01330R : Strips inkR (bonus (left 0 3) (left 1 3)) := by
  have ok := fund_ok book_proved.valid o003Valid o013Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o013 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i01330L
#print axioms EdenQuad.GridFee.i01330R
