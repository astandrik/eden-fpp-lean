import SepOrigins
import SepBook
import S6Forestk13010

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk13010 (inkL inkR)

theorem ik13010L : Strips inkL (bonus (left 13 0) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o130Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o130 o001 (left 13 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik13010R : Strips inkR (bonus (left 0 1) (left 13 0)) := by
  have ok := fund_ok book_proved.valid o001Valid o130Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o001 o130 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik13010L
#print axioms EdenTri.GridFee.ik13010R
