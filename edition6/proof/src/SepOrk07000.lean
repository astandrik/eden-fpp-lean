import SepOrigins
import SepBook
import S6Forestk07000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk07000 (inkL inkR)

theorem ik07000L : Strips inkL (bonus (left 7 0) (left 0 0)) := by
  have ok := fund_ok book_proved.valid o070Valid o000Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o070 o000 (left 7 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik07000R : Strips inkR (bonus (left 0 0) (left 7 0)) := by
  have ok := fund_ok book_proved.valid o000Valid o070Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o000 o070 (left 0 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik07000L
#print axioms EdenTri.GridFee.ik07000R
