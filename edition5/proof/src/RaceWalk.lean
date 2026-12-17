import RaceBox
import RaceCost

/-! Any short lattice walk to x = n gives a support of no greater price.
Repeated edges only decrease its price. We keep the entire walk inside the box. -/
open OAI.PlanarFPP EdenAxis
noncomputable section
namespace EdenRace

variable {N n k : ℕ} {F : Type} [Fintype F] [DecidableEq F]

lemma box_edge {v : Vertex} (s : Step) (hv : InBox N v) (hx : InBox N (v + s.delta)) :
    s.edge v ∈ boxEdges N := by
  rw [mem_boxEdges]
  cases s
  · exact hv
  · exact hx
  · exact hv
  · exact hx

lemma box_step {v : Vertex} {m : ℕ} (s : Step) (h : m + 1 ≤ N)
    (hv : InBox (N - (m+1)) v) : InBox (N-m) (v + s.delta) := by
  cases s <;> simp only [InBox,Step.delta,Prod.fst_add,Prod.snd_add] at * <;> omega

lemma box_mono {v : Vertex} {M : ℕ} (hm : M ≤ N) (hv : InBox M v) : InBox N v := by
  unfold InBox at *
  omega

lemma price_insert {E : Type} [DecidableEq E] (w : E → ℝ) (e : E) (p : Finset E) :
    price w (insert e p) ≤ max 0 (w e) + price w p := by
  by_cases he : e ∈ p
  · rw [Finset.insert_eq_of_mem he]
    exact le_add_of_nonneg_left (le_max_left _ _)
  · exact (Finset.sum_insert he).le

lemma walk_support (F : Type) [Fintype F] [DecidableEq F] (w : Sample)
    (ds : List Step) (v : Vertex) (len : ds.length ≤ N) (inside : InBox (N-ds.length) v)
    (last : (n : ℤ) ≤ (v + displacement ds).1) :
    ∃ p, (boxGraph N n F).Reach p v ∧
      price (read (index N F) w) p ≤ pathCost (weights w) v ds := by
  induction ds generalizing v with
  | nil =>
    simp only [displacement_nil,add_zero] at last
    exact ⟨∅,.target last,by simp [price,pathCost]⟩
  | cons s ds ih =>
    rw [List.length_cons] at len inside
    rw [displacement_cons,← add_assoc] at last
    have move := box_step s len inside
    have hv := box_mono (Nat.sub_le _ _) inside
    have hx := box_mono (Nat.sub_le _ _) move
    let e : Clock N F := Sum.inl ⟨s.edge v,box_edge s hv hx⟩
    have ha : (boxGraph N n F).arc e v (v + s.delta) := ⟨hv,hx,s,rfl,rfl⟩
    obtain ⟨p,hp,cost⟩ := ih (v + s.delta) (by omega) move last
    refine ⟨insert e p,.step (Finset.mem_insert_self _ _) ha
      (hp.mono (Finset.subset_insert ..)),?_⟩
    rw [pathCost]
    exact (price_insert _ e p).trans (add_le_add le_rfl cost)

theorem walk_route (F : Type) [Fintype F] [DecidableEq F] (size : n+k ≤ N)
    {B : Set Vertex} (origin : 0 ∈ B) (ds : List Step) (hd : ds ∈ walks false n k)
    (w : Sample) :
    ∃ p, (boxGraph N n F).route B p ∧
      price (read (index N F) w) p ≤ pathCost (weights w) 0 ds := by
  have inside : InBox (N-ds.length) 0 := by simp [InBox]
  have last : (n : ℤ) ≤ ((0 : Vertex) + displacement ds).1 := by simp [hd.2.1]
  obtain ⟨p,hp,cost⟩ := walk_support F w ds 0 (hd.1.trans size) inside last
  exact ⟨p,⟨0,origin,hp⟩,cost⟩

lemma box_route (F : Type) [Fintype F] [DecidableEq F] (size : n+k ≤ N)
    {B : Set Vertex} (origin : 0 ∈ B) : ∃ p, (boxGraph N n F).route B p := by
  obtain ⟨ds,hd⟩ := walks_nonempty false n k
  obtain ⟨p,hp,_⟩ := walk_route F size origin ds hd (fun _ ↦ 0)
  exact ⟨p,hp⟩

end EdenRace
end
