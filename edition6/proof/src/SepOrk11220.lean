import SepOrigins
import SepBook
import S6Forestk11220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk11220 (inkL inkR)

theorem ik11220L : Strips inkL (bonus (left 11 2) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o112Valid o002Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o112 o002 (left 11 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik11220R : Strips inkR (bonus (left 0 2) (left 11 2)) := by
  have ok := fund_ok book_proved.valid o002Valid o112Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o002 o112 (left 0 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik11220L
#print axioms EdenTri.GridFee.ik11220R
