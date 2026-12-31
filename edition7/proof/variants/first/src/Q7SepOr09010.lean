import Q7SepOrigins
import Q7SepBook
import Q7SForest09010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open Gain
open EdenSeven.R09010 (inkL inkR)

theorem i09010L : Strips inkL (bonus (left 9 0) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o090Valid o001Valid (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSeven.book.bank o090 o001 (left 9 0) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

theorem i09010R : Strips inkR (bonus (left 0 1) (left 9 0)) := by
  have ok := fund_ok book_proved.valid o001Valid o090Valid (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSeven.book.bank o001 o090 (left 0 1) := by
    funext s
    fin_cases s <;> decide +kernel
  rw [step]
  exact ok

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.i09010L
#print axioms EdenQuad.GridFee.i09010R
