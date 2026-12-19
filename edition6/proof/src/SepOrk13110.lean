import SepOrigins
import SepBook
import S6Forestk13110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk13110 (inkL inkR)

theorem ik13110L : Strips inkL (bonus (left 13 1) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o131Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o131 o001 (left 13 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik13110R : Strips inkR (bonus (left 0 1) (left 13 1)) := by
  have ok := fund_ok book_proved.valid o001Valid o131Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o001 o131 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik13110L
#print axioms EdenTri.GridFee.ik13110R
