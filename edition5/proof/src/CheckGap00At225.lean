import LightBlock
import HourRows0
import RowJoin01
import TailTarget01
import CacheSecond00
import PriceData0

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch00_225_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 225 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_225 : Covers01 0 matrixRows0 225 232 :=
  of_checked01 (d := 0) (start := 225) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_225_ok

private theorem batch00_232_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 232 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_232 : Covers01 0 matrixRows0 232 239 :=
  of_checked01 (d := 0) (start := 232) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_232_ok

private theorem batch00_239_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 239 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_239 : Covers01 0 matrixRows0 239 246 :=
  of_checked01 (d := 0) (start := 239) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_239_ok

private theorem batch00_246_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 246 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_246 : Covers01 0 matrixRows0 246 253 :=
  of_checked01 (d := 0) (start := 246) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_246_ok

private theorem batch00_253_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 253 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_253 : Covers01 0 matrixRows0 253 260 :=
  of_checked01 (d := 0) (start := 253) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_253_ok

private theorem batch00_260_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 260 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_260 : Covers01 0 matrixRows0 260 267 :=
  of_checked01 (d := 0) (start := 260) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_260_ok

private theorem batch00_267_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 267 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_267 : Covers01 0 matrixRows0 267 274 :=
  of_checked01 (d := 0) (start := 267) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_267_ok

private theorem batch00_274_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 274 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_274 : Covers01 0 matrixRows0 274 281 :=
  of_checked01 (d := 0) (start := 274) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_274_ok

private theorem batch00_281_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 281 2 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_281 : Covers01 0 matrixRows0 281 283 :=
  of_checked01 (d := 0) (start := 281) (n := 2) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_281_ok

theorem rows00_225 : Covers01 0 matrixRows0 225 283 :=
  (join01_rows (join01_rows (join01_rows batch00_225 batch00_232) (join01_rows batch00_239 batch00_246)) (join01_rows (join01_rows batch00_253 batch00_260) (join01_rows batch00_267 (join01_rows batch00_274 batch00_281))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows00_225
