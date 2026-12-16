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


private theorem batch15_386_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 386 7 = true := by decide +kernel

private theorem batch15_386 : Covers01 15 matrixRows15 386 393 :=
  of_checked01 (d := 15) (start := 386) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_386_ok

private theorem batch15_393_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 393 7 = true := by decide +kernel

private theorem batch15_393 : Covers01 15 matrixRows15 393 400 :=
  of_checked01 (d := 15) (start := 393) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_393_ok

private theorem batch15_400_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 400 7 = true := by decide +kernel

private theorem batch15_400 : Covers01 15 matrixRows15 400 407 :=
  of_checked01 (d := 15) (start := 400) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_400_ok

private theorem batch15_407_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 407 7 = true := by decide +kernel

private theorem batch15_407 : Covers01 15 matrixRows15 407 414 :=
  of_checked01 (d := 15) (start := 407) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_407_ok

private theorem batch15_414_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 414 7 = true := by decide +kernel

private theorem batch15_414 : Covers01 15 matrixRows15 414 421 :=
  of_checked01 (d := 15) (start := 414) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_414_ok

private theorem batch15_421_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 421 7 = true := by decide +kernel

private theorem batch15_421 : Covers01 15 matrixRows15 421 428 :=
  of_checked01 (d := 15) (start := 421) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_421_ok

private theorem batch15_428_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 428 7 = true := by decide +kernel

private theorem batch15_428 : Covers01 15 matrixRows15 428 435 :=
  of_checked01 (d := 15) (start := 428) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_428_ok

private theorem batch15_435_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 435 7 = true := by decide +kernel

private theorem batch15_435 : Covers01 15 matrixRows15 435 442 :=
  of_checked01 (d := 15) (start := 435) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_435_ok

private theorem batch15_442_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 442 2 = true := by decide +kernel

private theorem batch15_442 : Covers01 15 matrixRows15 442 444 :=
  of_checked01 (d := 15) (start := 442) (n := 2) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_442_ok

theorem rows15_386 : Covers01 15 matrixRows15 386 444 :=
  (join01_rows (join01_rows (join01_rows batch15_386 batch15_393) (join01_rows batch15_400 batch15_407)) (join01_rows (join01_rows batch15_414 batch15_421) (join01_rows batch15_428 (join01_rows batch15_435 batch15_442))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows15_386
