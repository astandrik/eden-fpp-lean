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


private theorem batch05_298_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 298 7 = true := by decide +kernel

private theorem batch05_298 : Covers01 5 matrixRows5 298 305 :=
  of_checked01 (d := 5) (start := 298) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_298_ok

private theorem batch05_305_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 305 7 = true := by decide +kernel

private theorem batch05_305 : Covers01 5 matrixRows5 305 312 :=
  of_checked01 (d := 5) (start := 305) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_305_ok

private theorem batch05_312_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 312 7 = true := by decide +kernel

private theorem batch05_312 : Covers01 5 matrixRows5 312 319 :=
  of_checked01 (d := 5) (start := 312) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_312_ok

private theorem batch05_319_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 319 7 = true := by decide +kernel

private theorem batch05_319 : Covers01 5 matrixRows5 319 326 :=
  of_checked01 (d := 5) (start := 319) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_319_ok

private theorem batch05_326_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 326 7 = true := by decide +kernel

private theorem batch05_326 : Covers01 5 matrixRows5 326 333 :=
  of_checked01 (d := 5) (start := 326) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_326_ok

private theorem batch05_333_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 333 7 = true := by decide +kernel

private theorem batch05_333 : Covers01 5 matrixRows5 333 340 :=
  of_checked01 (d := 5) (start := 333) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_333_ok

private theorem batch05_340_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 340 7 = true := by decide +kernel

private theorem batch05_340 : Covers01 5 matrixRows5 340 347 :=
  of_checked01 (d := 5) (start := 340) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_340_ok

private theorem batch05_347_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 347 7 = true := by decide +kernel

private theorem batch05_347 : Covers01 5 matrixRows5 347 354 :=
  of_checked01 (d := 5) (start := 347) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_347_ok

private theorem batch05_354_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 354 2 = true := by decide +kernel

private theorem batch05_354 : Covers01 5 matrixRows5 354 356 :=
  of_checked01 (d := 5) (start := 354) (n := 2) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_354_ok

theorem rows05_298 : Covers01 5 matrixRows5 298 356 :=
  (join01_rows (join01_rows (join01_rows batch05_298 batch05_305) (join01_rows batch05_312 batch05_319)) (join01_rows (join01_rows batch05_326 batch05_333) (join01_rows batch05_340 (join01_rows batch05_347 batch05_354))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows05_298
