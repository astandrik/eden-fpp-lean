import StripGeometry

/-! Transport the local inequality to the active slot set. The horizontal
finish can start at any retained site in the front row. -/
noncomputable section
namespace EdenStrip
open OAI.PlanarFPP EdenUpper Set
set_option maxHeartbeats 2600000
set_option maxRecDepth 8192
variable {G : Set Vertex → ℝ} {k y σ j : ℤ} {n : ℕ}

theorem one (h : Obeys k G) {B C : Set Vertex} (a : Move)
    (source : a.src ∈ B) (fresh : C.Nonempty) (keep : C ⊆ insert a.dst B)
    (left : inside k a.src) (right : inside k a.dst) : G B ≤ 1 + G C := by
  simpa using h 1 B (fun _ ↦ a) (fun _ ↦ C) (fun _ ↦ source)
    (fun _ _ _ ↦ Subsingleton.elim _ _) (fun _ ↦ fresh) (fun _ ↦ keep)
    (fun _ ↦ left) (fun _ ↦ right)

theorem finish_from (h : Obeys k G) (at_target : ∀ B, (k+6,j) ∈ B → G B = 0)
    (r : ℕ) (hr : r ≤ 6) (B : Set Vertex) (mem : (k+6-(r:ℤ),j) ∈ B) :
    G B ≤ (r:ℝ) := by
  induction r generalizing B with
  | zero =>
    simp only [Nat.cast_zero,sub_zero] at mem
    rw [at_target B mem]
    simp
  | succ r ih =>
    let v : Vertex := (k+6-((r+1:ℕ):ℤ),j)
    let w : Vertex := (k+6-(r:ℤ),j)
    let a : Move := ⟨v,.east⟩
    have e : a.dst = w := by
      simp [a,v,w,Move.dst,Step.delta,Prod.ext_iff]
      omega
    have left : inside k a.src := by
      simp only [inside,a,v]
      omega
    have right : inside k a.dst := by rw [e]; simp only [inside,w]; omega
    have le : G B ≤ 1 + G {w} :=
      one h a mem (Set.singleton_nonempty w) (by simp [e]) left right
    have rest := ih (by omega) {w} rfl
    push_cast
    linarith only [le,rest]

theorem finish (h : Obeys k G) (at_target : ∀ B, (k+6,j) ∈ B → G B = 0)
    (σ : ℤ) (lo : 128 ≤ n) (hn : n < 16384) :
    G (occupied k j σ n) ≤ 6 := by
  obtain ⟨x,hx,mem⟩ := at_front k j σ lo hn
  have eq : k+6-((6-x:ℕ):ℤ) = k+x := by omega
  have r := finish_from h at_target (6-x) (by omega) (occupied k j σ n) (by rwa [eq])
  exact r.trans (by exact_mod_cast (show 6-x ≤ 6 by omega))

theorem local_row (h : Obeys k G) (y : ℤ) (hs : σ = 1 ∨ σ = -1)
    (lo : 128 ≤ n) (hn : n < 16384) :
    ∑ p ∈ active n, (G (occupied k y σ n) - G (nextSet k y σ n p)) ≤ 1 := by
  classical
  let E := ↥(active n)
  let e : Fin (Fintype.card E) ≃ E := (Fintype.equivFin E).symm
  let a := fun i ↦ move k y σ (e i).val
  let C := fun i ↦ nextSet k y σ n (e i).val
  have inj : Function.Injective a := by
    intro i j eq
    exact e.injective (Subtype.ext (different_moves k y hs n (e i).property (e j).property eq))
  have dest : ∀ i, inside k (a i).dst := by
    intro i
    rw [show (a i).dst = cell k y σ (e i).val.2 from move_dst k y hs (member (e i).property).1]
    exact position_inside ..
  have le := h _ (occupied k y σ n) a C
    (fun i ↦ source_mem k y σ (e i).property) inj
    (fun i ↦ next_nonempty k y σ lo hn (e i).property)
    (fun i ↦ next_keep k y hs hn (e i).property)
    (fun i ↦ position_inside ..) dest
  let f := fun p ↦ G (occupied k y σ n) - G (nextSet k y σ n p)
  have changeIndex : ∑ i, f (e i).val = ∑ p ∈ active n, f p := by
    rw [← Finset.sum_attach (active n) f]
    exact Fintype.sum_equiv e (fun i ↦ f (e i).val) (fun p ↦ f p.val) (by intro i; rfl)
  change ∑ p ∈ active n, f p ≤ 1
  rw [← changeIndex]
  change ∑ i, (G (occupied k y σ n) - G (C i)) ≤ 1
  rw [Finset.sum_sub_distrib, Finset.sum_const,Finset.card_univ,Fintype.card_fin,
    nsmul_eq_mul,sub_le_iff_le_add]
  exact le

end EdenStrip
end

#print axioms EdenStrip.finish
#print axioms EdenStrip.local_row
