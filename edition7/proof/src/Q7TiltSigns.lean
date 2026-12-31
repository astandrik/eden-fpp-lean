import Q7TiltProjection

/-! Lift the three directed comparisons to arbitrary real-valued contacts
    in the admissible range, with no rounding of a negative term toward zero. -/
noncomputable section
namespace EdenQuad.Tilt
open Paid GridFee
set_option autoImplicit false
set_option maxHeartbeats 7500000
set_option maxRecDepth 18000

theorem lift_sign (i j l r : Row) (p q : Pt) (u : Pt → Pt → ℤ)
    (h : ∀ a b, |u a b| ≤ M)
    (v : ∀ a b, contact G join01 edge01 i j (some a) (some b) * A ≤ (u a b:ℝ))
    (pass : mass l p (fun a ↦ mass r q (u a)) ≤ E*K^2 +
       K * Tri.cross (pack i j l p) (pack j i r q)) :
    pairValue G join01 edge01 i j (some l) (some r) (some p) (some q) ≤
      eps + Tilt.fee * Wallet.six G Gain.charge i j (some l) (some r) (some p) (some q) := by
  have a := projected l r p q _ _ h v
  change pairValue G join01 edge01 i j (some l) (some r) (some p) (some q) * A * K^2 ≤ _ at a
  have z := mul_le_mul_of_nonneg_left (payment i j l r p q) kpos.le
  have adm := mul_le_mul_of_nonneg_right fees_fit (sq_nonneg (K:ℝ))
  have eq : ((62:ℝ)*M/K) * (K:ℝ)^2 = 62*M*K := by
    have kp := kpos.ne'
    field_simp
  have term := (Int.cast_le (R := ℝ)).mpr pass
  push_cast at term
  apply le_of_mul_le_mul_right _ (mul_pos apos (sq_pos_of_pos kpos))
  linarith only [a,z,adm,eq,term]

theorem window_central {d m n : ℕ} (h : Raw.central d m n)
    (sz : Size d m n) (all : Tri.Tests profit tilt) :
    Clip.PairWindow eps Tilt.fee d m n := by
  intro z δ a s w δ' b t x y ok
  obtain ⟨l,hl,am,ld,_,lw,la⟩ := reconstruct z δ a s x.2.2.1 x.2.2.2.1 x.2.2.2.2.1
  obtain ⟨r,hr,bm,rd,_,rw,ra⟩ := reconstruct w δ' b t y.2.2.1 y.2.2.2.1 y.2.2.2.2.1
  rw [lw,la,rw,ra] at ok ⊢
  rw [← am,← ld] at x
  rw [← bm,← rd] at y
  obtain ⟨g,ch,u,v⟩ := choose (d:=d) x y ok
  exact Tilt.lift_sign (left d m) (right n) _ _ _ _
    (entry d m n) (entry_bounded sz) (contact_entry h.1)
    (all d m n h g ch l hl z u r hr w v)

def Windows : Prop :=
  ∀ (d : ℤ) (m n : ℕ), 0 ≤ d → d ≤ 16 → m ≤ 3 → n ≤ 3 →
    (d=0 → m≤n) → (d=16 → m=0) → Clip.PairWindow eps Tilt.fee d m n

theorem checked (sz : ∀ d m n : ℕ, Raw.central d m n → GridFee.Size d m n) (ok : Tri.Tests profit tilt) : Tilt.Windows := by
  intro d m n hd hi hm hn ho hs
  lift d to ℕ using hd
  have c : Raw.central d m n := ⟨by omega,hm,hn,by simpa using ho,by omega⟩
  exact window_central c (sz d m n c) ok

end EdenQuad.Tilt
#print axioms EdenQuad.Tilt.lift_sign
#print axioms EdenQuad.Tilt.checked
