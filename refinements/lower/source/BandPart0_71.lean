import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_71 : pass 0 71 = true := by decide +kernel
theorem band0_72 : pass 0 72 = true := by decide +kernel
theorem band0_73 : pass 0 73 = true := by decide +kernel
theorem band0_74 : pass 0 74 = true := by decide +kernel
theorem band0_75 : pass 0 75 = true := by decide +kernel

theorem rows0_71 : Checked 0 71 76 :=
  (merge (merge (single band0_71) (single band0_72)) (merge (single band0_73) (merge (single band0_74) (single band0_75))))

end EdenBands
