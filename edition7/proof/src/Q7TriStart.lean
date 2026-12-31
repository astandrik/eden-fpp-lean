import Q7TriBase
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem startRead0 : (payFirst00 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 0 := by decide +kernel
theorem startRead1 : (payFirst01 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 1 := by decide +kernel
theorem startRead2 : (payFirst02 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 2 := by decide +kernel
theorem startRead3 : (payFirst03 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 3 := by decide +kernel
theorem startRead4 : (payFirst04 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 4 := by decide +kernel
theorem startRead5 : (payFirst05 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 5 := by decide +kernel
theorem startRead6 : (payFirst06 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 6 := by decide +kernel
theorem startRead7 : (payFirst07 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 7 := by decide +kernel
theorem startRead8 : (payFirst08 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 8 := by decide +kernel
theorem startRead9 : (payFirst09 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 9 := by decide +kernel
theorem startRead10 : (payFirst10 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 10 := by decide +kernel
theorem startRead11 : (payFirst11 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 11 := by decide +kernel
theorem startRead12 : (payFirst12 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 12 := by decide +kernel
theorem startRead13 : (payFirst13 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 13 := by decide +kernel
theorem startRead14 : (payFirst14 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 14 := by decide +kernel
theorem startRead15 : (payFirst15 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 15 := by decide +kernel
theorem startRead16 : (payFirst16 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 16 := by decide +kernel
theorem startRead17 : (payFirst17 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 17 := by decide +kernel
theorem startRead18 : (payFirst18 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 18 := by decide +kernel
theorem startRead19 : (payFirst19 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 19 := by decide +kernel
theorem startRead20 : (payFirst20 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 20 := by decide +kernel
theorem startRead21 : (payFirst21 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 21 := by decide +kernel
theorem startRead22 : (payFirst22 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 22 := by decide +kernel
theorem startRead23 : (payFirst23 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 23 := by decide +kernel
theorem startRead24 : (payFirst24 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 24 := by decide +kernel
theorem startRead25 : (payFirst25 : ℤ) = sliceT (fun t z ↦ first Tilt.profit (gate t z) (pin t z)) 25 := by decide +kernel

theorem start : Base Tilt.profit payFirst := by
  unfold Base payFirst
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact startRead0
  · exact startRead1
  · exact startRead2
  · exact startRead3
  · exact startRead4
  · exact startRead5
  · exact startRead6
  · exact startRead7
  · exact startRead8
  · exact startRead9
  · exact startRead10
  · exact startRead11
  · exact startRead12
  · exact startRead13
  · exact startRead14
  · exact startRead15
  · exact startRead16
  · exact startRead17
  · exact startRead18
  · exact startRead19
  · exact startRead20
  · exact startRead21
  · exact startRead22
  · exact startRead23
  · exact startRead24
  · exact startRead25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.start
