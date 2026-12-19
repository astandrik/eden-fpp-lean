import SepOrigins
import SepBook
import S6Forestk04010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk04010 (inkL inkR)

theorem ik04010L : Strips inkL (bonus (left 4 0) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o040Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o040 o001 (left 4 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik04010R : Strips inkR (bonus (left 0 1) (left 4 0)) := by
  have ok := fund_ok book_proved.valid o001Valid o040Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o001 o040 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik04010L
#print axioms EdenTri.GridFee.ik04010R
