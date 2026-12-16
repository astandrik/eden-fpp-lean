import RowJoin01
import WindowLink01
import CacheSecond09
import PriceData9

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch09_049_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 49 7 = true := by decide +kernel

private theorem batch09_049 : Covers01 9 matrixRows9 49 56 :=
  of_checked01 (d := 9) (start := 49) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_049_ok

private theorem batch09_056_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 56 7 = true := by decide +kernel

private theorem batch09_056 : Covers01 9 matrixRows9 56 63 :=
  of_checked01 (d := 9) (start := 56) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_056_ok

private theorem batch09_063_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 63 7 = true := by decide +kernel

private theorem batch09_063 : Covers01 9 matrixRows9 63 70 :=
  of_checked01 (d := 9) (start := 63) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_063_ok

private theorem batch09_070_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 70 7 = true := by decide +kernel

private theorem batch09_070 : Covers01 9 matrixRows9 70 77 :=
  of_checked01 (d := 9) (start := 70) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_070_ok

private theorem batch09_077_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 77 7 = true := by decide +kernel

private theorem batch09_077 : Covers01 9 matrixRows9 77 84 :=
  of_checked01 (d := 9) (start := 77) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_077_ok

private theorem batch09_084_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 84 7 = true := by decide +kernel

private theorem batch09_084 : Covers01 9 matrixRows9 84 91 :=
  of_checked01 (d := 9) (start := 84) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_084_ok

private theorem batch09_091_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 91 7 = true := by decide +kernel

private theorem batch09_091 : Covers01 9 matrixRows9 91 98 :=
  of_checked01 (d := 9) (start := 91) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_091_ok

theorem rows09_049 : Covers01 9 matrixRows9 49 98 :=
  (join01_rows (join01_rows batch09_049 (join01_rows batch09_056 batch09_063)) (join01_rows (join01_rows batch09_070 batch09_077) (join01_rows batch09_084 batch09_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows09_049
