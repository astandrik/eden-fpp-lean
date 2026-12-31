import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last11Read0 : (payLast11x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 0 := by decide +kernel
theorem last11Read1 : (payLast11x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 1 := by decide +kernel
theorem last11Read2 : (payLast11x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 2 := by decide +kernel
theorem last11Read3 : (payLast11x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 3 := by decide +kernel
theorem last11Read4 : (payLast11x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 4 := by decide +kernel
theorem last11Read5 : (payLast11x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 5 := by decide +kernel
theorem last11Read6 : (payLast11x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 6 := by decide +kernel
theorem last11Read7 : (payLast11x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 7 := by decide +kernel
theorem last11Read8 : (payLast11x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 8 := by decide +kernel
theorem last11Read9 : (payLast11x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 9 := by decide +kernel
theorem last11Read10 : (payLast11x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 10 := by decide +kernel
theorem last11Read11 : (payLast11x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 11 := by decide +kernel
theorem last11Read12 : (payLast11x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 12 := by decide +kernel
theorem last11Read13 : (payLast11x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 13 := by decide +kernel
theorem last11Read14 : (payLast11x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 14 := by decide +kernel
theorem last11Read15 : (payLast11x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 15 := by decide +kernel
theorem last11Read16 : (payLast11x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 16 := by decide +kernel
theorem last11Read17 : (payLast11x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 17 := by decide +kernel
theorem last11Read18 : (payLast11x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 18 := by decide +kernel
theorem last11Read19 : (payLast11x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 19 := by decide +kernel
theorem last11Read20 : (payLast11x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 20 := by decide +kernel
theorem last11Read21 : (payLast11x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 21 := by decide +kernel
theorem last11Read22 : (payLast11x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 22 := by decide +kernel
theorem last11Read23 : (payLast11x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 23 := by decide +kernel
theorem last11Read24 : (payLast11x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 24 := by decide +kernel
theorem last11Read25 : (payLast11x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(11:ℤ)))) 25 := by decide +kernel

theorem last11 : End Tilt.tilt (-(11:ℤ)) payLast11 := by
  unfold End payLast11
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last11Read0
  · exact last11Read1
  · exact last11Read2
  · exact last11Read3
  · exact last11Read4
  · exact last11Read5
  · exact last11Read6
  · exact last11Read7
  · exact last11Read8
  · exact last11Read9
  · exact last11Read10
  · exact last11Read11
  · exact last11Read12
  · exact last11Read13
  · exact last11Read14
  · exact last11Read15
  · exact last11Read16
  · exact last11Read17
  · exact last11Read18
  · exact last11Read19
  · exact last11Read20
  · exact last11Read21
  · exact last11Read22
  · exact last11Read23
  · exact last11Read24
  · exact last11Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last11
