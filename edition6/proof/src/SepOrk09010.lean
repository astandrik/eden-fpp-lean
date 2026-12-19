import SepOrigins
import SepBook
import S6Forestk09010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk09010 (inkL inkR)

theorem ik09010L : Strips inkL (bonus (left 9 0) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o090Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o090 o001 (left 9 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik09010R : Strips inkR (bonus (left 0 1) (left 9 0)) := by
  have ok := fund_ok book_proved.valid o001Valid o090Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o001 o090 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik09010L
#print axioms EdenTri.GridFee.ik09010R
