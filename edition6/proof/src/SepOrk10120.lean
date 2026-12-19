import SepOrigins
import SepBook
import S6Forestk10120

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk10120 (inkL inkR)

theorem ik10120L : Strips inkL (bonus (left 10 1) (left 0 2)) := by
  have ok := fund_ok book_proved.valid o101Valid o002Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o101 o002 (left 10 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik10120R : Strips inkR (bonus (left 0 2) (left 10 1)) := by
  have ok := fund_ok book_proved.valid o002Valid o101Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o002 o101 (left 0 2) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik10120L
#print axioms EdenTri.GridFee.ik10120R
