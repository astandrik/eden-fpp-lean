import RowJoin01
import WindowLink01
import CacheSecond05
import PriceData5

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch05_209_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 209 4 = true := by decide +kernel

private theorem batch05_209 : Covers01 5 matrixRows5 209 213 :=
  of_checked01 (d := 5) (start := 209) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_209_ok

private theorem batch05_213_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 213 4 = true := by decide +kernel

private theorem batch05_213 : Covers01 5 matrixRows5 213 217 :=
  of_checked01 (d := 5) (start := 213) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_213_ok

private theorem batch05_217_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 217 4 = true := by decide +kernel

private theorem batch05_217 : Covers01 5 matrixRows5 217 221 :=
  of_checked01 (d := 5) (start := 217) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_217_ok

private theorem batch05_221_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 221 4 = true := by decide +kernel

private theorem batch05_221 : Covers01 5 matrixRows5 221 225 :=
  of_checked01 (d := 5) (start := 221) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_221_ok

private theorem batch05_225_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 225 4 = true := by decide +kernel

private theorem batch05_225 : Covers01 5 matrixRows5 225 229 :=
  of_checked01 (d := 5) (start := 225) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_225_ok

private theorem batch05_229_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 229 4 = true := by decide +kernel

private theorem batch05_229 : Covers01 5 matrixRows5 229 233 :=
  of_checked01 (d := 5) (start := 229) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_229_ok

private theorem batch05_233_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 233 4 = true := by decide +kernel

private theorem batch05_233 : Covers01 5 matrixRows5 233 237 :=
  of_checked01 (d := 5) (start := 233) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_233_ok

private theorem batch05_237_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 237 3 = true := by decide +kernel

private theorem batch05_237 : Covers01 5 matrixRows5 237 240 :=
  of_checked01 (d := 5) (start := 237) (n := 3) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_237_ok

theorem rows05_209 : Covers01 5 matrixRows5 209 240 :=
  (join01_rows (join01_rows (join01_rows batch05_209 batch05_213) (join01_rows batch05_217 batch05_221)) (join01_rows (join01_rows batch05_225 batch05_229) (join01_rows batch05_233 batch05_237)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows05_209
