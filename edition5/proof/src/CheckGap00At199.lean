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


private theorem batch00_199_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 199 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_199 : Covers01 0 matrixRows0 199 203 :=
  of_checked01 (d := 0) (start := 199) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_199_ok

private theorem batch00_203_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 203 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_203 : Covers01 0 matrixRows0 203 207 :=
  of_checked01 (d := 0) (start := 203) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_203_ok

private theorem batch00_207_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 207 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_207 : Covers01 0 matrixRows0 207 211 :=
  of_checked01 (d := 0) (start := 207) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_207_ok

private theorem batch00_211_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 211 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_211 : Covers01 0 matrixRows0 211 215 :=
  of_checked01 (d := 0) (start := 211) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_211_ok

private theorem batch00_215_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 215 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_215 : Covers01 0 matrixRows0 215 219 :=
  of_checked01 (d := 0) (start := 215) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_215_ok

private theorem batch00_219_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 219 4 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_219 : Covers01 0 matrixRows0 219 223 :=
  of_checked01 (d := 0) (start := 219) (n := 4) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_219_ok

private theorem batch00_223_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 223 2 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_223 : Covers01 0 matrixRows0 223 225 :=
  of_checked01 (d := 0) (start := 223) (n := 2) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_223_ok

theorem rows00_199 : Covers01 0 matrixRows0 199 225 :=
  (join01_rows (join01_rows batch00_199 (join01_rows batch00_203 batch00_207)) (join01_rows (join01_rows batch00_211 batch00_215) (join01_rows batch00_219 batch00_223)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows00_199
