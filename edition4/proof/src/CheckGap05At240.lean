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


private theorem batch05_240_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 240 7 = true := by decide +kernel

private theorem batch05_240 : Covers01 5 matrixRows5 240 247 :=
  of_checked01 (d := 5) (start := 240) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_240_ok

private theorem batch05_247_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 247 7 = true := by decide +kernel

private theorem batch05_247 : Covers01 5 matrixRows5 247 254 :=
  of_checked01 (d := 5) (start := 247) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_247_ok

private theorem batch05_254_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 254 7 = true := by decide +kernel

private theorem batch05_254 : Covers01 5 matrixRows5 254 261 :=
  of_checked01 (d := 5) (start := 254) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_254_ok

private theorem batch05_261_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 261 7 = true := by decide +kernel

private theorem batch05_261 : Covers01 5 matrixRows5 261 268 :=
  of_checked01 (d := 5) (start := 261) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_261_ok

private theorem batch05_268_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 268 7 = true := by decide +kernel

private theorem batch05_268 : Covers01 5 matrixRows5 268 275 :=
  of_checked01 (d := 5) (start := 268) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_268_ok

private theorem batch05_275_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 275 7 = true := by decide +kernel

private theorem batch05_275 : Covers01 5 matrixRows5 275 282 :=
  of_checked01 (d := 5) (start := 275) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_275_ok

private theorem batch05_282_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 282 7 = true := by decide +kernel

private theorem batch05_282 : Covers01 5 matrixRows5 282 289 :=
  of_checked01 (d := 5) (start := 282) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_282_ok

private theorem batch05_289_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 289 7 = true := by decide +kernel

private theorem batch05_289 : Covers01 5 matrixRows5 289 296 :=
  of_checked01 (d := 5) (start := 289) (n := 7) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_289_ok

private theorem batch05_296_ok :
    blockCheck01 matrixRows5 (tailTarget 5 secondTable05) 296 2 = true := by decide +kernel

private theorem batch05_296 : Covers01 5 matrixRows5 296 298 :=
  of_checked01 (d := 5) (start := 296) (n := 2) (tailTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_296_ok

theorem rows05_240 : Covers01 5 matrixRows5 240 298 :=
  (join01_rows (join01_rows (join01_rows batch05_240 batch05_247) (join01_rows batch05_254 batch05_261)) (join01_rows (join01_rows batch05_268 batch05_275) (join01_rows batch05_282 (join01_rows batch05_289 batch05_296))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows05_240
