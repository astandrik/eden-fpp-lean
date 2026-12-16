import RowJoin01
import WindowLink01
import CacheSecond04
import PriceData4

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch04_049_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 49 7 = true := by decide +kernel

private theorem batch04_049 : Covers01 4 matrixRows4 49 56 :=
  of_checked01 (d := 4) (start := 49) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_049_ok

private theorem batch04_056_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 56 7 = true := by decide +kernel

private theorem batch04_056 : Covers01 4 matrixRows4 56 63 :=
  of_checked01 (d := 4) (start := 56) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_056_ok

private theorem batch04_063_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 63 7 = true := by decide +kernel

private theorem batch04_063 : Covers01 4 matrixRows4 63 70 :=
  of_checked01 (d := 4) (start := 63) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_063_ok

private theorem batch04_070_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 70 7 = true := by decide +kernel

private theorem batch04_070 : Covers01 4 matrixRows4 70 77 :=
  of_checked01 (d := 4) (start := 70) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_070_ok

private theorem batch04_077_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 77 7 = true := by decide +kernel

private theorem batch04_077 : Covers01 4 matrixRows4 77 84 :=
  of_checked01 (d := 4) (start := 77) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_077_ok

private theorem batch04_084_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 84 7 = true := by decide +kernel

private theorem batch04_084 : Covers01 4 matrixRows4 84 91 :=
  of_checked01 (d := 4) (start := 84) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_084_ok

private theorem batch04_091_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 91 7 = true := by decide +kernel

private theorem batch04_091 : Covers01 4 matrixRows4 91 98 :=
  of_checked01 (d := 4) (start := 91) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_091_ok

theorem rows04_049 : Covers01 4 matrixRows4 49 98 :=
  (join01_rows (join01_rows batch04_049 (join01_rows batch04_056 batch04_063)) (join01_rows (join01_rows batch04_070 batch04_077) (join01_rows batch04_084 batch04_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows04_049
