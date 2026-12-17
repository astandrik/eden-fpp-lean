import LightBlock
import HourRows0
import RowJoin01
import WindowLink01
import CacheSecond00
import PriceData0

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch00_049_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 49 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_049 : Covers01 0 matrixRows0 49 56 :=
  of_checked01 (d := 0) (start := 49) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_049_ok

private theorem batch00_056_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 56 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_056 : Covers01 0 matrixRows0 56 63 :=
  of_checked01 (d := 0) (start := 56) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_056_ok

private theorem batch00_063_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 63 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_063 : Covers01 0 matrixRows0 63 70 :=
  of_checked01 (d := 0) (start := 63) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_063_ok

private theorem batch00_070_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 70 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_070 : Covers01 0 matrixRows0 70 77 :=
  of_checked01 (d := 0) (start := 70) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_070_ok

private theorem batch00_077_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 77 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_077 : Covers01 0 matrixRows0 77 84 :=
  of_checked01 (d := 0) (start := 77) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_077_ok

private theorem batch00_084_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 84 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_084 : Covers01 0 matrixRows0 84 91 :=
  of_checked01 (d := 0) (start := 84) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_084_ok

private theorem batch00_091_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 91 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_091 : Covers01 0 matrixRows0 91 98 :=
  of_checked01 (d := 0) (start := 91) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_091_ok

theorem rows00_049 : Covers01 0 matrixRows0 49 98 :=
  (join01_rows (join01_rows batch00_049 (join01_rows batch00_056 batch00_063)) (join01_rows (join01_rows batch00_070 batch00_077) (join01_rows batch00_084 batch00_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows00_049
