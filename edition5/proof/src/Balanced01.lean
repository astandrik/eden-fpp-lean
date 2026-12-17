import SkewBalanced01
import BalanceLaw01
import Glue01
import Inc01
import Gap01

/-! Although the choice of representing weights is not unique, the contact
depends only on the physical distribution and the two signed coordinates. -/
noncomputable section
namespace EdenForty
open Finset Mixture
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 12000

theorem Bal01.add {f g : Atm → ℝ} (a : Bal01 f) (b : Bal01 g) :
    Bal01 (fun x ↦ f x + g x) := by
  intro t
  linarith only [a t, b t]

theorem Bal01.sub {f g : Atm → ℝ} (a : Bal01 f) (b : Bal01 g) :
    Bal01 (fun x ↦ f x - g x) := by
  intro t
  linarith only [a t, b t]

theorem Bal01.scale {f : Atm → ℝ} (a : Bal01 f) (k : ℝ) :
    Bal01 (fun x ↦ k * f x) := by
  intro t
  rw [← mul_add, ← mul_add, a t]

theorem Bal01.sum {α : Type} (s : Finset α) (f : α → Atm → ℝ)
    (h : ∀ i, Bal01 (f i)) : Bal01 (fun x ↦ ∑ i ∈ s, f i x) := by
  intro t
  rw [← sum_add_distrib, ← sum_add_distrib]
  exact sum_congr rfl (fun i _ ↦ h i t)

theorem Bal01.apply (w : Weights) (f : Two)
    (h : ∀ b, Bal01 (fun x ↦ f x b)) : Bal01 (fun x ↦ act w (f x)) := by
  intro t
  rw [← act_add, ← act_add]
  exact congrArg (act w) (funext fun b ↦ h b t)

theorem Bal01.neg {f : Atm → ℝ} (h : Bal01 f) : Bal01 (fun x ↦ -f x) := by
  simpa only [neg_one_mul] using h.scale (-1)

theorem bal01_inc (i k : ℤ) (a : Atm) : Bal01 (inc g01 join01 i k a) :=
  (bal01_g _ (bal01_join a) k).sub (bal01_g _ (bal01_join a) i)

theorem bal01_inc_left (i k : ℤ) (b : Atm) :
    Bal01 (fun a ↦ inc g01 join01 i k a b) := by
  have h : (fun a ↦ inc g01 join01 i k a b) = inc g01 join01 i k b :=
    funext fun a ↦ inc01_symm i k a b
  rw [h]
  exact bal01_inc i k b

theorem bal01_j_left (b : Atm) : Bal01 (fun a ↦ j01 a b) := by
  rw [show (fun a ↦ j01 a b) = fun a ↦ -j01 b a from funext fun a ↦ j01_skew b a]
  exact (bal01_j b).neg

theorem bal01_s_left (i : ℤ) (b : Atm) : Bal01 (fun a ↦ s01 i a b) := by
  rw [show (fun a ↦ s01 i a b) = fun a ↦ -s01 i b a from funext fun a ↦ s01_skew i b a]
  exact (bal01_s i b).neg

theorem bal01_edge (i : ℤ) (a : Atm) : Bal01 (edge01 i a) :=
  (((bal01_inc i (i+1) a).scale 2).add (bal01_s i a)).sub
    ((bal01_g _ (bal01_j a) i).add (Bal01.apply (g01 i a) j01 bal01_j_left))

theorem bal01_edge_left (i : ℤ) (b : Atm) : Bal01 (fun a ↦ edge01 i a b) :=
  (((bal01_inc_left i (i+1) b).scale 2).add (bal01_s_left i b)).sub
    ((Bal01.apply (g01 i b) j01 bal01_j_left).add (bal01_g _ (bal01_j b) i))

theorem bal01_part (i j : ℤ) (a : Atm) : Bal01 (part g01 join01 edge01 i j a) :=
  bal01_g _ ((bal01_edge i a).add ((Bal01.sum (Ioc i j)
    (fun k ↦ inc g01 join01 i k a) (fun k ↦ bal01_inc i k a)).scale 4)) j

theorem bal01_part_left (i j : ℤ) (b : Atm) :
    Bal01 (fun a ↦ part g01 join01 edge01 i j a b) :=
  Bal01.apply (g01 j b) (fun a t ↦ edge01 i a t +
      4 * ∑ k ∈ Ioc i j, inc g01 join01 i k a t)
    (fun t ↦ (bal01_edge_left i t).add ((Bal01.sum (Ioc i j)
      (fun k a ↦ inc g01 join01 i k a t) (fun k ↦ bal01_inc_left i k t)).scale 4))

theorem bal01_contact (i j : ℤ) (a : Atm) :
    Bal01 (contact g01 join01 edge01 i j a) :=
  (bal01_part i j a).add (bal01_part_left j i a)

theorem bal01_contact_left (i j : ℤ) (b : Atm) :
    Bal01 (fun a ↦ contact g01 join01 edge01 i j a b) :=
  (bal01_part_left i j b).add (bal01_part j i b)

end EdenForty
#print axioms EdenForty.bal01_contact
#print axioms EdenForty.bal01_contact_left
