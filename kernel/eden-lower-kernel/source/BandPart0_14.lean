import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_14 : pass 0 14 = true := by decide +kernel
theorem band0_15 : pass 0 15 = true := by decide +kernel

theorem rows0_14 : Checked 0 14 16 :=
  (merge (single band0_14) (single band0_15))

end EdenBands
