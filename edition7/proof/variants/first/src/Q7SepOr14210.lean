import Q7SepOrigins
import Q7SepBook
import Q7SForest14210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R14210 (inkL inkR)

theorem i14210L : Strips inkL (bonus (left 14 2) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o142Valid o001Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o142 o001 (left 14 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i14210R : Strips inkR (bonus (left 0 1) (left 14 2)) := by
  have ok := fund_ok book_proved.valid o001Valid o142Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o001 o142 (left 0 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i14210L
#print axioms EdenQuad.GridFee.i14210R
