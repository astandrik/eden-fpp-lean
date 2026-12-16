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


private theorem batch16_049_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 49 7 = true := by decide +kernel

private theorem batch16_049 : Covers01 16 matrixRows16 49 56 :=
  of_checked01 (d := 16) (start := 49) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_049_ok

private theorem batch16_056_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 56 7 = true := by decide +kernel

private theorem batch16_056 : Covers01 16 matrixRows16 56 63 :=
  of_checked01 (d := 16) (start := 56) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_056_ok

private theorem batch16_063_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 63 7 = true := by decide +kernel

private theorem batch16_063 : Covers01 16 matrixRows16 63 70 :=
  of_checked01 (d := 16) (start := 63) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_063_ok

private theorem batch16_070_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 70 7 = true := by decide +kernel

private theorem batch16_070 : Covers01 16 matrixRows16 70 77 :=
  of_checked01 (d := 16) (start := 70) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_070_ok

private theorem batch16_077_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 77 7 = true := by decide +kernel

private theorem batch16_077 : Covers01 16 matrixRows16 77 84 :=
  of_checked01 (d := 16) (start := 77) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_077_ok

private theorem batch16_084_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 84 7 = true := by decide +kernel

private theorem batch16_084 : Covers01 16 matrixRows16 84 91 :=
  of_checked01 (d := 16) (start := 84) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_084_ok

private theorem batch16_091_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 91 7 = true := by decide +kernel

private theorem batch16_091 : Covers01 16 matrixRows16 91 98 :=
  of_checked01 (d := 16) (start := 91) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_091_ok

theorem rows16_049 : Covers01 16 matrixRows16 49 98 :=
  (join01_rows (join01_rows batch16_049 (join01_rows batch16_056 batch16_063)) (join01_rows (join01_rows batch16_070 batch16_077) (join01_rows batch16_084 batch16_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows16_049
