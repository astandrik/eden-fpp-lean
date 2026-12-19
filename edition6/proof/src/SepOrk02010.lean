import SepOrigins
import SepBook
import S6Forestk02010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk02010 (inkL inkR)

theorem ik02010L : Strips inkL (bonus (left 2 0) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o020Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o020 o001 (left 2 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik02010R : Strips inkR (bonus (left 0 1) (left 2 0)) := by
  have ok := fund_ok book_proved.valid o001Valid o020Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o001 o020 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik02010L
#print axioms EdenTri.GridFee.ik02010R
