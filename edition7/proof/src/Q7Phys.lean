import Q7Outer
import Q7Allowed

/-! Physical crossing from the exact four-mask contact budget. No sites
are added to the finite rectangle and the initial physical strip stays flat. -/
noncomputable section
open OAI.PlanarFPP EdenRect Finset
namespace EdenQuad.Phys
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 18000

theorem initial_middle (T : ℕ) :
    seg (initial T) (-(T:ℤ)) (2*T+1) = List.replicate (2*T+1) ground := by
  have same : (List.range (2*T+1)).map (fun k : ℕ ↦ initial T (-(T:ℤ) + k)) =
      (List.range (2*T+1)).map (fun _ ↦ ground) := by
    refine List.map_congr_left ?_
    intro k hk
    have le := List.mem_range.mp hk
    exact initial_in (by unfold inside; omega)
  rw [seg_eq,same,List.map_const',List.length_range]

theorem start_est (G : Rule) (T L : ℕ) :
    potential G (T+1) (start T L).val =
      price G (exterior :: (List.replicate (2*T+1) ground ++ [exterior])) := by
  change potential G (T+1) (initial T) = _
  have fix (y : ℤ) (out : ¬ inside T y) : initial T y = exterior :=
    (start T L).property.fixed y out
  rw [potential,show 2*(T+1)+1=2*T+1+1+1 by omega,seg_cons,seg_snoc,
    show -((T+1:ℕ):ℤ)+1= -(T:ℤ) by omega,initial_middle,
    fix _ (by unfold inside; omega),fix _ (by unfold inside; omega)]

theorem finish_est {G : Rule} {T L : ℕ} (growth : Growth G) (sf : SupportFloor G)
    (s : State T L) (hit : ∃ p ∈ sites T s.val, (L:ℤ) ≤ p.1) :
    (L:ℝ) ≤ potential G (T+1) s.val := by
  obtain ⟨p,hp,ge⟩ := hit
  obtain ⟨hn,h⟩ := mem_sites.mp hp
  have hy := (mem_nodes.mp hn).2.2
  have hi := s.property.fit _ hy
  have hh := ge.trans h.1
  have mem : s.val p.2 ∈ seg s.val (-((T+1:ℕ):ℤ)) (2*(T+1)+1) := by
    rw [seg_eq,List.mem_map]
    refine ⟨(p.2+T+1).toNat,List.mem_range.mpr (by omega),?_⟩
    rw [show -((T+1:ℕ):ℤ)+((p.2+T+1).toNat:ℤ) = p.2 by omega]
  exact le_trans (by exact_mod_cast hh) (finish_row growth sf _ _ hi.2.2.1 mem)

/-- The comparison is with the original, unextended physical crossing. -/
theorem crossing {T L : ℕ} {G : Rule} {I J : Two} {E : Row → Two}
    {v r B budget : ℝ} (len : L ≤ 2*T) (hr : 0 < r)
    (growth : Growth G) (sf : SupportFloor G) (glue : Glue G I)
    (ac : Accounting G I J E v) (edges : OuterLaw G E)
    (startCost : price G (exterior :: (List.replicate (2*T+1) ground ++ [exterior])) ≤ B)
    (localCost : ∀ f, Admissible (T+1) f → Total G I E (T+1) f ≤ budget)
    (priceCap : 4*v + budget ≤ 4*r) :
    ((L:ℝ)-B)/r ≤ EdenPlane.crossing T L := by
  refine (faster len).flat_bound len hr (F := fun s ↦ potential G (T+1) s.val)
    (finish_est growth sf) ?_ (start T L) (start_sites T L) ((start_est G T L).trans_le startCost)
  intro s miss
  have pen := below_of_miss len s.property miss
  refine (rate_le len s pen (potential G (T+1))
    (outer_nonneg growth sf glue edges s.property)).trans ?_
  have eq := identity growth glue ac (T+1) s.val
  obtain ⟨left,right⟩ := zero_ends growth sf edges s.property
  have cap := localCost s.val (admissible s.property)
  linarith only [eq,left,right,cap,priceCap]

end EdenQuad.Phys
#print axioms EdenQuad.Phys.start_est
#print axioms EdenQuad.Phys.finish_est
#check EdenQuad.Phys.crossing
#print axioms EdenQuad.Phys.crossing
