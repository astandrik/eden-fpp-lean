import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last10Read0 : (payLast10x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 0 := by decide +kernel
theorem last10Read1 : (payLast10x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 1 := by decide +kernel
theorem last10Read2 : (payLast10x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 2 := by decide +kernel
theorem last10Read3 : (payLast10x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 3 := by decide +kernel
theorem last10Read4 : (payLast10x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 4 := by decide +kernel
theorem last10Read5 : (payLast10x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 5 := by decide +kernel
theorem last10Read6 : (payLast10x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 6 := by decide +kernel
theorem last10Read7 : (payLast10x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 7 := by decide +kernel
theorem last10Read8 : (payLast10x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 8 := by decide +kernel
theorem last10Read9 : (payLast10x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 9 := by decide +kernel
theorem last10Read10 : (payLast10x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 10 := by decide +kernel
theorem last10Read11 : (payLast10x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 11 := by decide +kernel
theorem last10Read12 : (payLast10x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 12 := by decide +kernel
theorem last10Read13 : (payLast10x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 13 := by decide +kernel
theorem last10Read14 : (payLast10x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 14 := by decide +kernel
theorem last10Read15 : (payLast10x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 15 := by decide +kernel
theorem last10Read16 : (payLast10x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 16 := by decide +kernel
theorem last10Read17 : (payLast10x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 17 := by decide +kernel
theorem last10Read18 : (payLast10x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 18 := by decide +kernel
theorem last10Read19 : (payLast10x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 19 := by decide +kernel
theorem last10Read20 : (payLast10x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 20 := by decide +kernel
theorem last10Read21 : (payLast10x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 21 := by decide +kernel
theorem last10Read22 : (payLast10x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 22 := by decide +kernel
theorem last10Read23 : (payLast10x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 23 := by decide +kernel
theorem last10Read24 : (payLast10x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 24 := by decide +kernel
theorem last10Read25 : (payLast10x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(10:ℤ)))) 25 := by decide +kernel

theorem last10 : End Tilt.tilt (-(10:ℤ)) payLast10 := by
  unfold End payLast10
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last10Read0
  · exact last10Read1
  · exact last10Read2
  · exact last10Read3
  · exact last10Read4
  · exact last10Read5
  · exact last10Read6
  · exact last10Read7
  · exact last10Read8
  · exact last10Read9
  · exact last10Read10
  · exact last10Read11
  · exact last10Read12
  · exact last10Read13
  · exact last10Read14
  · exact last10Read15
  · exact last10Read16
  · exact last10Read17
  · exact last10Read18
  · exact last10Read19
  · exact last10Read20
  · exact last10Read21
  · exact last10Read22
  · exact last10Read23
  · exact last10Read24
  · exact last10Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last10
