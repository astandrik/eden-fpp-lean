import BandSequence
import Band4_0

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band4_1 : pass 4 1 = true := by decide +kernel
theorem band4_2 : pass 4 2 = true := by decide +kernel
theorem band4_3 : pass 4 3 = true := by decide +kernel
theorem band4_4 : pass 4 4 = true := by decide +kernel
theorem band4_5 : pass 4 5 = true := by decide +kernel
theorem band4_6 : pass 4 6 = true := by decide +kernel
theorem band4_7 : pass 4 7 = true := by decide +kernel
theorem band4_8 : pass 4 8 = true := by decide +kernel
theorem band4_9 : pass 4 9 = true := by decide +kernel
theorem band4_10 : pass 4 10 = true := by decide +kernel
theorem band4_11 : pass 4 11 = true := by decide +kernel
theorem band4_12 : pass 4 12 = true := by decide +kernel
theorem band4_13 : pass 4 13 = true := by decide +kernel
theorem band4_14 : pass 4 14 = true := by decide +kernel
theorem band4_15 : pass 4 15 = true := by decide +kernel

theorem rows4_0 : Checked 4 0 16 :=
  (merge (merge (merge (merge (single band4_0) (single band4_1)) (merge (single band4_2) (single band4_3))) (merge (merge (single band4_4) (single band4_5)) (merge (single band4_6) (single band4_7)))) (merge (merge (merge (single band4_8) (single band4_9)) (merge (single band4_10) (single band4_11))) (merge (merge (single band4_12) (single band4_13)) (merge (single band4_14) (single band4_15)))))

end EdenBands
