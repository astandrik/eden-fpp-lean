import Q7SepOrigins
import Q7SepBook
import Q7SForest06220

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R06220 (inkL inkR)

theorem i06220L : Strips inkL (bonus (left 6 2) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o062Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o062 o002 (left 6 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i06220R : Strips inkR (bonus (left 0 2) (left 6 2)) := by
  have ok := fund_ok book_proved.valid o002Valid o062Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o062 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i06220L
#print axioms EdenQuad.GridFee.i06220R
