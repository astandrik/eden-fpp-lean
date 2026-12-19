import SepOrigins
import SepBook
import S6Forestk15120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk15120 (inkL inkR)

theorem ik15120L : Strips inkL (bonus (left 15 1) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o151Valid o002Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o151 o002 (left 15 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik15120R : Strips inkR (bonus (left 0 2) (left 15 1)) := by
  have ok := fund_ok book_proved.valid o002Valid o151Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o002 o151 (left 0 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik15120L
#print axioms EdenTri.GridFee.ik15120R
