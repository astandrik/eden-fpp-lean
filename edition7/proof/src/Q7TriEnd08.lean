import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last08Read0 : (payLast08x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 0 := by decide +kernel
theorem last08Read1 : (payLast08x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 1 := by decide +kernel
theorem last08Read2 : (payLast08x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 2 := by decide +kernel
theorem last08Read3 : (payLast08x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 3 := by decide +kernel
theorem last08Read4 : (payLast08x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 4 := by decide +kernel
theorem last08Read5 : (payLast08x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 5 := by decide +kernel
theorem last08Read6 : (payLast08x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 6 := by decide +kernel
theorem last08Read7 : (payLast08x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 7 := by decide +kernel
theorem last08Read8 : (payLast08x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 8 := by decide +kernel
theorem last08Read9 : (payLast08x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 9 := by decide +kernel
theorem last08Read10 : (payLast08x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 10 := by decide +kernel
theorem last08Read11 : (payLast08x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 11 := by decide +kernel
theorem last08Read12 : (payLast08x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 12 := by decide +kernel
theorem last08Read13 : (payLast08x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 13 := by decide +kernel
theorem last08Read14 : (payLast08x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 14 := by decide +kernel
theorem last08Read15 : (payLast08x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 15 := by decide +kernel
theorem last08Read16 : (payLast08x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 16 := by decide +kernel
theorem last08Read17 : (payLast08x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 17 := by decide +kernel
theorem last08Read18 : (payLast08x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 18 := by decide +kernel
theorem last08Read19 : (payLast08x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 19 := by decide +kernel
theorem last08Read20 : (payLast08x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 20 := by decide +kernel
theorem last08Read21 : (payLast08x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 21 := by decide +kernel
theorem last08Read22 : (payLast08x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 22 := by decide +kernel
theorem last08Read23 : (payLast08x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 23 := by decide +kernel
theorem last08Read24 : (payLast08x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 24 := by decide +kernel
theorem last08Read25 : (payLast08x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(8:ℤ)))) 25 := by decide +kernel

theorem last08 : End Tilt.tilt (-(8:ℤ)) payLast08 := by
  unfold End payLast08
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last08Read0
  · exact last08Read1
  · exact last08Read2
  · exact last08Read3
  · exact last08Read4
  · exact last08Read5
  · exact last08Read6
  · exact last08Read7
  · exact last08Read8
  · exact last08Read9
  · exact last08Read10
  · exact last08Read11
  · exact last08Read12
  · exact last08Read13
  · exact last08Read14
  · exact last08Read15
  · exact last08Read16
  · exact last08Read17
  · exact last08Read18
  · exact last08Read19
  · exact last08Read20
  · exact last08Read21
  · exact last08Read22
  · exact last08Read23
  · exact last08Read24
  · exact last08Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last08
