import SepOrigins
import SepBook
import S6Forestk10200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk10200 (inkL inkR)

theorem ik10200L : Strips inkL (bonus (left 10 2) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o102Valid o000Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o102 o000 (left 10 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik10200R : Strips inkR (bonus (left 0 0) (left 10 2)) := by
  have ok := fund_ok book_proved.valid o000Valid o102Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o000 o102 (left 0 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik10200L
#print axioms EdenTri.GridFee.ik10200R
