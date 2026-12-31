import Q7SepOrigins
import Q7SepBook
import Q7SForest02320

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R02320 (inkL inkR)

theorem i02320L : Strips inkL (bonus (left 2 3) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o023Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o023 o002 (left 2 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i02320R : Strips inkR (bonus (left 0 2) (left 2 3)) := by
  have ok := fund_ok book_proved.valid o002Valid o023Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o023 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i02320L
#print axioms EdenQuad.GridFee.i02320R
