import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_166 : pass 0 166 = true := by decide +kernel
theorem band0_167 : pass 0 167 = true := by decide +kernel
theorem band0_168 : pass 0 168 = true := by decide +kernel
theorem band0_169 : pass 0 169 = true := by decide +kernel
theorem band0_170 : pass 0 170 = true := by decide +kernel

theorem rows0_166 : Checked 0 166 171 :=
  (merge (merge (single band0_166) (single band0_167)) (merge (single band0_168) (merge (single band0_169) (single band0_170))))

end EdenBands
