import RowJoin01
import TailTarget01
import CacheSecond15
import PriceData15

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch15_328_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 328 7 = true := by decide +kernel

private theorem batch15_328 : Covers01 15 matrixRows15 328 335 :=
  of_checked01 (d := 15) (start := 328) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_328_ok

private theorem batch15_335_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 335 7 = true := by decide +kernel

private theorem batch15_335 : Covers01 15 matrixRows15 335 342 :=
  of_checked01 (d := 15) (start := 335) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_335_ok

private theorem batch15_342_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 342 7 = true := by decide +kernel

private theorem batch15_342 : Covers01 15 matrixRows15 342 349 :=
  of_checked01 (d := 15) (start := 342) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_342_ok

private theorem batch15_349_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 349 7 = true := by decide +kernel

private theorem batch15_349 : Covers01 15 matrixRows15 349 356 :=
  of_checked01 (d := 15) (start := 349) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_349_ok

private theorem batch15_356_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 356 7 = true := by decide +kernel

private theorem batch15_356 : Covers01 15 matrixRows15 356 363 :=
  of_checked01 (d := 15) (start := 356) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_356_ok

private theorem batch15_363_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 363 7 = true := by decide +kernel

private theorem batch15_363 : Covers01 15 matrixRows15 363 370 :=
  of_checked01 (d := 15) (start := 363) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_363_ok

private theorem batch15_370_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 370 7 = true := by decide +kernel

private theorem batch15_370 : Covers01 15 matrixRows15 370 377 :=
  of_checked01 (d := 15) (start := 370) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_370_ok

private theorem batch15_377_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 377 7 = true := by decide +kernel

private theorem batch15_377 : Covers01 15 matrixRows15 377 384 :=
  of_checked01 (d := 15) (start := 377) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_377_ok

private theorem batch15_384_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 384 2 = true := by decide +kernel

private theorem batch15_384 : Covers01 15 matrixRows15 384 386 :=
  of_checked01 (d := 15) (start := 384) (n := 2) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_384_ok

theorem rows15_328 : Covers01 15 matrixRows15 328 386 :=
  (join01_rows (join01_rows (join01_rows batch15_328 batch15_335) (join01_rows batch15_342 batch15_349)) (join01_rows (join01_rows batch15_356 batch15_363) (join01_rows batch15_370 (join01_rows batch15_377 batch15_384))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows15_328
