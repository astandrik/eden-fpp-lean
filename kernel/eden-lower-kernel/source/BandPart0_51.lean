import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_51 : pass 0 51 = true := by decide +kernel
theorem band0_52 : pass 0 52 = true := by decide +kernel
theorem band0_53 : pass 0 53 = true := by decide +kernel
theorem band0_54 : pass 0 54 = true := by decide +kernel
theorem band0_55 : pass 0 55 = true := by decide +kernel

theorem rows0_51 : Checked 0 51 56 :=
  (merge (merge (single band0_51) (single band0_52)) (merge (single band0_53) (merge (single band0_54) (single band0_55))))

end EdenBands
