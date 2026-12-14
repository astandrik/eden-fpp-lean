import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band1_9 : pass 1 9 = true := by decide +kernel
theorem band1_10 : pass 1 10 = true := by decide +kernel
theorem band1_11 : pass 1 11 = true := by decide +kernel
theorem band1_12 : pass 1 12 = true := by decide +kernel
theorem band1_13 : pass 1 13 = true := by decide +kernel
theorem band1_14 : pass 1 14 = true := by decide +kernel
theorem band1_15 : pass 1 15 = true := by decide +kernel
theorem band1_16 : pass 1 16 = true := by decide +kernel
theorem band1_17 : pass 1 17 = true := by decide +kernel

theorem rows1_9 : Checked 1 9 18 :=
  (merge (merge (merge (single band1_9) (single band1_10)) (merge (single band1_11) (single band1_12))) (merge (merge (single band1_13) (single band1_14)) (merge (single band1_15) (merge (single band1_16) (single band1_17)))))

end EdenBands
