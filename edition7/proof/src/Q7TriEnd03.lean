import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last03Read0 : (payLast03x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 0 := by decide +kernel
theorem last03Read1 : (payLast03x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 1 := by decide +kernel
theorem last03Read2 : (payLast03x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 2 := by decide +kernel
theorem last03Read3 : (payLast03x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 3 := by decide +kernel
theorem last03Read4 : (payLast03x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 4 := by decide +kernel
theorem last03Read5 : (payLast03x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 5 := by decide +kernel
theorem last03Read6 : (payLast03x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 6 := by decide +kernel
theorem last03Read7 : (payLast03x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 7 := by decide +kernel
theorem last03Read8 : (payLast03x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 8 := by decide +kernel
theorem last03Read9 : (payLast03x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 9 := by decide +kernel
theorem last03Read10 : (payLast03x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 10 := by decide +kernel
theorem last03Read11 : (payLast03x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 11 := by decide +kernel
theorem last03Read12 : (payLast03x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 12 := by decide +kernel
theorem last03Read13 : (payLast03x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 13 := by decide +kernel
theorem last03Read14 : (payLast03x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 14 := by decide +kernel
theorem last03Read15 : (payLast03x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 15 := by decide +kernel
theorem last03Read16 : (payLast03x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 16 := by decide +kernel
theorem last03Read17 : (payLast03x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 17 := by decide +kernel
theorem last03Read18 : (payLast03x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 18 := by decide +kernel
theorem last03Read19 : (payLast03x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 19 := by decide +kernel
theorem last03Read20 : (payLast03x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 20 := by decide +kernel
theorem last03Read21 : (payLast03x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 21 := by decide +kernel
theorem last03Read22 : (payLast03x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 22 := by decide +kernel
theorem last03Read23 : (payLast03x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 23 := by decide +kernel
theorem last03Read24 : (payLast03x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 24 := by decide +kernel
theorem last03Read25 : (payLast03x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(3:ℤ)))) 25 := by decide +kernel

theorem last03 : End Tilt.tilt (-(3:ℤ)) payLast03 := by
  unfold End payLast03
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last03Read0
  · exact last03Read1
  · exact last03Read2
  · exact last03Read3
  · exact last03Read4
  · exact last03Read5
  · exact last03Read6
  · exact last03Read7
  · exact last03Read8
  · exact last03Read9
  · exact last03Read10
  · exact last03Read11
  · exact last03Read12
  · exact last03Read13
  · exact last03Read14
  · exact last03Read15
  · exact last03Read16
  · exact last03Read17
  · exact last03Read18
  · exact last03Read19
  · exact last03Read20
  · exact last03Read21
  · exact last03Read22
  · exact last03Read23
  · exact last03Read24
  · exact last03Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last03
