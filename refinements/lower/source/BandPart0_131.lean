import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_131 : pass 0 131 = true := by decide +kernel
theorem band0_132 : pass 0 132 = true := by decide +kernel
theorem band0_133 : pass 0 133 = true := by decide +kernel
theorem band0_134 : pass 0 134 = true := by decide +kernel
theorem band0_135 : pass 0 135 = true := by decide +kernel

theorem rows0_131 : Checked 0 131 136 :=
  (merge (merge (single band0_131) (single band0_132)) (merge (single band0_133) (merge (single band0_134) (single band0_135))))

end EdenBands
