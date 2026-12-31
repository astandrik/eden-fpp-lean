import Q7SepOrigins
import Q7SepBook
import Q7SForest16030

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R16030 (inkL inkR)

theorem i16030L : Strips inkL (bonus (left 16 0) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o160Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o160 o003 (left 16 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i16030R : Strips inkR (bonus (left 0 3) (left 16 0)) := by
  have ok := fund_ok book_proved.valid o003Valid o160Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o160 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i16030L
#print axioms EdenQuad.GridFee.i16030R
