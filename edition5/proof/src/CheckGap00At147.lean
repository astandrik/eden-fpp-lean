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


private theorem batch00_147_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 147 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_147 : Covers01 0 matrixRows0 147 151 :=
  of_checked01 (d := 0) (start := 147) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_147_ok

private theorem batch00_151_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 151 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_151 : Covers01 0 matrixRows0 151 155 :=
  of_checked01 (d := 0) (start := 151) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_151_ok

private theorem batch00_155_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 155 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_155 : Covers01 0 matrixRows0 155 159 :=
  of_checked01 (d := 0) (start := 155) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_155_ok

private theorem batch00_159_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 159 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_159 : Covers01 0 matrixRows0 159 163 :=
  of_checked01 (d := 0) (start := 159) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_159_ok

private theorem batch00_163_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 163 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_163 : Covers01 0 matrixRows0 163 167 :=
  of_checked01 (d := 0) (start := 163) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_163_ok

private theorem batch00_167_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 167 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_167 : Covers01 0 matrixRows0 167 171 :=
  of_checked01 (d := 0) (start := 167) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_167_ok

private theorem batch00_171_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 171 2 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_171 : Covers01 0 matrixRows0 171 173 :=
  of_checked01 (d := 0) (start := 171) (n := 2) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_171_ok

theorem rows00_147 : Covers01 0 matrixRows0 147 173 :=
  (join01_rows (join01_rows batch00_147 (join01_rows batch00_151 batch00_155)) (join01_rows (join01_rows batch00_159 batch00_163) (join01_rows batch00_167 batch00_171)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows00_147
