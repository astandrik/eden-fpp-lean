import SepOrigins
import SepBook
import S6Forestk07100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk07100 (inkL inkR)

theorem ik07100L : Strips inkL (bonus (left 7 1) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o071Valid o000Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o071 o000 (left 7 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik07100R : Strips inkR (bonus (left 0 0) (left 7 1)) := by
  have ok := fund_ok book_proved.valid o000Valid o071Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o000 o071 (left 0 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik07100L
#print axioms EdenTri.GridFee.ik07100R
