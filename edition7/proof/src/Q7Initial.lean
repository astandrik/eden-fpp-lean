import Q7ClipEdge
import Q7Moment
import Q7TFlat

/-! The artificial rows have no effect on the initial price of a full flat wall.
The elementary second-moment bound suffices at the selected scale. -/
noncomputable section
namespace EdenQuad.Start
open Paid
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000

theorem outside : OuterLaw G edge01 where
  mean := by
    rintro ⟨x,t⟩ h
    change -2 ≤ x at h
    obtain ⟨m,e,_⟩ := free01_checked t
    apply mul_right_cancel₀ den01_real_pos.ne'
    rw [Clip.G_high exterior x t (by simp only [exterior]; omega),
      act_ht01,mean01_shift,m,e,add_zero,ht]
    norm_cast
  zero := by
    rintro ⟨x,t⟩ h
    change -2 ≤ x at h
    exact Clip.edge_first_high exterior x t _ (by simp only [exterior];omega)

theorem remove_head (xs : List Row) :
    price G (exterior :: ground :: xs) = price G (ground :: xs) := by
  unfold price
  rw [ev,ev,ev]
  congr 1
  refine congrArg (ev G xs) ?_
  funext a
  apply act_congr
  intro p hp
  exact outside.mean p.2 (Clip.min_level ground a _ hp)

theorem reverse_price (xs : List Row) : price G xs.reverse = price G xs := by
  have h := stitch glue xs []
  have e : (fun a ↦ join01 a none) = ht := funext fun a ↦
    (glue.symm a none).trans (glue.blank _)
  simp only [both,ev,List.append_nil,e] at h
  rw [price,price,h]

theorem start_equal (n : ℕ) :
    price G (exterior :: (List.replicate (n+1) ground ++ [exterior])) =
      price G (List.replicate (n+1) ground) := by
  rw [List.replicate_succ,List.cons_append,remove_head,← List.cons_append,
      ← List.replicate_succ,← reverse_price,List.reverse_append,List.reverse_singleton,
      List.reverse_replicate,List.singleton_append,List.replicate_succ,remove_head]

theorem initial : price G (exterior ::
    (List.replicate (1000000000000000000+1) ground ++ [exterior])) ≤ 1330000000 := by
  rw [start_equal]
  refine simple_start growth stencilLaw flat _ (by norm_num) ?_
  rw [variance_law]
  norm_num

end EdenQuad.Start
#print axioms EdenQuad.Start.outside
#print axioms EdenQuad.Start.initial
