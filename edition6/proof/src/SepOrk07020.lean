import SepOrigins
import SepBook
import S6Forestk07020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk07020 (inkL inkR)

theorem ik07020L : Strips inkL (bonus (left 7 0) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o070Valid o002Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o070 o002 (left 7 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik07020R : Strips inkR (bonus (left 0 2) (left 7 0)) := by
  have ok := fund_ok book_proved.valid o002Valid o070Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o002 o070 (left 0 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik07020L
#print axioms EdenTri.GridFee.ik07020R
