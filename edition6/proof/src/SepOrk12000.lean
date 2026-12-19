import SepOrigins
import SepBook
import S6Forestk12000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk12000 (inkL inkR)

theorem ik12000L : Strips inkL (bonus (left 12 0) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o120Valid o000Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o120 o000 (left 12 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik12000R : Strips inkR (bonus (left 0 0) (left 12 0)) := by
  have ok := fund_ok book_proved.valid o000Valid o120Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o000 o120 (left 0 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik12000L
#print axioms EdenTri.GridFee.ik12000R
