import SepOrigins
import SepBook
import S6Forestk09020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk09020 (inkL inkR)

theorem ik09020L : Strips inkL (bonus (left 9 0) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o090Valid o002Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o090 o002 (left 9 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik09020R : Strips inkR (bonus (left 0 2) (left 9 0)) := by
  have ok := fund_ok book_proved.valid o002Valid o090Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o002 o090 (left 0 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik09020L
#print axioms EdenTri.GridFee.ik09020R
