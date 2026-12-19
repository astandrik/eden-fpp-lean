import SepOrigins
import SepBook
import S6Forestk08110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk08110 (inkL inkR)

theorem ik08110L : Strips inkL (bonus (left 8 1) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o081Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o081 o001 (left 8 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik08110R : Strips inkR (bonus (left 0 1) (left 8 1)) := by
  have ok := fund_ok book_proved.valid o001Valid o081Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o001 o081 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik08110L
#print axioms EdenTri.GridFee.ik08110R
