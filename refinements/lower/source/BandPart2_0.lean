import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band2_0 : pass 2 0 = true := by decide +kernel
theorem band2_1 : pass 2 1 = true := by decide +kernel
theorem band2_2 : pass 2 2 = true := by decide +kernel
theorem band2_3 : pass 2 3 = true := by decide +kernel
theorem band2_4 : pass 2 4 = true := by decide +kernel
theorem band2_5 : pass 2 5 = true := by decide +kernel
theorem band2_6 : pass 2 6 = true := by decide +kernel
theorem band2_7 : pass 2 7 = true := by decide +kernel
theorem band2_8 : pass 2 8 = true := by decide +kernel
theorem band2_9 : pass 2 9 = true := by decide +kernel
theorem band2_10 : pass 2 10 = true := by decide +kernel
theorem band2_11 : pass 2 11 = true := by decide +kernel

theorem rows2_0 : Checked 2 0 12 :=
  (merge (merge (merge (single band2_0) (merge (single band2_1) (single band2_2))) (merge (single band2_3) (merge (single band2_4) (single band2_5)))) (merge (merge (single band2_6) (merge (single band2_7) (single band2_8))) (merge (single band2_9) (merge (single band2_10) (single band2_11)))))

end EdenBands
