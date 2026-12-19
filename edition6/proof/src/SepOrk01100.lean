import SepOrigins
import SepBook
import S6Forestk01100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk01100 (inkL inkR)

theorem ik01100L : Strips inkL (bonus (left 1 1) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o011Valid o000Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o011 o000 (left 1 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik01100R : Strips inkR (bonus (left 0 0) (left 1 1)) := by
  have ok := fund_ok book_proved.valid o000Valid o011Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o000 o011 (left 0 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik01100L
#print axioms EdenTri.GridFee.ik01100R
