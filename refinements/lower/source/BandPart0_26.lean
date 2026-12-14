import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_26 : pass 0 26 = true := by decide +kernel
theorem band0_27 : pass 0 27 = true := by decide +kernel
theorem band0_28 : pass 0 28 = true := by decide +kernel
theorem band0_29 : pass 0 29 = true := by decide +kernel
theorem band0_30 : pass 0 30 = true := by decide +kernel

theorem rows0_26 : Checked 0 26 31 :=
  (merge (merge (single band0_26) (single band0_27)) (merge (single band0_28) (merge (single band0_29) (single band0_30))))

end EdenBands
