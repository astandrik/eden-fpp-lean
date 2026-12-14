import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_121 : pass 0 121 = true := by decide +kernel
theorem band0_122 : pass 0 122 = true := by decide +kernel
theorem band0_123 : pass 0 123 = true := by decide +kernel
theorem band0_124 : pass 0 124 = true := by decide +kernel
theorem band0_125 : pass 0 125 = true := by decide +kernel

theorem rows0_121 : Checked 0 121 126 :=
  (merge (merge (single band0_121) (single band0_122)) (merge (single band0_123) (merge (single band0_124) (single band0_125))))

end EdenBands
