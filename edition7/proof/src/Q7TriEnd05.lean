import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last05Read0 : (payLast05x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 0 := by decide +kernel
theorem last05Read1 : (payLast05x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 1 := by decide +kernel
theorem last05Read2 : (payLast05x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 2 := by decide +kernel
theorem last05Read3 : (payLast05x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 3 := by decide +kernel
theorem last05Read4 : (payLast05x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 4 := by decide +kernel
theorem last05Read5 : (payLast05x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 5 := by decide +kernel
theorem last05Read6 : (payLast05x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 6 := by decide +kernel
theorem last05Read7 : (payLast05x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 7 := by decide +kernel
theorem last05Read8 : (payLast05x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 8 := by decide +kernel
theorem last05Read9 : (payLast05x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 9 := by decide +kernel
theorem last05Read10 : (payLast05x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 10 := by decide +kernel
theorem last05Read11 : (payLast05x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 11 := by decide +kernel
theorem last05Read12 : (payLast05x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 12 := by decide +kernel
theorem last05Read13 : (payLast05x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 13 := by decide +kernel
theorem last05Read14 : (payLast05x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 14 := by decide +kernel
theorem last05Read15 : (payLast05x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 15 := by decide +kernel
theorem last05Read16 : (payLast05x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 16 := by decide +kernel
theorem last05Read17 : (payLast05x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 17 := by decide +kernel
theorem last05Read18 : (payLast05x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 18 := by decide +kernel
theorem last05Read19 : (payLast05x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 19 := by decide +kernel
theorem last05Read20 : (payLast05x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 20 := by decide +kernel
theorem last05Read21 : (payLast05x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 21 := by decide +kernel
theorem last05Read22 : (payLast05x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 22 := by decide +kernel
theorem last05Read23 : (payLast05x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 23 := by decide +kernel
theorem last05Read24 : (payLast05x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 24 := by decide +kernel
theorem last05Read25 : (payLast05x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(5:ℤ)))) 25 := by decide +kernel

theorem last05 : End Tilt.tilt (-(5:ℤ)) payLast05 := by
  unfold End payLast05
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last05Read0
  · exact last05Read1
  · exact last05Read2
  · exact last05Read3
  · exact last05Read4
  · exact last05Read5
  · exact last05Read6
  · exact last05Read7
  · exact last05Read8
  · exact last05Read9
  · exact last05Read10
  · exact last05Read11
  · exact last05Read12
  · exact last05Read13
  · exact last05Read14
  · exact last05Read15
  · exact last05Read16
  · exact last05Read17
  · exact last05Read18
  · exact last05Read19
  · exact last05Read20
  · exact last05Read21
  · exact last05Read22
  · exact last05Read23
  · exact last05Read24
  · exact last05Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last05
