import MoreZWords

namespace Tail897
open Arithmetic897 Accelerate897 Memo897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem checkedShifts : (List.range 21).all goodShift = true := by decide +kernel
theorem checkedBank0 : goodBank 0 (rowsZ 0) = true := by decide +kernel
theorem checkedBank1 : goodBank 1 (rowsZ 1) = true := by decide +kernel
theorem checkedBank2 : goodBank 2 (rowsZ 2) = true := by decide +kernel
theorem checkedBank3 : goodBank 3 (rowsZ 3) = true := by decide +kernel
theorem checkedBank4 : goodBank 4 (rowsZ 4) = true := by decide +kernel
theorem checkedBank5 : goodBank 5 (rowsZ 5) = true := by decide +kernel
theorem checkedBank6 : goodBank 6 (rowsZ 6) = true := by decide +kernel
theorem checkedBank7 : goodBank 7 (rowsZ 7) = true := by decide +kernel

theorem checkedAll (v : Nat) (hv : v < 8) : goodBank v (rowsZ v) = true := by
  by_cases h0 : v = 0
  · subst v
    exact checkedBank0
  by_cases h1 : v = 1
  · subst v
    exact checkedBank1
  by_cases h2 : v = 2
  · subst v
    exact checkedBank2
  by_cases h3 : v = 3
  · subst v
    exact checkedBank3
  by_cases h4 : v = 4
  · subst v
    exact checkedBank4
  by_cases h5 : v = 5
  · subst v
    exact checkedBank5
  by_cases h6 : v = 6
  · subst v
    exact checkedBank6
  by_cases h7 : v = 7
  · subst v
    exact checkedBank7
  omega

#print axioms checkedShifts
#print axioms checkedAll
end Tail897
