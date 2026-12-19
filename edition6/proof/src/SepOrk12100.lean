import SepOrigins
import SepBook
import S6Forestk12100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk12100 (inkL inkR)

theorem ik12100L : Strips inkL (bonus (left 12 1) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o121Valid o000Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o121 o000 (left 12 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik12100R : Strips inkR (bonus (left 0 0) (left 12 1)) := by
  have ok := fund_ok book_proved.valid o000Valid o121Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o000 o121 (left 0 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik12100L
#print axioms EdenTri.GridFee.ik12100R
