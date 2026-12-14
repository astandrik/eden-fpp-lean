import ReadFast

namespace EdenReads

set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem disjoint_0 : disjTest 14 5 = true := by decide +kernel
private theorem disjoint_1 : disjTest 9 6 = true := by decide +kernel
private theorem disjoint_2 : disjTest 6 7 = true := by decide +kernel
private theorem disjoint_3 : disjTest 5 8 = true := by decide +kernel
private theorem disjoint_4 : disjTest 4 9 = true := by decide +kernel
private theorem disjoint_5 : disjTest 4 10 = true := by decide +kernel

theorem quick_eq {k : Nat} (hk : k < 6) (x : Nat) :
    fastPerm (EdenBaseFast.cut k+1) (5+k) x = permute (EdenBaseFast.cut k+1) (5+k) x := by
  apply fastPerm_eq
  have hh : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl|rfl
  · exact disjoint_0
  · exact disjoint_1
  · exact disjoint_2
  · exact disjoint_3
  · exact disjoint_4
  · exact disjoint_5

end EdenReads
#print axioms EdenReads.quick_eq
