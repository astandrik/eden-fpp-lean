import Q7ClipRaw

/-! Normalization of all admissibility conditions. The physical support
test moves together with the atom and its row. -/
noncomputable section
namespace EdenQuad.Clip
open Paid
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 4500000

variable {i j : Row} {l r : Option Row} {a b : Atm} {W : Two} {x : ℤ} {η ε lam : ℝ}

theorem strong_shift (s : ℤ) (q : Strong i a) :
    Strong (shift s i) (shiftAtm01 s a) := by
  rcases q with eq|⟨p,rfl,h⟩
  · exact Or.inl eq
  · refine Or.inr ⟨(s+p.1,p.2),rfl,?_⟩
    simp only [shift]
    by_cases m : i.m = 3 <;> simp only [m,if_true,if_false] at h ⊢ <;> omega

theorem rear_shift (s : ℤ) (q : Rear i j l) :
    Rear (shift s i) (shift s j) (shiftExt s l) := by
  intro m h
  obtain ⟨x,rfl,k⟩ := q m (by simp only [shift] at h;omega)
  exact ⟨shift s x,rfl,by simp only [shift];omega⟩

theorem donor_shift (s : ℤ) (q : Donor x l a) :
    Donor (s+x) (shiftExt s l) (shiftAtm01 s a) := by
  obtain ⟨t,e,own,q⟩ := q
  subst l
  exact ⟨shift s t,rfl,(shift_presence s _ _).mpr own,strong_shift s q⟩

theorem side_shift (s : ℤ) (q : SideOK i l a) :
    SideOK (shift s i) (shiftExt s l) (shiftAtm01 s a) := by
  cases l with
  | none =>
    change a=none at q
    subst a
    rfl
  | some t =>
    refine ⟨q.1,q.2.imp (strong_shift s) ?_⟩
    intro h
    by_cases m : t.m = 3
    · simp only [shift,m,if_pos] at h ⊢
      omega
    · simp only [if_neg m] at h
      rw [if_neg (show (shift s t).m ≠ 3 from m)]
      exact (shift_presence s i t.h).mpr h

theorem pair_shift (s : ℤ) (ok : PairOK i j l r a b) :
    PairOK (shift s i) (shift s j) (shiftExt s l) (shiftExt s r)
      (shiftAtm01 s a) (shiftAtm01 s b) := by
  refine ⟨ok.left,ok.right,side_shift s ok.lSide,side_shift s ok.rSide,?_,?_,?_,rear_shift s ok.lRear,rear_shift s ok.rRear⟩
  · intro h
    exact (ok.lNeed h).imp ((shift_presence s j i.h).mpr) (donor_shift s)
  · intro h
    exact (ok.rNeed h).imp ((shift_presence s i j.h).mpr) (donor_shift s)
  · intro u v e
    exact (ok.common u v (add_left_cancel (a:=s) e)).imp (donor_shift s) (donor_shift s)

theorem edge_shift_ok (s : ℤ) (ok : EdgeOK i l a) :
    EdgeOK (shift s i) (shiftExt s l) (shiftAtm01 s a) :=
  ⟨ok.bound,side_shift s ok.side,fun m ↦ donor_shift s (ok.need m)⟩

theorem pair_flip (ok : PairOK i j l r a b) : PairOK j i r l b a :=
  ⟨ok.right,ok.left,ok.rSide,ok.lSide,ok.rNeed,ok.lNeed,
    (fun v u e ↦ (ok.common u v e.symm).symm),ok.rRear,ok.lRear⟩

theorem shift_origin (i : Row) : shift (-i.h) i = ⟨0,i.m⟩ := by simp [shift]

theorem shift_relative (i j : Row) : shift (-j.h) i = ⟨-(j.h-i.h),i.m⟩ := by
  unfold shift
  congr 1
  omega

theorem raise_dense (lo : i.h ≤ x) (u : SideOK i l a) :
    SideOK ⟨x,0⟩ l a := by
  cases l with
  | none => exact u
  | some t =>
    refine ⟨u.1,u.2.imp_right ?_⟩
    intro k
    split at k <;> split <;> simp only [Row.owns] at * <;> omega

theorem gap_dense {d e : ℤ} {m n : ℕ} (lo : 0 < e) (hi : e ≤ d)
    (ok : PairOK ⟨-d,m⟩ ⟨0,n⟩ l r a b) :
    PairOK ⟨-e,0⟩ ⟨0,n⟩ l r a b := by
  have no : ¬ Front ⟨-e,0⟩ := by simp [Front]
  refine ⟨show (0:ℕ) ≤ 3 by decide,ok.right,raise_dense (by simp only;omega) ok.lSide,
    ok.rSide,(fun nz ↦ (no nz).elim),?_,(fun nz ↦ (no nz).elim),?_,?_⟩
  · intro h
    exact Or.inr ((ok.rNeed h).resolve_left (fun u ↦ by simp only [Row.owns] at u; omega))
  · simp [Rear]
  · intro h h'
    exact ok.rRear h (by dsimp only at h'; dsimp only; omega)

end EdenQuad.Clip
#print axioms EdenQuad.Clip.pair_shift
#print axioms EdenQuad.Clip.pair_flip
#print axioms EdenQuad.Clip.gap_dense
