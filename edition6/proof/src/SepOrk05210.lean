import SepOrigins
import SepBook
import S6Forestk05210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk05210 (inkL inkR)

theorem ik05210L : Strips inkL (bonus (left 5 2) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o052Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o052 o001 (left 5 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik05210R : Strips inkR (bonus (left 0 1) (left 5 2)) := by
  have ok := fund_ok book_proved.valid o001Valid o052Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o001 o052 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik05210L
#print axioms EdenTri.GridFee.ik05210R
