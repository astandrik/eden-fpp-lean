import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_106 : pass 0 106 = true := by decide +kernel
theorem band0_107 : pass 0 107 = true := by decide +kernel
theorem band0_108 : pass 0 108 = true := by decide +kernel
theorem band0_109 : pass 0 109 = true := by decide +kernel
theorem band0_110 : pass 0 110 = true := by decide +kernel

theorem rows0_106 : Checked 0 106 111 :=
  (merge (merge (single band0_106) (single band0_107)) (merge (single band0_108) (merge (single band0_109) (single band0_110))))

end EdenBands
