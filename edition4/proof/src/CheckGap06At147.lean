import RowJoin01
import WindowLink01
import CacheSecond06
import PriceData6

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch06_147_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 147 4 = true := by decide +kernel

private theorem batch06_147 : Covers01 6 matrixRows6 147 151 :=
  of_checked01 (d := 6) (start := 147) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_147_ok

private theorem batch06_151_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 151 4 = true := by decide +kernel

private theorem batch06_151 : Covers01 6 matrixRows6 151 155 :=
  of_checked01 (d := 6) (start := 151) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_151_ok

private theorem batch06_155_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 155 4 = true := by decide +kernel

private theorem batch06_155 : Covers01 6 matrixRows6 155 159 :=
  of_checked01 (d := 6) (start := 155) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_155_ok

private theorem batch06_159_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 159 4 = true := by decide +kernel

private theorem batch06_159 : Covers01 6 matrixRows6 159 163 :=
  of_checked01 (d := 6) (start := 159) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_159_ok

private theorem batch06_163_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 163 4 = true := by decide +kernel

private theorem batch06_163 : Covers01 6 matrixRows6 163 167 :=
  of_checked01 (d := 6) (start := 163) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_163_ok

private theorem batch06_167_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 167 4 = true := by decide +kernel

private theorem batch06_167 : Covers01 6 matrixRows6 167 171 :=
  of_checked01 (d := 6) (start := 167) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_167_ok

private theorem batch06_171_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 171 4 = true := by decide +kernel

private theorem batch06_171 : Covers01 6 matrixRows6 171 175 :=
  of_checked01 (d := 6) (start := 171) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_171_ok

private theorem batch06_175_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 175 4 = true := by decide +kernel

private theorem batch06_175 : Covers01 6 matrixRows6 175 179 :=
  of_checked01 (d := 6) (start := 175) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_175_ok

theorem rows06_147 : Covers01 6 matrixRows6 147 179 :=
  (join01_rows (join01_rows (join01_rows batch06_147 batch06_151) (join01_rows batch06_155 batch06_159)) (join01_rows (join01_rows batch06_163 batch06_167) (join01_rows batch06_171 batch06_175)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows06_147
