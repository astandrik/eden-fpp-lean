import SepOrigins
import SepBook
import S6Forestk05200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk05200 (inkL inkR)

theorem ik05200L : Strips inkL (bonus (left 5 2) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o052Valid o000Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o052 o000 (left 5 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik05200R : Strips inkR (bonus (left 0 0) (left 5 2)) := by
  have ok := fund_ok book_proved.valid o000Valid o052Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o000 o052 (left 0 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik05200L
#print axioms EdenTri.GridFee.ik05200R
