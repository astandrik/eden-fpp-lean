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


private theorem batch00_173_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 173 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_173 : Covers01 0 matrixRows0 173 177 :=
  of_checked01 (d := 0) (start := 173) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_173_ok

private theorem batch00_177_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 177 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_177 : Covers01 0 matrixRows0 177 181 :=
  of_checked01 (d := 0) (start := 177) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_177_ok

private theorem batch00_181_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 181 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_181 : Covers01 0 matrixRows0 181 185 :=
  of_checked01 (d := 0) (start := 181) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_181_ok

private theorem batch00_185_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 185 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_185 : Covers01 0 matrixRows0 185 189 :=
  of_checked01 (d := 0) (start := 185) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_185_ok

private theorem batch00_189_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 189 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_189 : Covers01 0 matrixRows0 189 193 :=
  of_checked01 (d := 0) (start := 189) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_189_ok

private theorem batch00_193_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 193 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_193 : Covers01 0 matrixRows0 193 197 :=
  of_checked01 (d := 0) (start := 193) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_193_ok

private theorem batch00_197_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 197 2 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_197 : Covers01 0 matrixRows0 197 199 :=
  of_checked01 (d := 0) (start := 197) (n := 2) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_197_ok

theorem rows00_173 : Covers01 0 matrixRows0 173 199 :=
  (join01_rows (join01_rows batch00_173 (join01_rows batch00_177 batch00_181)) (join01_rows (join01_rows batch00_185 batch00_189) (join01_rows batch00_193 batch00_197)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows00_173
