import RowJoin01
import TailTarget01
import CacheSecond13
import PriceData13

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch13_322_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 322 7 = true := by decide +kernel

private theorem batch13_322 : Covers01 13 matrixRows13 322 329 :=
  of_checked01 (d := 13) (start := 322) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_322_ok

private theorem batch13_329_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 329 7 = true := by decide +kernel

private theorem batch13_329 : Covers01 13 matrixRows13 329 336 :=
  of_checked01 (d := 13) (start := 329) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_329_ok

private theorem batch13_336_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 336 7 = true := by decide +kernel

private theorem batch13_336 : Covers01 13 matrixRows13 336 343 :=
  of_checked01 (d := 13) (start := 336) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_336_ok

private theorem batch13_343_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 343 7 = true := by decide +kernel

private theorem batch13_343 : Covers01 13 matrixRows13 343 350 :=
  of_checked01 (d := 13) (start := 343) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_343_ok

private theorem batch13_350_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 350 7 = true := by decide +kernel

private theorem batch13_350 : Covers01 13 matrixRows13 350 357 :=
  of_checked01 (d := 13) (start := 350) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_350_ok

private theorem batch13_357_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 357 7 = true := by decide +kernel

private theorem batch13_357 : Covers01 13 matrixRows13 357 364 :=
  of_checked01 (d := 13) (start := 357) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_357_ok

private theorem batch13_364_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 364 7 = true := by decide +kernel

private theorem batch13_364 : Covers01 13 matrixRows13 364 371 :=
  of_checked01 (d := 13) (start := 364) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_364_ok

private theorem batch13_371_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 371 7 = true := by decide +kernel

private theorem batch13_371 : Covers01 13 matrixRows13 371 378 :=
  of_checked01 (d := 13) (start := 371) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_371_ok

private theorem batch13_378_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 378 2 = true := by decide +kernel

private theorem batch13_378 : Covers01 13 matrixRows13 378 380 :=
  of_checked01 (d := 13) (start := 378) (n := 2) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_378_ok

theorem rows13_322 : Covers01 13 matrixRows13 322 380 :=
  (join01_rows (join01_rows (join01_rows batch13_322 batch13_329) (join01_rows batch13_336 batch13_343)) (join01_rows (join01_rows batch13_350 batch13_357) (join01_rows batch13_364 (join01_rows batch13_371 batch13_378))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows13_322
