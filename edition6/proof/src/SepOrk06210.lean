import SepOrigins
import SepBook
import S6Forestk06210

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk06210 (inkL inkR)

theorem ik06210L : Strips inkL (bonus (left 6 2) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o062Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o062 o001 (left 6 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik06210R : Strips inkR (bonus (left 0 1) (left 6 2)) := by
  have ok := fund_ok book_proved.valid o001Valid o062Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o001 o062 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik06210L
#print axioms EdenTri.GridFee.ik06210R
