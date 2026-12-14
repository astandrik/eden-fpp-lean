import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band1_0 : pass 1 0 = true := by decide +kernel
theorem band1_1 : pass 1 1 = true := by decide +kernel
theorem band1_2 : pass 1 2 = true := by decide +kernel
theorem band1_3 : pass 1 3 = true := by decide +kernel
theorem band1_4 : pass 1 4 = true := by decide +kernel
theorem band1_5 : pass 1 5 = true := by decide +kernel
theorem band1_6 : pass 1 6 = true := by decide +kernel
theorem band1_7 : pass 1 7 = true := by decide +kernel
theorem band1_8 : pass 1 8 = true := by decide +kernel

theorem rows1_0 : Checked 1 0 9 :=
  (merge (merge (merge (single band1_0) (single band1_1)) (merge (single band1_2) (single band1_3))) (merge (merge (single band1_4) (single band1_5)) (merge (single band1_6) (merge (single band1_7) (single band1_8)))))

end EdenBands
