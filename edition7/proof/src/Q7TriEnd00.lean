import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last00Read0 : (payLast00x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 0 := by decide +kernel
theorem last00Read1 : (payLast00x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 1 := by decide +kernel
theorem last00Read2 : (payLast00x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 2 := by decide +kernel
theorem last00Read3 : (payLast00x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 3 := by decide +kernel
theorem last00Read4 : (payLast00x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 4 := by decide +kernel
theorem last00Read5 : (payLast00x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 5 := by decide +kernel
theorem last00Read6 : (payLast00x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 6 := by decide +kernel
theorem last00Read7 : (payLast00x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 7 := by decide +kernel
theorem last00Read8 : (payLast00x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 8 := by decide +kernel
theorem last00Read9 : (payLast00x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 9 := by decide +kernel
theorem last00Read10 : (payLast00x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 10 := by decide +kernel
theorem last00Read11 : (payLast00x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 11 := by decide +kernel
theorem last00Read12 : (payLast00x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 12 := by decide +kernel
theorem last00Read13 : (payLast00x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 13 := by decide +kernel
theorem last00Read14 : (payLast00x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 14 := by decide +kernel
theorem last00Read15 : (payLast00x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 15 := by decide +kernel
theorem last00Read16 : (payLast00x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 16 := by decide +kernel
theorem last00Read17 : (payLast00x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 17 := by decide +kernel
theorem last00Read18 : (payLast00x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 18 := by decide +kernel
theorem last00Read19 : (payLast00x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 19 := by decide +kernel
theorem last00Read20 : (payLast00x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 20 := by decide +kernel
theorem last00Read21 : (payLast00x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 21 := by decide +kernel
theorem last00Read22 : (payLast00x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 22 := by decide +kernel
theorem last00Read23 : (payLast00x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 23 := by decide +kernel
theorem last00Read24 : (payLast00x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 24 := by decide +kernel
theorem last00Read25 : (payLast00x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(0:ℤ)))) 25 := by decide +kernel

theorem last00 : End Tilt.tilt (-(0:ℤ)) payLast00 := by
  unfold End payLast00
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last00Read0
  · exact last00Read1
  · exact last00Read2
  · exact last00Read3
  · exact last00Read4
  · exact last00Read5
  · exact last00Read6
  · exact last00Read7
  · exact last00Read8
  · exact last00Read9
  · exact last00Read10
  · exact last00Read11
  · exact last00Read12
  · exact last00Read13
  · exact last00Read14
  · exact last00Read15
  · exact last00Read16
  · exact last00Read17
  · exact last00Read18
  · exact last00Read19
  · exact last00Read20
  · exact last00Read21
  · exact last00Read22
  · exact last00Read23
  · exact last00Read24
  · exact last00Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last00
