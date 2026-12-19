import TriClipRaw

/-! Normalization of all admissibility conditions. The physical support
test moves together with the atom and its row. -/
noncomputable section
namespace EdenTri.Clip
open Paid
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 4500000

variable {i j : Row} {l r : Option Row} {a b : Atm} {W : Two} {x : ℤ} {η ε lam : ℝ}

theorem strong_shift (s : ℤ) (q : Strong i a) :
    Strong (shift s i) (shiftAtm01 s a) := by
  rcases q with eq|⟨p,rfl,h⟩
  · exact Or.inl eq
  · exact Or.inr ⟨(s+p.1,p.2),rfl,by simp only [shift]; omega⟩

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
    exact ⟨q.1,q.2.imp (strong_shift s) ((shift_presence s i t.h).mpr)⟩

theorem pair_shift (s : ℤ) (ok : PairOK i j l r a b) :
    PairOK (shift s i) (shift s j) (shiftExt s l) (shiftExt s r)
      (shiftAtm01 s a) (shiftAtm01 s b) := by
  refine ⟨ok.left,ok.right,side_shift s ok.lSide,side_shift s ok.rSide,?_,?_,?_⟩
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
    fun v u e ↦ (ok.common u v e.symm).symm⟩

theorem shift_origin (i : Row) : shift (-i.h) i = ⟨0,i.m⟩ := by simp [shift]

theorem shift_relative (i j : Row) : shift (-j.h) i = ⟨-(j.h-i.h),i.m⟩ := by
  unfold shift
  congr 1
  omega

theorem end_normal (test : ∀ m l a, EdgeOK ⟨0,m⟩ l a →
    edgeValue G edge01 ⟨0,m⟩ l a ≤ η) : EndTests G edge01 η := by
  intro i l a ok
  have move := edge_shift_ok (-i.h) ok
  rw [← edgeValue_shift (-i.h),shift_origin]
  rw [shift_origin] at move
  exact test _ _ _ move

def PairAt (W : Two) (ε lam : ℝ) (d : ℤ) (m n : ℕ) : Prop :=
  ∀ l r a b, PairOK ⟨-d,m⟩ ⟨0,n⟩ l r a b →
    pairValue G join01 edge01 ⟨-d,m⟩ ⟨0,n⟩ l r a b ≤
      ε + lam * allowance G W ⟨-d,m⟩ ⟨0,n⟩ l r a b

theorem pair_normal (hw : ShiftProfit W)
    (test : ∀ (d : ℤ) (m n : ℕ), 0 ≤ d → m ≤ 2 → n ≤ 2 → (d = 0 → m ≤ n) →
      PairAt W ε lam d m n) :
    PairTests G join01 W edge01 ε lam := by
  have dir (i j : Row) (l r : Option Row) (a b : Atm) (ok : PairOK i j l r a b)
      (hi : i.h ≤ j.h) (hm : i.h = j.h → i.m ≤ j.m) :
      pairValue G join01 edge01 i j l r a b ≤ ε + lam * allowance G W i j l r a b := by
    have move := pair_shift (-j.h) ok
    rw [← pairValue_shift (-j.h),← allowance_shift hw (-j.h)]
    rw [shift_relative,shift_origin] at move ⊢
    exact test (j.h-i.h) i.m j.m (by omega) ok.left ok.right (by omega) _ _ _ _ move
  intro i j l r a b ok
  by_cases hi : i.h < j.h ∨ (i.h=j.h ∧ i.m≤j.m)
  · exact dir i j _ _ _ _ ok (by omega) (by omega)
  rw [pairValue_flip,allowance_flip]
  exact dir j i _ _ _ _ (pair_flip ok) (by omega) (by omega)

theorem raise_dense (lo : i.h ≤ x) (u : SideOK i l a) :
    SideOK ⟨x,0⟩ l a := by
  cases l with
  | none => exact u
  | some t =>
    refine ⟨u.1,u.2.imp_right ?_⟩
    intro k
    unfold Row.owns at k
    simp only [Row.owns,Nat.cast_zero,sub_zero]
    omega

theorem gap_dense {d e : ℤ} {m n : ℕ} (lo : 0 < e) (hi : e ≤ d)
    (ok : PairOK ⟨-d,m⟩ ⟨0,n⟩ l r a b) :
    PairOK ⟨-e,0⟩ ⟨0,n⟩ l r a b := by
  refine ⟨show 0≤(2:ℕ) by decide,ok.right,raise_dense (by simp only; omega) ok.lSide,
    ok.rSide,fun nz ↦ (nz rfl).elim,?_,fun nz ↦ (nz rfl).elim⟩
  intro h
  exact Or.inr ((ok.rNeed h).resolve_left (fun u ↦ by simp only [Row.owns] at u; omega))

theorem pair_through17 (hw : ShiftProfit W)
    (test : ∀ (d : ℤ) (m n : ℕ), 0 ≤ d → d ≤ 17 → m ≤ 2 → n ≤ 2 →
      (d=0 → m≤n) → (d=17 → m=0) → PairAt W ε lam d m n) :
    PairTests G join01 W edge01 ε lam := by
  refine pair_normal hw ?_
  intro d m n lo hm hn h
  by_cases hd : d < 17
  · exact test d m n lo (by omega) hm hn h (by omega)
  have hd' : 17 ≤ d := by omega
  intro l r a b ok
  have c := test 17 0 n (by decide) le_rfl (by decide) hn (by omega) (by omega)
    l r a b (gap_dense (by decide) hd' ok)
  have eq := contact_stable (i:=⟨-d,m⟩) (k:=⟨-17,0⟩) (j:=⟨0,n⟩)
    (by simp only; omega) le_rfl rfl
  have eq' : contact G join01 edge01 ⟨-d,m⟩ ⟨0,n⟩ = contact G join01 edge01 ⟨-17,0⟩ ⟨0,n⟩ :=
    funext fun u ↦ funext (eq u)
  rw [allowance_stable W (k:=⟨-17,0⟩) (by simp only; omega) (by decide) rfl]
  unfold pairValue
  rw [eq']
  exact c

end EdenTri.Clip
#print axioms EdenTri.Clip.pair_normal
#print axioms EdenTri.Clip.end_normal
#print axioms EdenTri.Clip.gap_dense
#print axioms EdenTri.Clip.pair_through17
