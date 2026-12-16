import RowJoin01
import TailTarget01
import CacheSecond08
import PriceData8

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch08_365_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 365 7 = true := by decide +kernel

private theorem batch08_365 : Covers01 8 matrixRows8 365 372 :=
  of_checked01 (d := 8) (start := 365) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_365_ok

private theorem batch08_372_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 372 7 = true := by decide +kernel

private theorem batch08_372 : Covers01 8 matrixRows8 372 379 :=
  of_checked01 (d := 8) (start := 372) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_372_ok

private theorem batch08_379_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 379 7 = true := by decide +kernel

private theorem batch08_379 : Covers01 8 matrixRows8 379 386 :=
  of_checked01 (d := 8) (start := 379) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_379_ok

private theorem batch08_386_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 386 7 = true := by decide +kernel

private theorem batch08_386 : Covers01 8 matrixRows8 386 393 :=
  of_checked01 (d := 8) (start := 386) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_386_ok

private theorem batch08_393_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 393 7 = true := by decide +kernel

private theorem batch08_393 : Covers01 8 matrixRows8 393 400 :=
  of_checked01 (d := 8) (start := 393) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_393_ok

private theorem batch08_400_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 400 7 = true := by decide +kernel

private theorem batch08_400 : Covers01 8 matrixRows8 400 407 :=
  of_checked01 (d := 8) (start := 400) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_400_ok

private theorem batch08_407_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 407 7 = true := by decide +kernel

private theorem batch08_407 : Covers01 8 matrixRows8 407 414 :=
  of_checked01 (d := 8) (start := 407) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_407_ok

private theorem batch08_414_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 414 7 = true := by decide +kernel

private theorem batch08_414 : Covers01 8 matrixRows8 414 421 :=
  of_checked01 (d := 8) (start := 414) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_414_ok

private theorem batch08_421_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 421 2 = true := by decide +kernel

private theorem batch08_421 : Covers01 8 matrixRows8 421 423 :=
  of_checked01 (d := 8) (start := 421) (n := 2) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_421_ok

theorem rows08_365 : Covers01 8 matrixRows8 365 423 :=
  (join01_rows (join01_rows (join01_rows batch08_365 batch08_372) (join01_rows batch08_379 batch08_386)) (join01_rows (join01_rows batch08_393 batch08_400) (join01_rows batch08_407 (join01_rows batch08_414 batch08_421))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows08_365
