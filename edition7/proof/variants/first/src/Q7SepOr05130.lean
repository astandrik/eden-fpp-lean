import Q7SepOrigins
import Q7SepBook
import Q7SForest05130

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R05130 (inkL inkR)

theorem i05130L : Strips inkL (bonus (left 5 1) (left 0 3)) := by
  have ok := fund_ok book_proved.valid o051Valid o003Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o051 o003 (left 5 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i05130R : Strips inkR (bonus (left 0 3) (left 5 1)) := by
  have ok := fund_ok book_proved.valid o003Valid o051Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o003 o051 (left 0 3) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i05130L
#print axioms EdenQuad.GridFee.i05130R
