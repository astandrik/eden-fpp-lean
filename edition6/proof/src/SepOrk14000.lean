import SepOrigins
import SepBook
import S6Forestk14000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk14000 (inkL inkR)

theorem ik14000L : Strips inkL (bonus (left 14 0) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o140Valid o000Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o140 o000 (left 14 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik14000R : Strips inkR (bonus (left 0 0) (left 14 0)) := by
  have ok := fund_ok book_proved.valid o000Valid o140Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o000 o140 (left 0 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik14000L
#print axioms EdenTri.GridFee.ik14000R
