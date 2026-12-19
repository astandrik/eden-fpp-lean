import SepOrigins
import SepBook
import S6Forestk13100

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk13100 (inkL inkR)

theorem ik13100L : Strips inkL (bonus (left 13 1) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o131Valid o000Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o131 o000 (left 13 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik13100R : Strips inkR (bonus (left 0 0) (left 13 1)) := by
  have ok := fund_ok book_proved.valid o000Valid o131Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o000 o131 (left 0 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik13100L
#print axioms EdenTri.GridFee.ik13100R
