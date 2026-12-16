import RowJoin01
import WindowLink01
import CacheSecond16
import PriceData16

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch16_000_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 0 7 = true := by decide +kernel

private theorem batch16_000 : Covers01 16 matrixRows16 0 7 :=
  of_checked01 (d := 16) (start := 0) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_000_ok

private theorem batch16_007_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 7 7 = true := by decide +kernel

private theorem batch16_007 : Covers01 16 matrixRows16 7 14 :=
  of_checked01 (d := 16) (start := 7) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_007_ok

private theorem batch16_014_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 14 7 = true := by decide +kernel

private theorem batch16_014 : Covers01 16 matrixRows16 14 21 :=
  of_checked01 (d := 16) (start := 14) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_014_ok

private theorem batch16_021_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 21 7 = true := by decide +kernel

private theorem batch16_021 : Covers01 16 matrixRows16 21 28 :=
  of_checked01 (d := 16) (start := 21) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_021_ok

private theorem batch16_028_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 28 7 = true := by decide +kernel

private theorem batch16_028 : Covers01 16 matrixRows16 28 35 :=
  of_checked01 (d := 16) (start := 28) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_028_ok

private theorem batch16_035_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 35 7 = true := by decide +kernel

private theorem batch16_035 : Covers01 16 matrixRows16 35 42 :=
  of_checked01 (d := 16) (start := 35) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_035_ok

private theorem batch16_042_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 42 7 = true := by decide +kernel

private theorem batch16_042 : Covers01 16 matrixRows16 42 49 :=
  of_checked01 (d := 16) (start := 42) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_042_ok

theorem rows16_000 : Covers01 16 matrixRows16 0 49 :=
  (join01_rows (join01_rows batch16_000 (join01_rows batch16_007 batch16_014)) (join01_rows (join01_rows batch16_021 batch16_028) (join01_rows batch16_035 batch16_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows16_000
