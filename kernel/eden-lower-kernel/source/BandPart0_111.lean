import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_111 : pass 0 111 = true := by decide +kernel
theorem band0_112 : pass 0 112 = true := by decide +kernel
theorem band0_113 : pass 0 113 = true := by decide +kernel
theorem band0_114 : pass 0 114 = true := by decide +kernel
theorem band0_115 : pass 0 115 = true := by decide +kernel

theorem rows0_111 : Checked 0 111 116 :=
  (merge (merge (single band0_111) (single band0_112)) (merge (single band0_113) (merge (single band0_114) (single band0_115))))

end EdenBands
