import SepOrigins
import SepBook
import S6Forestk01220

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk01220 (inkL inkR)

theorem ik01220L : Strips inkL (bonus (left 1 2) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o012Valid o002Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o012 o002 (left 1 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik01220R : Strips inkR (bonus (left 0 2) (left 1 2)) := by
  have ok := fund_ok book_proved.valid o002Valid o012Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o002 o012 (left 0 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik01220L
#print axioms EdenTri.GridFee.ik01220R
