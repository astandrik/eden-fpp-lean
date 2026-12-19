import SepOrigins
import SepBook
import S6Forestk03110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

open Gain

open EdenSix.Rk03110 (inkL inkR)

theorem ik03110L : Strips inkL (bonus (left 3 1) (left 0 1)) := by
  have ok := fund_ok book_proved.valid o031Valid o001Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkL = fund EdenSix.book.bank o031 o001 (left 3 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

theorem ik03110R : Strips inkR (bonus (left 0 1) (left 3 1)) := by
  have ok := fund_ok book_proved.valid o001Valid o031Valid
    (by decide +kernel) (by decide +kernel)
  have step : inkR = fund EdenSix.book.bank o001 o031 (left 0 1) := by
    funext t
    fin_cases t <;> decide +kernel
  rw [step]
  exact ok

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ik03110L
#print axioms EdenTri.GridFee.ik03110R
