import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band1_72 : pass 1 72 = true := by decide +kernel
theorem band1_73 : pass 1 73 = true := by decide +kernel
theorem band1_74 : pass 1 74 = true := by decide +kernel
theorem band1_75 : pass 1 75 = true := by decide +kernel
theorem band1_76 : pass 1 76 = true := by decide +kernel
theorem band1_77 : pass 1 77 = true := by decide +kernel
theorem band1_78 : pass 1 78 = true := by decide +kernel
theorem band1_79 : pass 1 79 = true := by decide +kernel
theorem band1_80 : pass 1 80 = true := by decide +kernel

theorem rows1_72 : Checked 1 72 81 :=
  (merge (merge (merge (single band1_72) (single band1_73)) (merge (single band1_74) (single band1_75))) (merge (merge (single band1_76) (single band1_77)) (merge (single band1_78) (merge (single band1_79) (single band1_80)))))

end EdenBands
