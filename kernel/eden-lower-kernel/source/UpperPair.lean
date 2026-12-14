import UpperBellman

/-! A policy and its vertical mirror have a common first-step estimate. -/
open Set MeasureTheory Real OAI.PlanarFPP EdenAxis
noncomputable section
namespace EdenUpper

def obeys (G : Set Vertex → ℝ) : Prop :=
  ∀ (m : ℕ) (B : Set Vertex) (a : Fin m → Move) (C : Fin m → Set Vertex),
    (∀ i, (a i).src ∈ B) → Function.Injective a → (∀ i, (C i).Nonempty) →
    (∀ i, C i ⊆ insert (a i).dst B) → (m : ℝ) * G B ≤ 1 + ∑ i, G (C i)

def mirror (y : ℤ) (v : Vertex) : Vertex := (v.1,y+y-v.2)

def reverseV : Step → Step
  | .east => .east
  | .west => .west
  | .north => .south
  | .south => .north

def reflect (y : ℤ) (a : Move) : Move := ⟨mirror y a.src,reverseV a.dir⟩

lemma reflect_dst (y : ℤ) (a : Move) : (reflect y a).dst = mirror y a.dst := by
  obtain ⟨⟨x,z⟩,s⟩ := a
  cases s <;> simp [reflect,reverseV,mirror,Move.dst,Step.delta] <;> omega

lemma reflect_inj (y : ℤ) : Function.Injective (reflect y) := by
  suffices Function.Involutive (reflect y) from this.injective
  rintro ⟨⟨x,z⟩,s⟩
  cases s <;> simp [reflect,mirror,reverseV]

def paired (q : Vertex) (y : ℤ) (B : Set Vertex) :=
  (value q B + value q (mirror y '' B)) / 2

lemma value_obeys (q : Vertex) : obeys (value q) := by
  intro m B a C src inj fresh keep
  simpa only [Fintype.card_fin] using bellman q src inj fresh keep

lemma paired_obeys (q : Vertex) (y : ℤ) : obeys (paired q y) := by
  intro m B a C src inj fresh keep
  have p := value_obeys q m B a C src inj fresh keep
  have r := value_obeys q m (mirror y '' B) (fun i ↦ reflect y (a i))
    (fun i ↦ mirror y '' (C i)) (fun i ↦ ⟨_,src i,rfl⟩)
    ((reflect_inj y).comp inj) (fun i ↦ (fresh i).image _) (by
      intro i
      rw [reflect_dst,← image_insert_eq]
      exact Set.image_mono (keep i))
  unfold paired
  rw [← Finset.sum_div,Finset.sum_add_distrib]
  linarith only [p,r]

lemma one_move {G : Set Vertex → ℝ} (h : obeys G) {B C : Set Vertex} (a : Move)
    (src : a.src ∈ B) (fresh : C.Nonempty) (keep : C ⊆ insert a.dst B) :
    G B ≤ 1 + G C := by
  simpa using h 1 B (fun _ ↦ a) (fun _ ↦ C) (fun _ ↦ src)
    (fun _ _ _ ↦ Subsingleton.elim _ _) (fun _ ↦ fresh) (fun _ ↦ keep)

/-- The four initial eastward moves retain five consecutive occupied sites. -/
def row (x y : ℤ) (m : ℕ) : Set Vertex := {v | x ≤ v.1 ∧ v.1 ≤ x+m ∧ v.2 = y}

theorem warmup {G : Set Vertex → ℝ} (h : obeys G) (x y : ℤ) (m : ℕ) :
    G {(x,y)} ≤ m + G (row x y m) := by
  induction m with
  | zero =>
    have eq : row x y 0 = {(x,y)} := by
      ext z
      simp only [row,mem_ofPred_eq,mem_singleton_iff,Prod.ext_iff,Nat.cast_zero,add_zero]
      omega
    rw [eq,Nat.cast_zero,zero_add]
  | succ m ih =>
    let a : Move := ⟨(x+m,y),.east⟩
    have le : G (row x y m) ≤ 1 + G (row x y (m+1)) := by
      refine one_move h a ?_ ⟨(x,y),?_⟩ ?_
      · simp [row,a]
      · simp [row]
        omega
      · rintro ⟨u,v⟩ hv
        simp only [row,mem_ofPred_eq,mem_insert_iff,Prod.ext_iff,a,Move.dst,
          Step.delta,Prod.fst_add,Prod.snd_add] at *
        omega
    push_cast
    linarith only [ih,le]

theorem paired_start (q : Vertex) (x y : ℤ) :
    value q {(x,y)} ≤ 4 + paired q y (row x y 4) := by
  have h := warmup (paired_obeys q y) x y 4
  have eq : paired q y {(x,y)} = value q {(x,y)} := by
    simp [paired,mirror]
  rw [eq] at h
  norm_num at h
  exact h

lemma paired_end (q : Vertex) (y : ℤ) {B : Set Vertex} {v : Vertex} (hv : v ∈ B) :
    paired q y B ≤ (value q {v} + value q {mirror y v}) / 2 := by
  apply div_le_div_of_nonneg_right _ (by norm_num)
  exact add_le_add (value_antitone q (Set.singleton_nonempty _) (Set.singleton_subset_iff.mpr hv))
    (value_antitone q (Set.singleton_nonempty _) (Set.singleton_subset_iff.mpr ⟨v,hv,rfl⟩))

end EdenUpper
end
