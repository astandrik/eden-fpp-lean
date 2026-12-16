import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_06_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 105 120 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 112 0 0xc00000003000180000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 112 1 0x600000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 112 2 0x800000000000000000))
private theorem set2_06_00_ok : set2_06_00 = true := by decide +kernel

private def set2_06_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 112 3 0x807000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 112 10 0x820000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 112 11 0x5f000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 112 18 0x7d9000000000000000000))
private theorem set2_06_01_ok : set2_06_01 = true := by decide +kernel

private def set2_06_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 112 19 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 112 26 0x6000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 112 105 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 112 112 0x1d0e00000000000000000))
private theorem set2_06_02_ok : set2_06_02 = true := by decide +kernel

private def set2_06_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 113 106 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 113 109 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 113 114 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 113 117 0x1000000000000000000))
private theorem set2_06_03_ok : set2_06_03 = true := by decide +kernel

private def set2_06_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 113 121 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 113 128 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 121 106 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 121 109 0x1000000000000000000))
private theorem set2_06_04_ok : set2_06_04 = true := by decide +kernel

private def set2_06_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 121 114 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 121 118 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 121 119 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 121 121 0x1000000000000000000))
private theorem set2_06_05_ok : set2_06_05 = true := by decide +kernel

private def set2_06_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 121 128 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 128 107 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 128 108 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 128 110 0x1000000000000000000))
private theorem set2_06_06_ok : set2_06_06 = true := by decide +kernel

private def set2_06_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 128 111 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 128 121 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 128 129 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 128 136 0x1000000000000000000))
private theorem set2_06_07_ok : set2_06_07 = true := by decide +kernel

private def set2_06_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 129 115 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 129 116 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 129 118 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 129 119 0x1000000000000000000))
private theorem set2_06_08_ok : set2_06_08 = true := by decide +kernel

private def set2_06_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 136 116 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 136 119 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 137 115 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 137 118 0x1000000000000000000))
private theorem set2_06_09_ok : set2_06_09 = true := by decide +kernel

private def set2_06_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 144 115 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 145 118 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 151 118 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 152 118 0x1000000000000000000))
private theorem set2_06_10_ok : set2_06_10 = true := by decide +kernel

private def set2_06_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 0 0 0xfffffffffffe00000000007ffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 77 0 3 0xf18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 0 105 0xf9e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 0 112 0x80c800000000000000000))
private theorem set2_06_11_ok : set2_06_11 = true := by decide +kernel

private def set2_06_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 1 0 0x1fffff8000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 1 11 0x600000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 1 105 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 1 112 0x2400000000000000000))
private theorem set2_06_12_ok : set2_06_12 = true := by decide +kernel

private def set2_06_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 2 0 0x6000080000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 2 1 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 2 2 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 2 3 0xe5000000000000000000))
private theorem set2_06_13_ok : set2_06_13 = true := by decide +kernel

private def set2_06_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 2 11 0x9f0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 2 19 0x7c0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 2 26 0x400000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 2 27 0x200000000000000000000))
private theorem set2_06_14_ok : set2_06_14 = true := by decide +kernel

private def set2_06_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 2 66 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 2 105 0x60000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 2 112 0x1670100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 3 1 0x1000300000000000000000))
private theorem set2_06_15_ok : set2_06_15 = true := by decide +kernel

private def set2_06_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 3 3 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 3 10 0x9000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 3 11 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 3 18 0x836000000000000000000))
private theorem set2_06_16_ok : set2_06_16 = true := by decide +kernel

private def set2_06_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 3 26 0x1c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 3 105 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 3 112 0x180200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 3 113 0x1000000000000000000))
private theorem set2_06_17_ok : set2_06_17 = true := by decide +kernel

private def set2_06_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 3 120 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 10 1 0x1000200000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 10 3 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 10 11 0xa000000000000000000))
private theorem set2_06_18_ok : set2_06_18 = true := by decide +kernel

private def set2_06_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 10 18 0x800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 10 19 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 10 26 0x1c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 10 112 0x180000000000000000000))
private theorem set2_06_19_ok : set2_06_19 = true := by decide +kernel

private def set2_06_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 11 1 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 11 10 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 11 11 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 11 18 0x1e000000000000000000))
private theorem set2_06_20_ok : set2_06_20 = true := by decide +kernel

private def set2_06_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 11 26 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 11 105 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 11 112 0x1200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 18 2 0x100000000000000000))
private theorem set2_06_21_ok : set2_06_21 = true := by decide +kernel

private def set2_06_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 18 11 0x5000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 18 19 0x1c000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 18 26 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 18 105 0x100000000000000000))
private theorem set2_06_22_ok : set2_06_22 = true := by decide +kernel

private def set2_06_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 18 113 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 18 120 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 19 18 0x3000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 19 26 0x1c000000000000000000))
private theorem set2_06_23_ok : set2_06_23 = true := by decide +kernel

private theorem join2_06 : ((((set2_06_00 &&
    (set2_06_01 &&
    set2_06_02)) &&
    (set2_06_03 &&
    (set2_06_04 &&
    set2_06_05))) &&
    ((set2_06_06 &&
    (set2_06_07 &&
    set2_06_08)) &&
    (set2_06_09 &&
    (set2_06_10 &&
    set2_06_11)))) &&
    (((set2_06_12 &&
    (set2_06_13 &&
    set2_06_14)) &&
    (set2_06_15 &&
    (set2_06_16 &&
    set2_06_17))) &&
    ((set2_06_18 &&
    (set2_06_19 &&
    set2_06_20)) &&
    (set2_06_21 &&
    (set2_06_22 &&
    set2_06_23))))) = true := by
  simp only [set2_06_00_ok, set2_06_01_ok, set2_06_02_ok, set2_06_03_ok, set2_06_04_ok, set2_06_05_ok, set2_06_06_ok, set2_06_07_ok, set2_06_08_ok, set2_06_09_ok, set2_06_10_ok, set2_06_11_ok, set2_06_12_ok, set2_06_13_ok, set2_06_14_ok, set2_06_15_ok, set2_06_16_ok, set2_06_17_ok, set2_06_18_ok, set2_06_19_ok, set2_06_20_ok, set2_06_21_ok, set2_06_22_ok, set2_06_23_ok, Bool.and_true]

theorem verified2_06 : sliceCheck 2 matrixRows2 group2_06 = true := by
  rw [← quickCheck_eq]
  have h := join2_06
  simp only [set2_06_00, set2_06_01, set2_06_02, set2_06_03, set2_06_04, set2_06_05, set2_06_06, set2_06_07, set2_06_08, set2_06_09, set2_06_10, set2_06_11, set2_06_12, set2_06_13, set2_06_14, set2_06_15, set2_06_16, set2_06_17, set2_06_18, set2_06_19, set2_06_20, set2_06_21, set2_06_22, set2_06_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_06, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_06
