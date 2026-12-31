import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last07Read0 : (payLast07x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 0 := by decide +kernel
theorem last07Read1 : (payLast07x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 1 := by decide +kernel
theorem last07Read2 : (payLast07x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 2 := by decide +kernel
theorem last07Read3 : (payLast07x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 3 := by decide +kernel
theorem last07Read4 : (payLast07x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 4 := by decide +kernel
theorem last07Read5 : (payLast07x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 5 := by decide +kernel
theorem last07Read6 : (payLast07x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 6 := by decide +kernel
theorem last07Read7 : (payLast07x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 7 := by decide +kernel
theorem last07Read8 : (payLast07x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 8 := by decide +kernel
theorem last07Read9 : (payLast07x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 9 := by decide +kernel
theorem last07Read10 : (payLast07x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 10 := by decide +kernel
theorem last07Read11 : (payLast07x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 11 := by decide +kernel
theorem last07Read12 : (payLast07x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 12 := by decide +kernel
theorem last07Read13 : (payLast07x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 13 := by decide +kernel
theorem last07Read14 : (payLast07x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 14 := by decide +kernel
theorem last07Read15 : (payLast07x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 15 := by decide +kernel
theorem last07Read16 : (payLast07x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 16 := by decide +kernel
theorem last07Read17 : (payLast07x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 17 := by decide +kernel
theorem last07Read18 : (payLast07x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 18 := by decide +kernel
theorem last07Read19 : (payLast07x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 19 := by decide +kernel
theorem last07Read20 : (payLast07x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 20 := by decide +kernel
theorem last07Read21 : (payLast07x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 21 := by decide +kernel
theorem last07Read22 : (payLast07x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 22 := by decide +kernel
theorem last07Read23 : (payLast07x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 23 := by decide +kernel
theorem last07Read24 : (payLast07x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 24 := by decide +kernel
theorem last07Read25 : (payLast07x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(7:ℤ)))) 25 := by decide +kernel

theorem last07 : End Tilt.tilt (-(7:ℤ)) payLast07 := by
  unfold End payLast07
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last07Read0
  · exact last07Read1
  · exact last07Read2
  · exact last07Read3
  · exact last07Read4
  · exact last07Read5
  · exact last07Read6
  · exact last07Read7
  · exact last07Read8
  · exact last07Read9
  · exact last07Read10
  · exact last07Read11
  · exact last07Read12
  · exact last07Read13
  · exact last07Read14
  · exact last07Read15
  · exact last07Read16
  · exact last07Read17
  · exact last07Read18
  · exact last07Read19
  · exact last07Read20
  · exact last07Read21
  · exact last07Read22
  · exact last07Read23
  · exact last07Read24
  · exact last07Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last07
