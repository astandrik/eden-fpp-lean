import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_86 : pass 0 86 = true := by decide +kernel
theorem band0_87 : pass 0 87 = true := by decide +kernel
theorem band0_88 : pass 0 88 = true := by decide +kernel
theorem band0_89 : pass 0 89 = true := by decide +kernel
theorem band0_90 : pass 0 90 = true := by decide +kernel

theorem rows0_86 : Checked 0 86 91 :=
  (merge (merge (single band0_86) (single band0_87)) (merge (single band0_88) (merge (single band0_89) (single band0_90))))

end EdenBands
