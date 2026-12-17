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


private theorem batch00_000_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 0 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_000 : Covers01 0 matrixRows0 0 7 :=
  of_checked01 (d := 0) (start := 0) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_000_ok

private theorem batch00_007_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 7 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_007 : Covers01 0 matrixRows0 7 14 :=
  of_checked01 (d := 0) (start := 7) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_007_ok

private theorem batch00_014_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 14 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_014 : Covers01 0 matrixRows0 14 21 :=
  of_checked01 (d := 0) (start := 14) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_014_ok

private theorem batch00_021_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 21 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_021 : Covers01 0 matrixRows0 21 28 :=
  of_checked01 (d := 0) (start := 21) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_021_ok

private theorem batch00_028_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 28 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_028 : Covers01 0 matrixRows0 28 35 :=
  of_checked01 (d := 0) (start := 28) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_028_ok

private theorem batch00_035_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 35 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_035 : Covers01 0 matrixRows0 35 42 :=
  of_checked01 (d := 0) (start := 35) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_035_ok

private theorem batch00_042_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 42 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_042 : Covers01 0 matrixRows0 42 49 :=
  of_checked01 (d := 0) (start := 42) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_042_ok

theorem rows00_000 : Covers01 0 matrixRows0 0 49 :=
  (join01_rows (join01_rows batch00_000 (join01_rows batch00_007 batch00_014)) (join01_rows (join01_rows batch00_021 batch00_028) (join01_rows batch00_035 batch00_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows00_000
