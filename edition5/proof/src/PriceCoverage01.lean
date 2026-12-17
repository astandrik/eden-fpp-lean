import PriceInclude01
import PriceRoute01

/-! From complete row-mask coverage and all tested nodes to the public contract. -/

namespace EdenPrice
open Cover01
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 3000000

theorem certified_of_coverage (d : ℕ) (A : ℕ → ℕ → ℤ)
    (gs : Groups) (paths : ℕ → Route) (covered : Covered d gs paths)
    (tests : ∀ row ∈ gs.flatten, ∀ k < 156, row.2.2.2.testBit k = true →
      BlockBound d A row.1 row.2.1 k row.2.2.1) :
    Certified g01 d A := by
  intro H a lh uh ha K b lk uk hb
  let h := (H + (d:ℤ) + 70).toNat
  let k := (K + 70).toNat
  have hh : h < 156 + d := by dsimp [h]; omega
  have hk : k < 156 := by dsimp [k]; omega
  have hz : (h : ℤ)-d-70 = H := by dsimp [h]; omega
  have kz : (k : ℤ)-70 = K := by dsimp [k]; omega
  obtain ⟨u,v,hu,hv,row,mem,eh,eu,ev,hit⟩ :=
    locate d gs paths covered h k hh hk ⟨a,ha⟩ ⟨b,hb⟩
  have e := tests row mem k hk hit
  rw [eh,eu,ev] at e
  have bound := descend d A h k u v ⟨a,ha⟩ ⟨b,hb⟩ hu hv e
  unfold LeafBound at bound
  rw [hz,kz] at bound
  exact bound

end EdenPrice

#check EdenPrice.certified_of_coverage
#print axioms EdenPrice.certified_of_coverage
