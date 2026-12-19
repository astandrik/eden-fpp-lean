import SepOrigins
import SepBook
import S6Forestk04210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk04210 (inkL inkR)

theorem ik04210L : Strips inkL (bonus (left 4 2) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o042Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o042 o001 (left 4 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik04210R : Strips inkR (bonus (left 0 1) (left 4 2)) := by
  have ok := fund_ok book_proved.valid o001Valid o042Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o001 o042 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik04210L
#print axioms EdenTri.GridFee.ik04210R
