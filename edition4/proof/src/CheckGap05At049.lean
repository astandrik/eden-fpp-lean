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


private theorem batch05_049_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 49 7 = true := by decide +kernel

private theorem batch05_049 : Covers01 5 matrixRows5 49 56 :=
  of_checked01 (d := 5) (start := 49) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_049_ok

private theorem batch05_056_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 56 7 = true := by decide +kernel

private theorem batch05_056 : Covers01 5 matrixRows5 56 63 :=
  of_checked01 (d := 5) (start := 56) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_056_ok

private theorem batch05_063_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 63 7 = true := by decide +kernel

private theorem batch05_063 : Covers01 5 matrixRows5 63 70 :=
  of_checked01 (d := 5) (start := 63) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_063_ok

private theorem batch05_070_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 70 7 = true := by decide +kernel

private theorem batch05_070 : Covers01 5 matrixRows5 70 77 :=
  of_checked01 (d := 5) (start := 70) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_070_ok

private theorem batch05_077_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 77 7 = true := by decide +kernel

private theorem batch05_077 : Covers01 5 matrixRows5 77 84 :=
  of_checked01 (d := 5) (start := 77) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_077_ok

private theorem batch05_084_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 84 7 = true := by decide +kernel

private theorem batch05_084 : Covers01 5 matrixRows5 84 91 :=
  of_checked01 (d := 5) (start := 84) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_084_ok

private theorem batch05_091_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 91 7 = true := by decide +kernel

private theorem batch05_091 : Covers01 5 matrixRows5 91 98 :=
  of_checked01 (d := 5) (start := 91) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_091_ok

theorem rows05_049 : Covers01 5 matrixRows5 49 98 :=
  (join01_rows (join01_rows batch05_049 (join01_rows batch05_056 batch05_063)) (join01_rows (join01_rows batch05_070 batch05_077) (join01_rows batch05_084 batch05_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows05_049
