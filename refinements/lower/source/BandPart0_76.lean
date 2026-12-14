import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_76 : pass 0 76 = true := by decide +kernel
theorem band0_77 : pass 0 77 = true := by decide +kernel
theorem band0_78 : pass 0 78 = true := by decide +kernel
theorem band0_79 : pass 0 79 = true := by decide +kernel
theorem band0_80 : pass 0 80 = true := by decide +kernel

theorem rows0_76 : Checked 0 76 81 :=
  (merge (merge (single band0_76) (single band0_77)) (merge (single band0_78) (merge (single band0_79) (single band0_80))))

end EdenBands
