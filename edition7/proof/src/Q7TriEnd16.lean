import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last16Read0 : (payLast16x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 0 := by decide +kernel
theorem last16Read1 : (payLast16x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 1 := by decide +kernel
theorem last16Read2 : (payLast16x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 2 := by decide +kernel
theorem last16Read3 : (payLast16x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 3 := by decide +kernel
theorem last16Read4 : (payLast16x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 4 := by decide +kernel
theorem last16Read5 : (payLast16x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 5 := by decide +kernel
theorem last16Read6 : (payLast16x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 6 := by decide +kernel
theorem last16Read7 : (payLast16x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 7 := by decide +kernel
theorem last16Read8 : (payLast16x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 8 := by decide +kernel
theorem last16Read9 : (payLast16x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 9 := by decide +kernel
theorem last16Read10 : (payLast16x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 10 := by decide +kernel
theorem last16Read11 : (payLast16x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 11 := by decide +kernel
theorem last16Read12 : (payLast16x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 12 := by decide +kernel
theorem last16Read13 : (payLast16x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 13 := by decide +kernel
theorem last16Read14 : (payLast16x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 14 := by decide +kernel
theorem last16Read15 : (payLast16x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 15 := by decide +kernel
theorem last16Read16 : (payLast16x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 16 := by decide +kernel
theorem last16Read17 : (payLast16x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 17 := by decide +kernel
theorem last16Read18 : (payLast16x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 18 := by decide +kernel
theorem last16Read19 : (payLast16x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 19 := by decide +kernel
theorem last16Read20 : (payLast16x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 20 := by decide +kernel
theorem last16Read21 : (payLast16x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 21 := by decide +kernel
theorem last16Read22 : (payLast16x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 22 := by decide +kernel
theorem last16Read23 : (payLast16x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 23 := by decide +kernel
theorem last16Read24 : (payLast16x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 24 := by decide +kernel
theorem last16Read25 : (payLast16x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(16:ℤ)))) 25 := by decide +kernel

theorem last16 : End Tilt.tilt (-(16:ℤ)) payLast16 := by
  unfold End payLast16
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last16Read0
  · exact last16Read1
  · exact last16Read2
  · exact last16Read3
  · exact last16Read4
  · exact last16Read5
  · exact last16Read6
  · exact last16Read7
  · exact last16Read8
  · exact last16Read9
  · exact last16Read10
  · exact last16Read11
  · exact last16Read12
  · exact last16Read13
  · exact last16Read14
  · exact last16Read15
  · exact last16Read16
  · exact last16Read17
  · exact last16Read18
  · exact last16Read19
  · exact last16Read20
  · exact last16Read21
  · exact last16Read22
  · exact last16Read23
  · exact last16Read24
  · exact last16Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last16
