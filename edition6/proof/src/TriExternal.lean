import TriAllowed
import TriCrossing

/-! Convert the two exterior messages on a fixed planar wall to a positive
mixture of tested inputs. At most one insertion is removed at a physical end. -/
noncomputable section
namespace EdenTri
open scoped Classical
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000

variable {T L k : ℕ} {f : Field} {z : ℤ} {G : Rule} {E : Row → Two} {η : ℝ}

def includeRow (l : Option Row) (rows : List Row) :=
  match l with
  | none => rows
  | some i => i :: rows

def HasBody (T : ℕ) (f : Field) (z : ℤ) (l : List Row) : Prop :=
  if inside T z then ∃ w, l = (f z) :: w else l = []

theorem left_body (lo : k ≤ 2*T) (f : Field) :
    HasBody T f (pos T k - 2) (west T f (k-1)).reverse := by
  cases k with
  | zero =>
    rw [HasBody,if_neg (by unfold inside pos; omega)]
    rfl
  | succ k =>
    cases k with
    | zero =>
      rw [HasBody,if_neg (by unfold inside pos; omega)]
      rfl
    | succ k =>
      rw [HasBody,if_pos (by unfold inside pos; omega), Nat.add_sub_cancel,
          west_succ,List.reverse_append,List.reverse_singleton,List.singleton_append,
          show pos T (k+1+1) - 2 = pos T k by unfold pos; omega]
      exact ⟨_,rfl⟩

theorem right_body (T k : ℕ) (f : Field) :
    HasBody T f (pos T k) (rest T f k) := by
  by_cases lt : k ≤ 2*T
  · rw [HasBody,if_pos (pos_valid lt),rest_cons f lt]
    exact ⟨_,rfl⟩
  · rw [HasBody,if_neg (by unfold inside pos; omega),rest,
        show 2*T+1-k = 0 by omega,seg_nil]

theorem left_open (le : k ≤ 2*T) (f : Field) :
    (west T f k).reverse =
      includeRow (outer T f (pos T k-1)) (west T f (k-1)).reverse := by
  cases k with
  | zero =>
    rw [outer,if_neg (by unfold inside pos; omega)]
    rfl
  | succ k =>
    rw [west_succ,List.reverse_append,List.reverse_singleton,List.singleton_append,
        outer,if_pos (by unfold inside pos; omega),pos_succ,add_sub_cancel_right,
        Nat.add_sub_cancel]
    rfl

theorem right_open (T k : ℕ) (f : Field) :
    rest T f k = includeRow (outer T f (pos T k)) (rest T f (k+1)) := by
  by_cases lt : k ≤ 2*T
  · rw [outer,if_pos (pos_valid lt),rest_cons f lt]
    rfl
  · rw [outer,if_neg (by unfold inside pos; omega),rest,rest,
        show 2*T+1-k = 0 by omega,show 2*T+1-(k+1)=0 by omega,seg_nil,seg_nil]
    rfl

theorem act_mono_live (w : Weights) (pos : ∀ t ∈ w, 0 ≤ t.1)
    {g h : Atm → ℝ}
    (le : ∀ t ∈ w, 0 < t.1 → g (some t.2) ≤ h (some t.2)) :
    act w g ≤ act w h := by
  induction w with
  | nil => exact le_rfl
  | cons t w ih =>
    have non := pos t (List.mem_cons_self ..)
    have a : t.1 * g (some t.2) ≤ t.1 * h (some t.2) := by
      rcases non.eq_or_lt with e|p
      · simp only [← e,zero_mul,le_refl]
      · exact mul_le_mul_of_nonneg_left (le t (List.mem_cons_self ..) p) p.le
    have b := ih (fun u hu ↦ pos u (List.mem_cons_of_mem _ hu))
      (fun u hu ↦ le u (List.mem_cons_of_mem _ hu))
    simpa only [act,List.map_cons,List.sum_cons] using add_le_add a b

theorem HasBody.mono {rows : List Row} (head : HasBody T f z rows)
    (growth : Growth G) (sf : SupportFloor G) (ok : Valid T L f)
    {u v : Atm → ℝ} (h : ∀ a, RealInput T f z a → u a ≤ v a) :
    ev G rows u ≤ ev G rows v := by
  unfold HasBody at head
  split at head
  · rename_i inn
    obtain ⟨w,eq⟩ := head
    subst rows
    apply ev_mono growth w
    intro a
    apply act_mono_live _ (growth.positive _ _)
    intro t ht hp
    apply h
    rw [RealInput,if_pos inn]
    exact ⟨_,rfl,sf _ (ok.1 z inn).2.2.1 a t ht hp⟩
  · rename_i outside
    subst rows
    exact h none (by rw [RealInput,if_neg outside])

theorem include_ev (G : Rule) (i : Option Row) (l : List Row) (u : Atm → ℝ) :
    ev G (includeRow i l) u = ev G l (fun a ↦ pass G i a u) := by
  cases i <;> rfl

theorem bound_west (growth : Growth G) (sf : SupportFloor G)
    (edges : EndTests G E η) (ok : Valid T L f) :
    leftEdge G E T f (2*T) ≤ η := by
  rw [leftEdge,left_open le_rfl,rest,Nat.sub_self,seg_nil,both,include_ev]
  rw [← ev_const growth (west T f (2*T-1)).reverse η]
  apply (left_body le_rfl f).mono growth sf ok
  intro a h
  rw [show pos T (2*T)=(T:ℤ) by unfold pos; omega] at h ⊢
  exact edges _ _ _ (edge_west ok a h)

theorem bound_east (growth : Growth G) (sf : SupportFloor G)
    (edges : EndTests G E η) (ok : Valid T L f) :
    rightEdge G E T f 0 ≤ η := by
  rw [rightEdge,right_open,both,include_ev]
  rw [← ev_const growth (rest T f (0+1+1)) η]
  apply (right_body T (0+1+1) f).mono growth sf ok
  intro a h
  rw [show pos T (0+1+1) = -(T:ℤ)+2 by unfold pos; omega] at h
  rw [show pos T (0+1) = -(T:ℤ)+1 by unfold pos; omega,
      show pos T 0 = -(T:ℤ) by unfold pos; omega]
  exact edges _ _ _ (edge_east ok a h)

end EdenTri
#print axioms EdenTri.HasBody.mono
#print axioms EdenTri.bound_west
#print axioms EdenTri.bound_east
