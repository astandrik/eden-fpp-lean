import RowJoin01
import TailTarget01
import CacheSecond05
import PriceData5

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch05_356_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 356 7 = true := by decide +kernel

private theorem batch05_356 : Covers01 5 matrixRows5 356 363 :=
  of_checked01 (d := 5) (start := 356) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_356_ok

private theorem batch05_363_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 363 7 = true := by decide +kernel

private theorem batch05_363 : Covers01 5 matrixRows5 363 370 :=
  of_checked01 (d := 5) (start := 363) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_363_ok

private theorem batch05_370_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 370 7 = true := by decide +kernel

private theorem batch05_370 : Covers01 5 matrixRows5 370 377 :=
  of_checked01 (d := 5) (start := 370) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_370_ok

private theorem batch05_377_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 377 7 = true := by decide +kernel

private theorem batch05_377 : Covers01 5 matrixRows5 377 384 :=
  of_checked01 (d := 5) (start := 377) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_377_ok

private theorem batch05_384_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 384 7 = true := by decide +kernel

private theorem batch05_384 : Covers01 5 matrixRows5 384 391 :=
  of_checked01 (d := 5) (start := 384) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_384_ok

private theorem batch05_391_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 391 7 = true := by decide +kernel

private theorem batch05_391 : Covers01 5 matrixRows5 391 398 :=
  of_checked01 (d := 5) (start := 391) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_391_ok

private theorem batch05_398_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 398 7 = true := by decide +kernel

private theorem batch05_398 : Covers01 5 matrixRows5 398 405 :=
  of_checked01 (d := 5) (start := 398) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_398_ok

private theorem batch05_405_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 405 7 = true := by decide +kernel

private theorem batch05_405 : Covers01 5 matrixRows5 405 412 :=
  of_checked01 (d := 5) (start := 405) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_405_ok

private theorem batch05_412_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 412 2 = true := by decide +kernel

private theorem batch05_412 : Covers01 5 matrixRows5 412 414 :=
  of_checked01 (d := 5) (start := 412) (n := 2) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_412_ok

theorem rows05_356 : Covers01 5 matrixRows5 356 414 :=
  (join01_rows (join01_rows (join01_rows batch05_356 batch05_363) (join01_rows batch05_370 batch05_377)) (join01_rows (join01_rows batch05_384 batch05_391) (join01_rows batch05_398 (join01_rows batch05_405 batch05_412))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows05_356
