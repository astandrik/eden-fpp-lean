import SepOrigins
import SepBook
import S6Forestk02000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk02000 (inkL inkR)

theorem ik02000L : Strips inkL (bonus (left 2 0) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o020Valid o000Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o020 o000 (left 2 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik02000R : Strips inkR (bonus (left 0 0) (left 2 0)) := by
  have ok := fund_ok book_proved.valid o000Valid o020Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o000 o020 (left 0 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik02000L
#print axioms EdenTri.GridFee.ik02000R
