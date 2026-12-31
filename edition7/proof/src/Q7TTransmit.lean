import Q7TCashVector
import Q7Step

/-! Extend every checked probe to arbitrary translations on the two sides.
The first table is the transferred charge. The second is only a common
lower comparison for the two orientations. -/
noncomputable section
namespace EdenQuad.Cash
open Paid
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 16000

theorem translation (k : Bool) (i : ℤ) (a b : Atm) :
    lookup k (shiftAtm01 i a) (shiftAtm01 i b) = lookup k a b := by
  rcases a with _|⟨a,s⟩ <;> rcases b with _|⟨b,t⟩ <;>
    simp [lookup,shiftAtm01]

theorem after (k : Bool) (x y : ℤ) (t : Fin 4) (b : Atm) (h : x ≤ y) :
    lookup k b (some (x,t)) ≤ lookup k b (some (y,t)) := by
  linarith only [(profit k).symm (some (x,t)) b,(profit k).symm (some (y,t)) b,
    before k x y t b h]

theorem const_lift (u : Msk) (a : Atm) (c : ℝ) :
    act (lift u 0 a) (fun _ ↦ c) = c := by
  have e : cls ⟨0,u.val⟩ = u := by fin_cases u <;> rfl
  simpa only [G,e] using act_const growth ⟨0,u.val⟩ a c

theorem supported (u : Msk) (p : Pt) (h : p.1 ≤ 13)
    (q : ℝ × Pt) (hq : q ∈ lift u 0 (some p)) : -2 ≤ q.2.1 ∧ q.2.1 ≤ 22 := by
  rw [lift,raw01_zero] at hq
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hq
  exact span u p h v hv

abbrev W : Two := lookup false


theorem transpose (u v : Weights) (f : Two) :
    act u (fun a ↦ act v (f a)) = act v (fun b ↦ act u (fun a ↦ f a b)) := by
  induction u with
  | nil =>
    have q : act v (fun _ ↦ 0) = 0 := by simp [act]
    simp only [act,List.map_nil,List.sum_nil]
    exact q.symm
  | cons p u ih =>
    have h (g : Atm → ℝ) :
        act (p::u) g = p.1*g (some p.2) + act u g := by simp [act]
    simp only [h,act_add,act_mul,ih]


end EdenQuad.Cash
#print axioms EdenQuad.Cash.translation
#print axioms EdenQuad.Cash.transpose
