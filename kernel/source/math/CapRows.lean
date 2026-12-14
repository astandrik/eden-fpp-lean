import UpperChart

/-! Local certificate for the upper endpoint. Each physical directed slot is
counted once. Groups of multiplicity zero need no representatives. -/
namespace EdenCap
open EdenUpper

variable {σ γ : Type}

def GroupRow (sites : σ → Finset Label) (W : σ → ℤ) (i : σ) (s : Finset γ)
    (r : γ → ℕ) (dest : γ → σ) (adv : γ → Bool) : Prop :=
  (1000000000 + ∑ j ∈ s, (r j : ℤ) *
    (W (dest j) - (if adv j then 434953314 else 0) - W i) ≤ 0) ∧
  ∃ a : (j : ↥s) → Fin (r j.val) → Slot,
    (∀ j e, (a j e).site ∈ sites i) ∧
    Function.Injective (fun z : Σ j : ↥s, Fin (r j.val) ↦ a z.1 z.2) ∧
    (∀ j e, Supplied (sites i) (sites (dest j.val)) (if adv j.val then 1 else 0) (a j e))

theorem groupRow_of_targets (sites : σ → Finset Label) (W : σ → ℤ) (i : σ) (s : Finset γ)
    (r : γ → ℕ) (dest : γ → σ) (adv : γ → Bool) (targetAddr : γ → Address)
    (cost : 1000000000 + ∑ j ∈ s, (r j : ℤ) *
      (W (dest j) - (if adv j then 434953314 else 0) - W i) ≤ 0)
    (targets : Function.Injective (fun j : ↥s ↦ targetAddr j.val))
    (slots : ∀ j ∈ s, ∃ f : Fin (r j) → Slot, Function.Injective f ∧
      (∀ e, (f e).site ∈ sites i) ∧ (∀ e, (f e).target = targetAddr j) ∧
      (∀ e, Supplied (sites i) (sites (dest j)) (if adv j then 1 else 0) (f e))) :
    GroupRow sites W i s r dest adv := by
  choose a inj src eq ok using fun j : ↥s ↦ slots j.val j.property
  refine ⟨cost, a, src, ?_, ok⟩
  rintro ⟨j,e⟩ ⟨k,d⟩ h
  change a j e = a k d at h
  have he : j = k := targets ((eq j e).symm.trans ((congrArg Slot.target h).trans (eq k d)))
  subst k
  rw [inj j h]

/-- Every term is an individual arrow. Repetition of a destination is permitted. -/
def Row (sites : σ → Finset Label) (W : σ → ℤ) (i : σ) : Prop :=
  ∃ (m : ℕ) (a : Fin m → Slot) (dest : Fin m → σ) (adv : Fin m → Bool),
    (1000000000 + ∑ e, (W (dest e) - (if adv e then 434953314 else 0) - W i) ≤ 0) ∧
    (∀ e, (a e).site ∈ sites i) ∧ Function.Injective a ∧
    (∀ e, Supplied (sites i) (sites (dest e)) (if adv e then 1 else 0) (a e))

theorem GroupRow.row {sites : σ → Finset Label} {W : σ → ℤ} {i : σ} {s : Finset γ}
    {r : γ → ℕ} {dest : γ → σ} {adv : γ → Bool} (h : GroupRow sites W i s r dest adv) :
    Row sites W i := by
  classical
  obtain ⟨cost, a, src, inj, ok⟩ := h
  let E := Σ j : ↥s, Fin (r j.val)
  let e := (Fintype.equivFin E).symm
  let val (j : γ) : ℤ := W (dest j) - (if adv j then 434953314 else 0) - W i
  refine ⟨Fintype.card E, fun t ↦ a (e t).1 (e t).2, fun t ↦ dest (e t).1.val,
    fun t ↦ adv (e t).1.val, ?_, fun _ ↦ src _ _, inj.comp e.injective, fun _ ↦ ok _ _⟩
  change 1000000000 + ∑ t, val (e t).1.val ≤ 0
  rw [e.sum_comp (fun z : E ↦ val z.1.val), Fintype.sum_sigma]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  have hsum := Finset.sum_finset_coe (fun j ↦ (r j:ℤ)*val j) s
  exact (add_le_add_right hsum.le _).trans cost

/-- A choice of the local witnesses. No rank or dense transition matrix. -/
structure Plan (sites : σ → Finset Label) (W : σ → ℤ) where
  m : σ → ℕ
  a : ∀ i, Fin (m i) → Slot
  dest : ∀ i, Fin (m i) → σ
  adv : ∀ i, Fin (m i) → Bool
  cost : ∀ i, 1000000000 +
    ∑ e, (W (dest i e) - (if adv i e then 434953314 else 0) - W i) ≤ 0
  src : ∀ i e, (a i e).site ∈ sites i
  inj : ∀ i, Function.Injective (a i)
  ok : ∀ i e, Supplied (sites i) (sites (dest i e)) (if adv i e then 1 else 0) (a i e)

theorem plan_of_rows {sites : σ → Finset Label} {W : σ → ℤ} (h : ∀ i, Row sites W i) :
    Nonempty (Plan sites W) := by
  unfold Row at h
  choose m a dest adv cost src inj ok using h
  exact ⟨⟨m,a,dest,adv,cost,src,inj,ok⟩⟩

end EdenCap
