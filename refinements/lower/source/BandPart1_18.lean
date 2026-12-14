import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band1_18 : pass 1 18 = true := by decide +kernel
theorem band1_19 : pass 1 19 = true := by decide +kernel
theorem band1_20 : pass 1 20 = true := by decide +kernel
theorem band1_21 : pass 1 21 = true := by decide +kernel
theorem band1_22 : pass 1 22 = true := by decide +kernel
theorem band1_23 : pass 1 23 = true := by decide +kernel
theorem band1_24 : pass 1 24 = true := by decide +kernel
theorem band1_25 : pass 1 25 = true := by decide +kernel
theorem band1_26 : pass 1 26 = true := by decide +kernel

theorem rows1_18 : Checked 1 18 27 :=
  (merge (merge (merge (single band1_18) (single band1_19)) (merge (single band1_20) (single band1_21))) (merge (merge (single band1_22) (single band1_23)) (merge (single band1_24) (merge (single band1_25) (single band1_26)))))

end EdenBands
