import Q7SepOrigins
import Q7SepBook
import Q7SForest11330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R11330 (inkL inkR)

theorem i11330L : Strips inkL (bonus (left 11 3) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o113Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o113 o003 (left 11 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i11330R : Strips inkR (bonus (left 0 3) (left 11 3)) := by
  have ok := fund_ok book_proved.valid o003Valid o113Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o113 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i11330L
#print axioms EdenQuad.GridFee.i11330R
