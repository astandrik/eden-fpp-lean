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


private theorem batch05_000_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 0 7 = true := by decide +kernel

private theorem batch05_000 : Covers01 5 matrixRows5 0 7 :=
  of_checked01 (d := 5) (start := 0) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_000_ok

private theorem batch05_007_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 7 7 = true := by decide +kernel

private theorem batch05_007 : Covers01 5 matrixRows5 7 14 :=
  of_checked01 (d := 5) (start := 7) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_007_ok

private theorem batch05_014_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 14 7 = true := by decide +kernel

private theorem batch05_014 : Covers01 5 matrixRows5 14 21 :=
  of_checked01 (d := 5) (start := 14) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_014_ok

private theorem batch05_021_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 21 7 = true := by decide +kernel

private theorem batch05_021 : Covers01 5 matrixRows5 21 28 :=
  of_checked01 (d := 5) (start := 21) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_021_ok

private theorem batch05_028_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 28 7 = true := by decide +kernel

private theorem batch05_028 : Covers01 5 matrixRows5 28 35 :=
  of_checked01 (d := 5) (start := 28) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_028_ok

private theorem batch05_035_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 35 7 = true := by decide +kernel

private theorem batch05_035 : Covers01 5 matrixRows5 35 42 :=
  of_checked01 (d := 5) (start := 35) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_035_ok

private theorem batch05_042_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 42 7 = true := by decide +kernel

private theorem batch05_042 : Covers01 5 matrixRows5 42 49 :=
  of_checked01 (d := 5) (start := 42) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_042_ok

theorem rows05_000 : Covers01 5 matrixRows5 0 49 :=
  (join01_rows (join01_rows batch05_000 (join01_rows batch05_007 batch05_014)) (join01_rows (join01_rows batch05_021 batch05_028) (join01_rows batch05_035 batch05_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows05_000
