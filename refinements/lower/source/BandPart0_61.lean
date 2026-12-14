import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_61 : pass 0 61 = true := by decide +kernel
theorem band0_62 : pass 0 62 = true := by decide +kernel
theorem band0_63 : pass 0 63 = true := by decide +kernel
theorem band0_64 : pass 0 64 = true := by decide +kernel
theorem band0_65 : pass 0 65 = true := by decide +kernel

theorem rows0_61 : Checked 0 61 66 :=
  (merge (merge (single band0_61) (single band0_62)) (merge (single band0_63) (merge (single band0_64) (single band0_65))))

end EdenBands
