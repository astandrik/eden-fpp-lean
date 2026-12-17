import LightBlock
import HourRows3
import RowJoin01
import TailTarget01
import CacheSecond03
import PriceData3

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch03_350_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 350 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_350 : Covers01 3 matrixRows3 350 357 :=
  of_checked01 (d := 3) (start := 350) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_350_ok

private theorem batch03_357_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 357 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_357 : Covers01 3 matrixRows3 357 364 :=
  of_checked01 (d := 3) (start := 357) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_357_ok

private theorem batch03_364_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 364 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_364 : Covers01 3 matrixRows3 364 371 :=
  of_checked01 (d := 3) (start := 364) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_364_ok

private theorem batch03_371_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 371 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_371 : Covers01 3 matrixRows3 371 378 :=
  of_checked01 (d := 3) (start := 371) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_371_ok

private theorem batch03_378_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 378 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_378 : Covers01 3 matrixRows3 378 385 :=
  of_checked01 (d := 3) (start := 378) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_378_ok

private theorem batch03_385_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 385 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_385 : Covers01 3 matrixRows3 385 392 :=
  of_checked01 (d := 3) (start := 385) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_385_ok

private theorem batch03_392_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 392 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_392 : Covers01 3 matrixRows3 392 399 :=
  of_checked01 (d := 3) (start := 392) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_392_ok

private theorem batch03_399_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 399 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_399 : Covers01 3 matrixRows3 399 406 :=
  of_checked01 (d := 3) (start := 399) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_399_ok

private theorem batch03_406_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 406 2 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_406 : Covers01 3 matrixRows3 406 408 :=
  of_checked01 (d := 3) (start := 406) (n := 2) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_406_ok

theorem rows03_350 : Covers01 3 matrixRows3 350 408 :=
  (join01_rows (join01_rows (join01_rows batch03_350 batch03_357) (join01_rows batch03_364 batch03_371)) (join01_rows (join01_rows batch03_378 batch03_385) (join01_rows batch03_392 (join01_rows batch03_399 batch03_406))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows03_350
