import RevPerm0
import RevPerm1
import RevPerm2
import RevPerm3
import RevPerm4
import RevPerm5

namespace EdenReads

def permute (B len x : Nat) := reverse B len x

theorem permute_rep {k : Nat} (x : Nat) (hk : k < 6) :
    Wide.Rep ((EdenBaseFast.cut k+1)^(5+k))
      (permute (EdenBaseFast.cut k+1) (5+k) x)
        (fun j ↦ Wide.lane x (revDigits (EdenBaseFast.cut k+1) (5+k) j)) := by
  have cases5 : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by omega
  rcases cases5 with rfl|rfl|rfl|rfl|rfl|rfl
  · exact reverse_rep (by decide) perm_0 x
  · exact reverse_rep (by decide) perm_1 x
  · exact reverse_rep (by decide) perm_2 x
  · exact reverse_rep (by decide) perm_3 x
  · exact reverse_rep (by decide) perm_4 x
  · exact reverse_rep (by decide) perm_5 x

theorem permute_lane {k j : Nat} (x : Nat) (hk : k < 6)
    (hj : j < (EdenBaseFast.cut k+1)^(5+k)) :
    Wide.lane (permute (EdenBaseFast.cut k+1) (5+k) x) j =
      Wide.lane x (revDigits (EdenBaseFast.cut k+1) (5+k) j) :=
  (permute_rep x hk).atLane j hj

end EdenReads
#check EdenReads.permute_lane
#print axioms EdenReads.permute_lane
