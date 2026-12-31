import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last15Read0 : (payLast15x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 0 := by decide +kernel
theorem last15Read1 : (payLast15x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 1 := by decide +kernel
theorem last15Read2 : (payLast15x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 2 := by decide +kernel
theorem last15Read3 : (payLast15x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 3 := by decide +kernel
theorem last15Read4 : (payLast15x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 4 := by decide +kernel
theorem last15Read5 : (payLast15x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 5 := by decide +kernel
theorem last15Read6 : (payLast15x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 6 := by decide +kernel
theorem last15Read7 : (payLast15x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 7 := by decide +kernel
theorem last15Read8 : (payLast15x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 8 := by decide +kernel
theorem last15Read9 : (payLast15x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 9 := by decide +kernel
theorem last15Read10 : (payLast15x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 10 := by decide +kernel
theorem last15Read11 : (payLast15x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 11 := by decide +kernel
theorem last15Read12 : (payLast15x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 12 := by decide +kernel
theorem last15Read13 : (payLast15x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 13 := by decide +kernel
theorem last15Read14 : (payLast15x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 14 := by decide +kernel
theorem last15Read15 : (payLast15x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 15 := by decide +kernel
theorem last15Read16 : (payLast15x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 16 := by decide +kernel
theorem last15Read17 : (payLast15x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 17 := by decide +kernel
theorem last15Read18 : (payLast15x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 18 := by decide +kernel
theorem last15Read19 : (payLast15x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 19 := by decide +kernel
theorem last15Read20 : (payLast15x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 20 := by decide +kernel
theorem last15Read21 : (payLast15x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 21 := by decide +kernel
theorem last15Read22 : (payLast15x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 22 := by decide +kernel
theorem last15Read23 : (payLast15x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 23 := by decide +kernel
theorem last15Read24 : (payLast15x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 24 := by decide +kernel
theorem last15Read25 : (payLast15x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(15:ℤ)))) 25 := by decide +kernel

theorem last15 : End Tilt.tilt (-(15:ℤ)) payLast15 := by
  unfold End payLast15
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last15Read0
  · exact last15Read1
  · exact last15Read2
  · exact last15Read3
  · exact last15Read4
  · exact last15Read5
  · exact last15Read6
  · exact last15Read7
  · exact last15Read8
  · exact last15Read9
  · exact last15Read10
  · exact last15Read11
  · exact last15Read12
  · exact last15Read13
  · exact last15Read14
  · exact last15Read15
  · exact last15Read16
  · exact last15Read17
  · exact last15Read18
  · exact last15Read19
  · exact last15Read20
  · exact last15Read21
  · exact last15Read22
  · exact last15Read23
  · exact last15Read24
  · exact last15Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last15
