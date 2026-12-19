import SepOrigins
import SepBook
import S6Forestk12110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk12110 (inkL inkR)

theorem ik12110L : Strips inkL (bonus (left 12 1) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o121Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o121 o001 (left 12 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik12110R : Strips inkR (bonus (left 0 1) (left 12 1)) := by
  have ok := fund_ok book_proved.valid o001Valid o121Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o001 o121 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik12110L
#print axioms EdenTri.GridFee.ik12110R
