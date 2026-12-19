import SepOrigins
import SepBook
import S6Forestk11020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk11020 (inkL inkR)

theorem ik11020L : Strips inkL (bonus (left 11 0) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o110Valid o002Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o110 o002 (left 11 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik11020R : Strips inkR (bonus (left 0 2) (left 11 0)) := by
  have ok := fund_ok book_proved.valid o002Valid o110Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o002 o110 (left 0 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik11020L
#print axioms EdenTri.GridFee.ik11020R
