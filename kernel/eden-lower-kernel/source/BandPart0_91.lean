import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_91 : pass 0 91 = true := by decide +kernel
theorem band0_92 : pass 0 92 = true := by decide +kernel
theorem band0_93 : pass 0 93 = true := by decide +kernel
theorem band0_94 : pass 0 94 = true := by decide +kernel
theorem band0_95 : pass 0 95 = true := by decide +kernel

theorem rows0_91 : Checked 0 91 96 :=
  (merge (merge (single band0_91) (single band0_92)) (merge (single band0_93) (merge (single band0_94) (single band0_95))))

end EdenBands
