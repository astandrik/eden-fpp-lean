import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_36 : pass 0 36 = true := by decide +kernel
theorem band0_37 : pass 0 37 = true := by decide +kernel
theorem band0_38 : pass 0 38 = true := by decide +kernel
theorem band0_39 : pass 0 39 = true := by decide +kernel
theorem band0_40 : pass 0 40 = true := by decide +kernel

theorem rows0_36 : Checked 0 36 41 :=
  (merge (merge (single band0_36) (single band0_37)) (merge (single band0_38) (merge (single band0_39) (single band0_40))))

end EdenBands
