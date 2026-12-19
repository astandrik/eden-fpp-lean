import SepOrigins
import SepBook
import S6Forestk00121

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk00121 (inkL inkR)

theorem ik00121L : Strips inkL (bonus (left 0 1) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o001Valid o002Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o001 o002 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik00121R : Strips inkR (bonus (left 0 2) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o002Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o002 o001 (left 0 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik00121L
#print axioms EdenTri.GridFee.ik00121R
