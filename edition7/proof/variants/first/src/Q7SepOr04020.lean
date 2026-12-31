import Q7SepOrigins
import Q7SepBook
import Q7SForest04020

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R04020 (inkL inkR)

theorem i04020L : Strips inkL (bonus (left 4 0) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o040Valid o002Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o040 o002 (left 4 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i04020R : Strips inkR (bonus (left 0 2) (left 4 0)) := by
  have ok := fund_ok book_proved.valid o002Valid o040Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o002 o040 (left 0 2) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i04020L
#print axioms EdenQuad.GridFee.i04020R
