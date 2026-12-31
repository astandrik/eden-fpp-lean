import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last12Read0 : (payLast12x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 0 := by decide +kernel
theorem last12Read1 : (payLast12x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 1 := by decide +kernel
theorem last12Read2 : (payLast12x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 2 := by decide +kernel
theorem last12Read3 : (payLast12x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 3 := by decide +kernel
theorem last12Read4 : (payLast12x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 4 := by decide +kernel
theorem last12Read5 : (payLast12x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 5 := by decide +kernel
theorem last12Read6 : (payLast12x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 6 := by decide +kernel
theorem last12Read7 : (payLast12x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 7 := by decide +kernel
theorem last12Read8 : (payLast12x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 8 := by decide +kernel
theorem last12Read9 : (payLast12x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 9 := by decide +kernel
theorem last12Read10 : (payLast12x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 10 := by decide +kernel
theorem last12Read11 : (payLast12x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 11 := by decide +kernel
theorem last12Read12 : (payLast12x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 12 := by decide +kernel
theorem last12Read13 : (payLast12x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 13 := by decide +kernel
theorem last12Read14 : (payLast12x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 14 := by decide +kernel
theorem last12Read15 : (payLast12x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 15 := by decide +kernel
theorem last12Read16 : (payLast12x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 16 := by decide +kernel
theorem last12Read17 : (payLast12x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 17 := by decide +kernel
theorem last12Read18 : (payLast12x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 18 := by decide +kernel
theorem last12Read19 : (payLast12x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 19 := by decide +kernel
theorem last12Read20 : (payLast12x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 20 := by decide +kernel
theorem last12Read21 : (payLast12x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 21 := by decide +kernel
theorem last12Read22 : (payLast12x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 22 := by decide +kernel
theorem last12Read23 : (payLast12x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 23 := by decide +kernel
theorem last12Read24 : (payLast12x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 24 := by decide +kernel
theorem last12Read25 : (payLast12x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(12:ℤ)))) 25 := by decide +kernel

theorem last12 : End Tilt.tilt (-(12:ℤ)) payLast12 := by
  unfold End payLast12
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last12Read0
  · exact last12Read1
  · exact last12Read2
  · exact last12Read3
  · exact last12Read4
  · exact last12Read5
  · exact last12Read6
  · exact last12Read7
  · exact last12Read8
  · exact last12Read9
  · exact last12Read10
  · exact last12Read11
  · exact last12Read12
  · exact last12Read13
  · exact last12Read14
  · exact last12Read15
  · exact last12Read16
  · exact last12Read17
  · exact last12Read18
  · exact last12Read19
  · exact last12Read20
  · exact last12Read21
  · exact last12Read22
  · exact last12Read23
  · exact last12Read24
  · exact last12Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last12
