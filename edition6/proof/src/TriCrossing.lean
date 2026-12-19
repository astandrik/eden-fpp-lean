import TriPotential

/-! From a total contact budget to the physical plane crossing.
Both rectangle dimensions and all the numerical parameters are variable. -/
noncomputable section
open OAI.PlanarFPP EdenRect Finset
namespace EdenTri
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 18000

variable {T L i : ℕ} {f : Field} {x y z : ℤ}
variable {G : Rule} {I J : Two} {E : Row → Two} {v η : ℝ}

theorem account (n : ℕ) (l r h j c u : ℕ → ℝ) (q : ℝ)
    (first : j 0 = 2*q) (last : j (n+1) = 0)
    (split : ∀ i ≤ n, l i + r i = 4*h i - 2*(j i - j (i+1)))
    (join : ∀ i < n, c i = l i + r (i+1) + 4*u i) :
    4 * ((∑ i ∈ range (n+1), h i) + ∑ i ∈ range n, u i) =
      4*q + l n + r 0 + ∑ i ∈ range n, c i := by
  have a := sum_congr (s₁ := range (n+1)) rfl
    (fun i hi ↦ split i (Nat.lt_succ_iff.mp (mem_range.mp hi)))
  have b := sum_congr (s₁ := range n) rfl (fun i hi ↦ join i (mem_range.mp hi))
  rw [sum_add_distrib,sum_sub_distrib,← mul_sum,← mul_sum,sum_range_sub',
      first,last,sum_range_succ l,sum_range_succ' r] at a
  rw [sum_add_distrib,sum_add_distrib,← mul_sum] at b
  linarith only [a,b]

theorem identity (growth : Growth G) (glue : Glue G I) (ac : Accounting G I J E v)
    (T : ℕ) (f : Field) :
    4 * energy (potential G T) T f =
      4*v + leftEdge G E T f (2*T) + rightEdge G E T f 0 + Total G I E T f := by
  apply account (2*T) (leftEdge G E T f) (rightEdge G E T f)
    (fun i ↦ horizontal (potential G T) f (pos T i)) (flow G J T f)
    (cut G I E T f) (fun i ↦ interior (potential G T) f (pos T i)) v
  · rw [flow,rest_cons f (Nat.zero_le _)]
    exact leftCurrent growth ac _ _
  · rw [flow,west_succ,List.reverse_append,List.reverse_singleton,List.singleton_append,
        rest,Nat.sub_self,seg_nil]
    exact rightCurrent growth ac _ _
  · exact fun _ h ↦ local_balance glue ac f h
  · exact fun _ h ↦ local_pair glue E f h

theorem pos_valid (h : i ≤ 2*T) : inside T (pos T i) := by
  unfold pos inside
  omega

theorem left_bound (growth : Growth G) (edge : Edges G E η) (ok : Valid T L f) :
    leftEdge G E T f (2*T) ≤ η := by
  have m := (ok.1 _ (pos_valid le_rfl)).2.2.1
  rw [leftEdge,rest,Nat.sub_self,seg_nil]
  exact edge_bound growth edge _ m _

theorem right_bound (growth : Growth G) (edge : Edges G E η) (ok : Valid T L f) :
    rightEdge G E T f 0 ≤ η := by
  have m := (ok.1 _ (pos_valid (Nat.zero_le _))).2.2.1
  exact edge_bound growth edge _ m _

theorem start_est (G : Rule) (T L : ℕ) :
    potential G T (start T L).val = price G (List.replicate (2*T+1) ground) := by
  rw [potential,seg_eq]
  congr 1
  change (List.range (2*T+1)).map (fun _ ↦ ground) = _
  rw [List.map_const',List.length_range]

theorem finish_est (growth : Growth G) (s : State T L)
    (hit : ∃ p ∈ sites T s.val, (L:ℤ) ≤ p.1) : (L:ℝ) ≤ potential G T s.val := by
  obtain ⟨p,hp,ge⟩ := hit
  obtain ⟨hn,h⟩ := mem_sites.mp hp
  have hy := (mem_nodes.mp hn).2.2
  obtain ⟨_,maxH,_,_,endM⟩ := s.property.1 p.2 hy
  have hh := (ge.trans h.1).antisymm maxH
  have state : s.val p.2 = ⟨L,0⟩ := by
    have mm := endM hh.symm
    generalize s.val p.2 = a at hh mm ⊢
    cases a
    exact Row.mk.injEq .. |>.mpr ⟨hh.symm,mm⟩
  have mem : (⟨L,0⟩ : Row) ∈ seg s.val (-(T:ℤ)) (2*T+1) := by
    rw [seg_eq, List.mem_map]
    refine ⟨(p.2+T).toNat,List.mem_range.mpr (by omega),?_⟩
    rw [show -(T:ℤ)+((p.2+T).toNat:ℤ) = p.2 by omega]
    exact state
  simpa only [Int.cast_natCast,potential] using
    (finish growth (seg s.val (-(T:ℤ)) (2*T+1)) (L:ℤ) mem)

theorem wall_crossing {r B budget : ℝ} (len : L ≤ 2*T) (hr : 0 < r)
    (growth : Growth G) (glue : Glue G I) (ac : Accounting G I J E v)
    (edge : Edges G E η)
    (startCost : price G (List.replicate (2*T+1) ground) ≤ B)
    (localCost : ∀ f, Valid T L f → Below T L f → Total G I E T f ≤ budget)
    (priceCap : 4*v + 2*η + budget ≤ 4*r) :
    ((L:ℝ)-B)/r ≤ EdenPlane.crossing T L := by
  refine (faster len).flat_bound len hr (F := fun s ↦ potential G T s.val)
    (finish_est growth) ?_ (start T L) (start_sites T L) ((start_est G T L).trans_le startCost)
  intro s miss
  have pen := below_of_miss len s.property miss
  rw [rate_identity _ s pen]
  have bound := identity growth glue ac T s.val
  have ends := add_le_add (left_bound growth edge s.property) (right_bound growth edge s.property)
  linarith only [bound,ends,priceCap,localCost s.val s.property pen]

end EdenTri
#print axioms EdenTri.account
#print axioms EdenTri.identity
#print axioms EdenTri.start_est
#print axioms EdenTri.finish_est
#check EdenTri.wall_crossing
#print axioms EdenTri.wall_crossing
