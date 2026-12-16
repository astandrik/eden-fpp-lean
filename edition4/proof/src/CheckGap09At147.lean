import RowJoin01
import WindowLink01
import CacheSecond09
import PriceData9

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch09_147_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 147 4 = true := by decide +kernel

private theorem batch09_147 : Covers01 9 matrixRows9 147 151 :=
  of_checked01 (d := 9) (start := 147) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_147_ok

private theorem batch09_151_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 151 4 = true := by decide +kernel

private theorem batch09_151 : Covers01 9 matrixRows9 151 155 :=
  of_checked01 (d := 9) (start := 151) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_151_ok

private theorem batch09_155_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 155 4 = true := by decide +kernel

private theorem batch09_155 : Covers01 9 matrixRows9 155 159 :=
  of_checked01 (d := 9) (start := 155) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_155_ok

private theorem batch09_159_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 159 4 = true := by decide +kernel

private theorem batch09_159 : Covers01 9 matrixRows9 159 163 :=
  of_checked01 (d := 9) (start := 159) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_159_ok

private theorem batch09_163_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 163 4 = true := by decide +kernel

private theorem batch09_163 : Covers01 9 matrixRows9 163 167 :=
  of_checked01 (d := 9) (start := 163) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_163_ok

private theorem batch09_167_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 167 4 = true := by decide +kernel

private theorem batch09_167 : Covers01 9 matrixRows9 167 171 :=
  of_checked01 (d := 9) (start := 167) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_167_ok

private theorem batch09_171_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 171 4 = true := by decide +kernel

private theorem batch09_171 : Covers01 9 matrixRows9 171 175 :=
  of_checked01 (d := 9) (start := 171) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_171_ok

private theorem batch09_175_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 175 4 = true := by decide +kernel

private theorem batch09_175 : Covers01 9 matrixRows9 175 179 :=
  of_checked01 (d := 9) (start := 175) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_175_ok

private theorem batch09_179_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 179 3 = true := by decide +kernel

private theorem batch09_179 : Covers01 9 matrixRows9 179 182 :=
  of_checked01 (d := 9) (start := 179) (n := 3) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_179_ok

theorem rows09_147 : Covers01 9 matrixRows9 147 182 :=
  (join01_rows (join01_rows (join01_rows batch09_147 batch09_151) (join01_rows batch09_155 batch09_159)) (join01_rows (join01_rows batch09_163 batch09_167) (join01_rows batch09_171 (join01_rows batch09_175 batch09_179))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows09_147
