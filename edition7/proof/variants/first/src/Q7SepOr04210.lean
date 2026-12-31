import Q7SepOrigins
import Q7SepBook
import Q7SForest04210

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R04210 (inkL inkR)

theorem i04210L : Strips inkL (bonus (left 4 2) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o042Valid o001Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o042 o001 (left 4 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i04210R : Strips inkR (bonus (left 0 1) (left 4 2)) := by
  have ok := fund_ok book_proved.valid o001Valid o042Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o001 o042 (left 0 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i04210L
#print axioms EdenQuad.GridFee.i04210R
