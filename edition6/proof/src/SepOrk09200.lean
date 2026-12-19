import SepOrigins
import SepBook
import S6Forestk09200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk09200 (inkL inkR)

theorem ik09200L : Strips inkL (bonus (left 9 2) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o092Valid o000Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o092 o000 (left 9 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik09200R : Strips inkR (bonus (left 0 0) (left 9 2)) := by
  have ok := fund_ok book_proved.valid o000Valid o092Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o000 o092 (left 0 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik09200L
#print axioms EdenTri.GridFee.ik09200R
