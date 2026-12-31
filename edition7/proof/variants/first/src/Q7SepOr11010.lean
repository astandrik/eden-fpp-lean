import Q7SepOrigins
import Q7SepBook
import Q7SForest11010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R11010 (inkL inkR)

theorem i11010L : Strips inkL (bonus (left 11 0) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o110Valid o001Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o110 o001 (left 11 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i11010R : Strips inkR (bonus (left 0 1) (left 11 0)) := by
  have ok := fund_ok book_proved.valid o001Valid o110Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o001 o110 (left 0 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i11010L
#print axioms EdenQuad.GridFee.i11010R
