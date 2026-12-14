import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_21 : pass 0 21 = true := by decide +kernel
theorem band0_22 : pass 0 22 = true := by decide +kernel
theorem band0_23 : pass 0 23 = true := by decide +kernel
theorem band0_24 : pass 0 24 = true := by decide +kernel
theorem band0_25 : pass 0 25 = true := by decide +kernel

theorem rows0_21 : Checked 0 21 26 :=
  (merge (merge (single band0_21) (single band0_22)) (merge (single band0_23) (merge (single band0_24) (single band0_25))))

end EdenBands
