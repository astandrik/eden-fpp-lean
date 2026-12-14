import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_16 : pass 0 16 = true := by decide +kernel
theorem band0_17 : pass 0 17 = true := by decide +kernel
theorem band0_18 : pass 0 18 = true := by decide +kernel
theorem band0_19 : pass 0 19 = true := by decide +kernel
theorem band0_20 : pass 0 20 = true := by decide +kernel

theorem rows0_16 : Checked 0 16 21 :=
  (merge (merge (single band0_16) (single band0_17)) (merge (single band0_18) (merge (single band0_19) (single band0_20))))

end EdenBands
