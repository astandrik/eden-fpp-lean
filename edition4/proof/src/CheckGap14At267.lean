import RowJoin01
import TailTarget01
import CacheSecond14
import PriceData14

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch14_267_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 267 7 = true := by decide +kernel

private theorem batch14_267 : Covers01 14 matrixRows14 267 274 :=
  of_checked01 (d := 14) (start := 267) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_267_ok

private theorem batch14_274_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 274 7 = true := by decide +kernel

private theorem batch14_274 : Covers01 14 matrixRows14 274 281 :=
  of_checked01 (d := 14) (start := 274) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_274_ok

private theorem batch14_281_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 281 7 = true := by decide +kernel

private theorem batch14_281 : Covers01 14 matrixRows14 281 288 :=
  of_checked01 (d := 14) (start := 281) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_281_ok

private theorem batch14_288_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 288 7 = true := by decide +kernel

private theorem batch14_288 : Covers01 14 matrixRows14 288 295 :=
  of_checked01 (d := 14) (start := 288) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_288_ok

private theorem batch14_295_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 295 7 = true := by decide +kernel

private theorem batch14_295 : Covers01 14 matrixRows14 295 302 :=
  of_checked01 (d := 14) (start := 295) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_295_ok

private theorem batch14_302_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 302 7 = true := by decide +kernel

private theorem batch14_302 : Covers01 14 matrixRows14 302 309 :=
  of_checked01 (d := 14) (start := 302) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_302_ok

private theorem batch14_309_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 309 7 = true := by decide +kernel

private theorem batch14_309 : Covers01 14 matrixRows14 309 316 :=
  of_checked01 (d := 14) (start := 309) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_309_ok

private theorem batch14_316_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 316 7 = true := by decide +kernel

private theorem batch14_316 : Covers01 14 matrixRows14 316 323 :=
  of_checked01 (d := 14) (start := 316) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_316_ok

private theorem batch14_323_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 323 2 = true := by decide +kernel

private theorem batch14_323 : Covers01 14 matrixRows14 323 325 :=
  of_checked01 (d := 14) (start := 323) (n := 2) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_323_ok

theorem rows14_267 : Covers01 14 matrixRows14 267 325 :=
  (join01_rows (join01_rows (join01_rows batch14_267 batch14_274) (join01_rows batch14_281 batch14_288)) (join01_rows (join01_rows batch14_295 batch14_302) (join01_rows batch14_309 (join01_rows batch14_316 batch14_323))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows14_267
