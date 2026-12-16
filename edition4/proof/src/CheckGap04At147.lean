import RowJoin01
import WindowLink01
import CacheSecond04
import PriceData4

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch04_147_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 147 4 = true := by decide +kernel

private theorem batch04_147 : Covers01 4 matrixRows4 147 151 :=
  of_checked01 (d := 4) (start := 147) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_147_ok

private theorem batch04_151_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 151 4 = true := by decide +kernel

private theorem batch04_151 : Covers01 4 matrixRows4 151 155 :=
  of_checked01 (d := 4) (start := 151) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_151_ok

private theorem batch04_155_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 155 4 = true := by decide +kernel

private theorem batch04_155 : Covers01 4 matrixRows4 155 159 :=
  of_checked01 (d := 4) (start := 155) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_155_ok

private theorem batch04_159_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 159 4 = true := by decide +kernel

private theorem batch04_159 : Covers01 4 matrixRows4 159 163 :=
  of_checked01 (d := 4) (start := 159) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_159_ok

private theorem batch04_163_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 163 4 = true := by decide +kernel

private theorem batch04_163 : Covers01 4 matrixRows4 163 167 :=
  of_checked01 (d := 4) (start := 163) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_163_ok

private theorem batch04_167_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 167 4 = true := by decide +kernel

private theorem batch04_167 : Covers01 4 matrixRows4 167 171 :=
  of_checked01 (d := 4) (start := 167) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_167_ok

private theorem batch04_171_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 171 4 = true := by decide +kernel

private theorem batch04_171 : Covers01 4 matrixRows4 171 175 :=
  of_checked01 (d := 4) (start := 171) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_171_ok

private theorem batch04_175_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 175 2 = true := by decide +kernel

private theorem batch04_175 : Covers01 4 matrixRows4 175 177 :=
  of_checked01 (d := 4) (start := 175) (n := 2) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_175_ok

theorem rows04_147 : Covers01 4 matrixRows4 147 177 :=
  (join01_rows (join01_rows (join01_rows batch04_147 batch04_151) (join01_rows batch04_155 batch04_159)) (join01_rows (join01_rows batch04_163 batch04_167) (join01_rows batch04_171 batch04_175)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows04_147
