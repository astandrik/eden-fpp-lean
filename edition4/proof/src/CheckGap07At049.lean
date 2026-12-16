import RowJoin01
import WindowLink01
import CacheSecond07
import PriceData7

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch07_049_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 49 7 = true := by decide +kernel

private theorem batch07_049 : Covers01 7 matrixRows7 49 56 :=
  of_checked01 (d := 7) (start := 49) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_049_ok

private theorem batch07_056_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 56 7 = true := by decide +kernel

private theorem batch07_056 : Covers01 7 matrixRows7 56 63 :=
  of_checked01 (d := 7) (start := 56) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_056_ok

private theorem batch07_063_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 63 7 = true := by decide +kernel

private theorem batch07_063 : Covers01 7 matrixRows7 63 70 :=
  of_checked01 (d := 7) (start := 63) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_063_ok

private theorem batch07_070_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 70 7 = true := by decide +kernel

private theorem batch07_070 : Covers01 7 matrixRows7 70 77 :=
  of_checked01 (d := 7) (start := 70) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_070_ok

private theorem batch07_077_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 77 7 = true := by decide +kernel

private theorem batch07_077 : Covers01 7 matrixRows7 77 84 :=
  of_checked01 (d := 7) (start := 77) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_077_ok

private theorem batch07_084_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 84 7 = true := by decide +kernel

private theorem batch07_084 : Covers01 7 matrixRows7 84 91 :=
  of_checked01 (d := 7) (start := 84) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_084_ok

private theorem batch07_091_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 91 7 = true := by decide +kernel

private theorem batch07_091 : Covers01 7 matrixRows7 91 98 :=
  of_checked01 (d := 7) (start := 91) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_091_ok

theorem rows07_049 : Covers01 7 matrixRows7 49 98 :=
  (join01_rows (join01_rows batch07_049 (join01_rows batch07_056 batch07_063)) (join01_rows (join01_rows batch07_070 batch07_077) (join01_rows batch07_084 batch07_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows07_049
