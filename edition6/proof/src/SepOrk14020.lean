import SepOrigins
import SepBook
import S6Forestk14020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk14020 (inkL inkR)

theorem ik14020L : Strips inkL (bonus (left 14 0) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o140Valid o002Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o140 o002 (left 14 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik14020R : Strips inkR (bonus (left 0 2) (left 14 0)) := by
  have ok := fund_ok book_proved.valid o002Valid o140Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o002 o140 (left 0 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik14020L
#print axioms EdenTri.GridFee.ik14020R
