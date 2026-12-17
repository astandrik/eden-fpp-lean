import LightBlock
import HourRows3
import RowJoin01
import WindowLink01
import CacheSecond03
import PriceData3

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch03_049_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 49 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_049 : Covers01 3 matrixRows3 49 56 :=
  of_checked01 (d := 3) (start := 49) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_049_ok

private theorem batch03_056_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 56 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_056 : Covers01 3 matrixRows3 56 63 :=
  of_checked01 (d := 3) (start := 56) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_056_ok

private theorem batch03_063_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 63 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_063 : Covers01 3 matrixRows3 63 70 :=
  of_checked01 (d := 3) (start := 63) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_063_ok

private theorem batch03_070_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 70 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_070 : Covers01 3 matrixRows3 70 77 :=
  of_checked01 (d := 3) (start := 70) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_070_ok

private theorem batch03_077_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 77 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_077 : Covers01 3 matrixRows3 77 84 :=
  of_checked01 (d := 3) (start := 77) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_077_ok

private theorem batch03_084_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 84 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_084 : Covers01 3 matrixRows3 84 91 :=
  of_checked01 (d := 3) (start := 84) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_084_ok

private theorem batch03_091_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 91 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_091 : Covers01 3 matrixRows3 91 98 :=
  of_checked01 (d := 3) (start := 91) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_091_ok

theorem rows03_049 : Covers01 3 matrixRows3 49 98 :=
  (join01_rows (join01_rows batch03_049 (join01_rows batch03_056 batch03_063)) (join01_rows (join01_rows batch03_070 batch03_077) (join01_rows batch03_084 batch03_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows03_049
