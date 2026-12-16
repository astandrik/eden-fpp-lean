import RowJoin01
import TailTarget01
import CacheSecond07
import PriceData7

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch07_246_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 246 7 = true := by decide +kernel

private theorem batch07_246 : Covers01 7 matrixRows7 246 253 :=
  of_checked01 (d := 7) (start := 246) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_246_ok

private theorem batch07_253_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 253 7 = true := by decide +kernel

private theorem batch07_253 : Covers01 7 matrixRows7 253 260 :=
  of_checked01 (d := 7) (start := 253) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_253_ok

private theorem batch07_260_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 260 7 = true := by decide +kernel

private theorem batch07_260 : Covers01 7 matrixRows7 260 267 :=
  of_checked01 (d := 7) (start := 260) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_260_ok

private theorem batch07_267_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 267 7 = true := by decide +kernel

private theorem batch07_267 : Covers01 7 matrixRows7 267 274 :=
  of_checked01 (d := 7) (start := 267) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_267_ok

private theorem batch07_274_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 274 7 = true := by decide +kernel

private theorem batch07_274 : Covers01 7 matrixRows7 274 281 :=
  of_checked01 (d := 7) (start := 274) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_274_ok

private theorem batch07_281_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 281 7 = true := by decide +kernel

private theorem batch07_281 : Covers01 7 matrixRows7 281 288 :=
  of_checked01 (d := 7) (start := 281) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_281_ok

private theorem batch07_288_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 288 7 = true := by decide +kernel

private theorem batch07_288 : Covers01 7 matrixRows7 288 295 :=
  of_checked01 (d := 7) (start := 288) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_288_ok

private theorem batch07_295_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 295 7 = true := by decide +kernel

private theorem batch07_295 : Covers01 7 matrixRows7 295 302 :=
  of_checked01 (d := 7) (start := 295) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_295_ok

private theorem batch07_302_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 302 2 = true := by decide +kernel

private theorem batch07_302 : Covers01 7 matrixRows7 302 304 :=
  of_checked01 (d := 7) (start := 302) (n := 2) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_302_ok

theorem rows07_246 : Covers01 7 matrixRows7 246 304 :=
  (join01_rows (join01_rows (join01_rows batch07_246 batch07_253) (join01_rows batch07_260 batch07_267)) (join01_rows (join01_rows batch07_274 batch07_281) (join01_rows batch07_288 (join01_rows batch07_295 batch07_302))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows07_246
