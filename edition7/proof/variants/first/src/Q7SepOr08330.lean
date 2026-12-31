import Q7SepOrigins
import Q7SepBook
import Q7SForest08330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R08330 (inkL inkR)

theorem i08330L : Strips inkL (bonus (left 8 3) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o083Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o083 o003 (left 8 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i08330R : Strips inkR (bonus (left 0 3) (left 8 3)) := by
  have ok := fund_ok book_proved.valid o003Valid o083Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o083 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i08330L
#print axioms EdenQuad.GridFee.i08330R
