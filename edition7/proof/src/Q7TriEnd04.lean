import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last04Read0 : (payLast04x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 0 := by decide +kernel
theorem last04Read1 : (payLast04x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 1 := by decide +kernel
theorem last04Read2 : (payLast04x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 2 := by decide +kernel
theorem last04Read3 : (payLast04x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 3 := by decide +kernel
theorem last04Read4 : (payLast04x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 4 := by decide +kernel
theorem last04Read5 : (payLast04x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 5 := by decide +kernel
theorem last04Read6 : (payLast04x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 6 := by decide +kernel
theorem last04Read7 : (payLast04x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 7 := by decide +kernel
theorem last04Read8 : (payLast04x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 8 := by decide +kernel
theorem last04Read9 : (payLast04x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 9 := by decide +kernel
theorem last04Read10 : (payLast04x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 10 := by decide +kernel
theorem last04Read11 : (payLast04x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 11 := by decide +kernel
theorem last04Read12 : (payLast04x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 12 := by decide +kernel
theorem last04Read13 : (payLast04x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 13 := by decide +kernel
theorem last04Read14 : (payLast04x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 14 := by decide +kernel
theorem last04Read15 : (payLast04x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 15 := by decide +kernel
theorem last04Read16 : (payLast04x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 16 := by decide +kernel
theorem last04Read17 : (payLast04x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 17 := by decide +kernel
theorem last04Read18 : (payLast04x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 18 := by decide +kernel
theorem last04Read19 : (payLast04x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 19 := by decide +kernel
theorem last04Read20 : (payLast04x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 20 := by decide +kernel
theorem last04Read21 : (payLast04x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 21 := by decide +kernel
theorem last04Read22 : (payLast04x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 22 := by decide +kernel
theorem last04Read23 : (payLast04x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 23 := by decide +kernel
theorem last04Read24 : (payLast04x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 24 := by decide +kernel
theorem last04Read25 : (payLast04x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(4:ℤ)))) 25 := by decide +kernel

theorem last04 : End Tilt.tilt (-(4:ℤ)) payLast04 := by
  unfold End payLast04
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last04Read0
  · exact last04Read1
  · exact last04Read2
  · exact last04Read3
  · exact last04Read4
  · exact last04Read5
  · exact last04Read6
  · exact last04Read7
  · exact last04Read8
  · exact last04Read9
  · exact last04Read10
  · exact last04Read11
  · exact last04Read12
  · exact last04Read13
  · exact last04Read14
  · exact last04Read15
  · exact last04Read16
  · exact last04Read17
  · exact last04Read18
  · exact last04Read19
  · exact last04Read20
  · exact last04Read21
  · exact last04Read22
  · exact last04Read23
  · exact last04Read24
  · exact last04Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last04
