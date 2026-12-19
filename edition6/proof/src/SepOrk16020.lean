import SepOrigins
import SepBook
import S6Forestk16020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk16020 (inkL inkR)

theorem ik16020L : Strips inkL (bonus (left 16 0) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o160Valid o002Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o160 o002 (left 16 0) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik16020R : Strips inkR (bonus (left 0 2) (left 16 0)) := by
  have ok := fund_ok book_proved.valid o002Valid o160Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o002 o160 (left 0 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik16020L
#print axioms EdenTri.GridFee.ik16020R
