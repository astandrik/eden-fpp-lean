import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_156 : pass 0 156 = true := by decide +kernel
theorem band0_157 : pass 0 157 = true := by decide +kernel
theorem band0_158 : pass 0 158 = true := by decide +kernel
theorem band0_159 : pass 0 159 = true := by decide +kernel
theorem band0_160 : pass 0 160 = true := by decide +kernel

theorem rows0_156 : Checked 0 156 161 :=
  (merge (merge (single band0_156) (single band0_157)) (merge (single band0_158) (merge (single band0_159) (single band0_160))))

end EdenBands
