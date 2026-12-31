import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last06Read0 : (payLast06x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 0 := by decide +kernel
theorem last06Read1 : (payLast06x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 1 := by decide +kernel
theorem last06Read2 : (payLast06x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 2 := by decide +kernel
theorem last06Read3 : (payLast06x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 3 := by decide +kernel
theorem last06Read4 : (payLast06x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 4 := by decide +kernel
theorem last06Read5 : (payLast06x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 5 := by decide +kernel
theorem last06Read6 : (payLast06x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 6 := by decide +kernel
theorem last06Read7 : (payLast06x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 7 := by decide +kernel
theorem last06Read8 : (payLast06x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 8 := by decide +kernel
theorem last06Read9 : (payLast06x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 9 := by decide +kernel
theorem last06Read10 : (payLast06x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 10 := by decide +kernel
theorem last06Read11 : (payLast06x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 11 := by decide +kernel
theorem last06Read12 : (payLast06x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 12 := by decide +kernel
theorem last06Read13 : (payLast06x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 13 := by decide +kernel
theorem last06Read14 : (payLast06x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 14 := by decide +kernel
theorem last06Read15 : (payLast06x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 15 := by decide +kernel
theorem last06Read16 : (payLast06x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 16 := by decide +kernel
theorem last06Read17 : (payLast06x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 17 := by decide +kernel
theorem last06Read18 : (payLast06x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 18 := by decide +kernel
theorem last06Read19 : (payLast06x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 19 := by decide +kernel
theorem last06Read20 : (payLast06x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 20 := by decide +kernel
theorem last06Read21 : (payLast06x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 21 := by decide +kernel
theorem last06Read22 : (payLast06x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 22 := by decide +kernel
theorem last06Read23 : (payLast06x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 23 := by decide +kernel
theorem last06Read24 : (payLast06x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 24 := by decide +kernel
theorem last06Read25 : (payLast06x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(6:ℤ)))) 25 := by decide +kernel

theorem last06 : End Tilt.tilt (-(6:ℤ)) payLast06 := by
  unfold End payLast06
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last06Read0
  · exact last06Read1
  · exact last06Read2
  · exact last06Read3
  · exact last06Read4
  · exact last06Read5
  · exact last06Read6
  · exact last06Read7
  · exact last06Read8
  · exact last06Read9
  · exact last06Read10
  · exact last06Read11
  · exact last06Read12
  · exact last06Read13
  · exact last06Read14
  · exact last06Read15
  · exact last06Read16
  · exact last06Read17
  · exact last06Read18
  · exact last06Read19
  · exact last06Read20
  · exact last06Read21
  · exact last06Read22
  · exact last06Read23
  · exact last06Read24
  · exact last06Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last06
