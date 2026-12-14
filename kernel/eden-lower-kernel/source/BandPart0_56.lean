import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_56 : pass 0 56 = true := by decide +kernel
theorem band0_57 : pass 0 57 = true := by decide +kernel
theorem band0_58 : pass 0 58 = true := by decide +kernel
theorem band0_59 : pass 0 59 = true := by decide +kernel
theorem band0_60 : pass 0 60 = true := by decide +kernel

theorem rows0_56 : Checked 0 56 61 :=
  (merge (merge (single band0_56) (single band0_57)) (merge (single band0_58) (merge (single band0_59) (single band0_60))))

end EdenBands
