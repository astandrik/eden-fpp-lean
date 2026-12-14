import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band1_54 : pass 1 54 = true := by decide +kernel
theorem band1_55 : pass 1 55 = true := by decide +kernel
theorem band1_56 : pass 1 56 = true := by decide +kernel
theorem band1_57 : pass 1 57 = true := by decide +kernel
theorem band1_58 : pass 1 58 = true := by decide +kernel
theorem band1_59 : pass 1 59 = true := by decide +kernel
theorem band1_60 : pass 1 60 = true := by decide +kernel
theorem band1_61 : pass 1 61 = true := by decide +kernel
theorem band1_62 : pass 1 62 = true := by decide +kernel

theorem rows1_54 : Checked 1 54 63 :=
  (merge (merge (merge (single band1_54) (single band1_55)) (merge (single band1_56) (single band1_57))) (merge (merge (single band1_58) (single band1_59)) (merge (single band1_60) (merge (single band1_61) (single band1_62)))))

end EdenBands
