import SepOrigins
import SepBook
import S6Forestk01110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk01110 (inkL inkR)

theorem ik01110L : Strips inkL (bonus (left 1 1) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o011Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o011 o001 (left 1 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik01110R : Strips inkR (bonus (left 0 1) (left 1 1)) := by
  have ok := fund_ok book_proved.valid o001Valid o011Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o001 o011 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik01110L
#print axioms EdenTri.GridFee.ik01110R
