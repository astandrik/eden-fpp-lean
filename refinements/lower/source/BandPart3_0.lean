import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band3_0 : pass 3 0 = true := by decide +kernel
theorem band3_1 : pass 3 1 = true := by decide +kernel
theorem band3_2 : pass 3 2 = true := by decide +kernel
theorem band3_3 : pass 3 3 = true := by decide +kernel
theorem band3_4 : pass 3 4 = true := by decide +kernel
theorem band3_5 : pass 3 5 = true := by decide +kernel
theorem band3_6 : pass 3 6 = true := by decide +kernel
theorem band3_7 : pass 3 7 = true := by decide +kernel
theorem band3_8 : pass 3 8 = true := by decide +kernel
theorem band3_9 : pass 3 9 = true := by decide +kernel
theorem band3_10 : pass 3 10 = true := by decide +kernel
theorem band3_11 : pass 3 11 = true := by decide +kernel
theorem band3_12 : pass 3 12 = true := by decide +kernel

theorem rows3_0 : Checked 3 0 13 :=
  (merge (merge (merge (single band3_0) (merge (single band3_1) (single band3_2))) (merge (single band3_3) (merge (single band3_4) (single band3_5)))) (merge (merge (single band3_6) (merge (single band3_7) (single band3_8))) (merge (merge (single band3_9) (single band3_10)) (merge (single band3_11) (single band3_12)))))

end EdenBands
