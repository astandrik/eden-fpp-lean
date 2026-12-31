import Q7Budget

/-! The lower endpoint for the original undirected lattice with rate-one
exponential edges. The proof uses the full-height five-bin comparison. -/
noncomputable section
namespace EdenQuad.Concrete
set_option autoImplicit false

theorem lower : (40169095996119:ℝ)/10^14 ≤ EdenAxis.mu :=
  Final.reduction (paid _ (Nat.succ_pos _))

end EdenQuad.Concrete
#check EdenQuad.Concrete.lower
#print axioms EdenQuad.Concrete.lower
