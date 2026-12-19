import SepRay

/-! Conditioning on the central seam and applying the two directed projections. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 10000


theorem window_central {d m n : ℕ} (h : Raw.central d m n)
    (sz : Size d m n) (all : Covered d m n) :
    Clip.PairWindow W eps fee d m n := by
  intro z δ a s w δ' b t x y ok
  obtain ⟨l,hl,am,ld,_,lw,la⟩ := reconstruct z δ a s x.2.2.1 x.2.2.2.1 x.2.2.2.2.1
  obtain ⟨r,hr,bm,rd,_,rw,ra⟩ := reconstruct w δ' b t y.2.2.1 y.2.2.2.1 y.2.2.2.2.1
  rw [lw,la,rw,ra] at ok ⊢
  rw [← am,← ld] at x
  rw [← bm,← rd] at y
  obtain ⟨g,ch,u,v⟩ := choose (d:=d) x y ok
  obtain ⟨rs,R⟩ := all g ch
  exact lift_sign (left d m) (right n) _ _ (by simp [left]) (by simp [right]) _ _
    (entry d m n) (entry_bounded sz) (contact_entry h.1)
    (signs hl hr (R.near l hl z u) (R.far r hr w v))

def Checks := ∀ d m n : ℕ, Raw.central d m n → Size d m n ∧ Covered d m n

theorem checked (ok : Checks) : Windows := by
  intro d m n hd hi hm hn ho hs
  lift d to ℕ using hd
  have c : Raw.central d m n := ⟨by omega,hm,hn,by simpa using ho,by omega⟩
  exact window_central c (ok _ _ _ c).1 (ok _ _ _ c).2

theorem from_checks (ok : Checks) : (401428788382:ℝ)/10^12 ≤ EdenAxis.mu :=
  sharpen (checked ok)

end EdenTri.GridFee
#print axioms EdenTri.GridFee.window_central
#print axioms EdenTri.GridFee.from_checks
