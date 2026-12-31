import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last01Read0 : (payLast01x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 0 := by decide +kernel
theorem last01Read1 : (payLast01x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 1 := by decide +kernel
theorem last01Read2 : (payLast01x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 2 := by decide +kernel
theorem last01Read3 : (payLast01x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 3 := by decide +kernel
theorem last01Read4 : (payLast01x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 4 := by decide +kernel
theorem last01Read5 : (payLast01x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 5 := by decide +kernel
theorem last01Read6 : (payLast01x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 6 := by decide +kernel
theorem last01Read7 : (payLast01x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 7 := by decide +kernel
theorem last01Read8 : (payLast01x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 8 := by decide +kernel
theorem last01Read9 : (payLast01x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 9 := by decide +kernel
theorem last01Read10 : (payLast01x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 10 := by decide +kernel
theorem last01Read11 : (payLast01x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 11 := by decide +kernel
theorem last01Read12 : (payLast01x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 12 := by decide +kernel
theorem last01Read13 : (payLast01x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 13 := by decide +kernel
theorem last01Read14 : (payLast01x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 14 := by decide +kernel
theorem last01Read15 : (payLast01x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 15 := by decide +kernel
theorem last01Read16 : (payLast01x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 16 := by decide +kernel
theorem last01Read17 : (payLast01x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 17 := by decide +kernel
theorem last01Read18 : (payLast01x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 18 := by decide +kernel
theorem last01Read19 : (payLast01x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 19 := by decide +kernel
theorem last01Read20 : (payLast01x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 20 := by decide +kernel
theorem last01Read21 : (payLast01x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 21 := by decide +kernel
theorem last01Read22 : (payLast01x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 22 := by decide +kernel
theorem last01Read23 : (payLast01x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 23 := by decide +kernel
theorem last01Read24 : (payLast01x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 24 := by decide +kernel
theorem last01Read25 : (payLast01x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(1:ℤ)))) 25 := by decide +kernel

theorem last01 : End Tilt.tilt (-(1:ℤ)) payLast01 := by
  unfold End payLast01
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last01Read0
  · exact last01Read1
  · exact last01Read2
  · exact last01Read3
  · exact last01Read4
  · exact last01Read5
  · exact last01Read6
  · exact last01Read7
  · exact last01Read8
  · exact last01Read9
  · exact last01Read10
  · exact last01Read11
  · exact last01Read12
  · exact last01Read13
  · exact last01Read14
  · exact last01Read15
  · exact last01Read16
  · exact last01Read17
  · exact last01Read18
  · exact last01Read19
  · exact last01Read20
  · exact last01Read21
  · exact last01Read22
  · exact last01Read23
  · exact last01Read24
  · exact last01Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last01
