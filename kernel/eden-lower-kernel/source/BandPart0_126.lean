import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_126 : pass 0 126 = true := by decide +kernel
theorem band0_127 : pass 0 127 = true := by decide +kernel
theorem band0_128 : pass 0 128 = true := by decide +kernel
theorem band0_129 : pass 0 129 = true := by decide +kernel
theorem band0_130 : pass 0 130 = true := by decide +kernel

theorem rows0_126 : Checked 0 126 131 :=
  (merge (merge (single band0_126) (single band0_127)) (merge (single band0_128) (merge (single band0_129) (single band0_130))))

end EdenBands
