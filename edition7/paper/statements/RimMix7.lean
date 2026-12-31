import W7Core
import Mathlib.Tactic.Ring

/-! The pure step and its three marked constituents give identical
integer masses. This assertion leaves the no-exit test on the original code. -/
namespace Rim7
open Arithmetic1329 Signed1329
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 12000
set_option exponentiation.threshold 512

private def Mix (f : ℤ → ℤ) : Prop :=
  6000000000000 * f 3 = 148135 * f 0 + 173839 * f 1 + 5999999678026 * f 2

private theorem constMix (z : ℤ) : Mix (fun _ => z) := by simp only [Mix]; omega
private theorem addMix {f g : ℤ → ℤ} (hf : Mix f) (hg : Mix g) :
    Mix (fun a => f a + g a) := by simp only [Mix] at *; omega
private theorem subMix {f g : ℤ → ℤ} (hf : Mix f) (hg : Mix g) :
    Mix (fun a => f a - g a) := by simp only [Mix] at *; omega

private theorem mulMix (z : ℤ) {f : ℤ → ℤ} (h : Mix f) :
    Mix (fun a => z * f a) := by
  unfold Mix at *
  rw [mul_left_comm 6000000000000, h]
  ring

private theorem rightMix (z : ℤ) {f : ℤ → ℤ} (h : Mix f) :
    Mix (fun a => f a * z) := by
  simpa only [mul_comm z] using mulMix z h

private theorem extMix (c t : ℤ) : Mix (fun a => Arithmetic1329.ext a c t) := by
  have h1 : Mix (fun a => vertex a 1) := by unfold Mix; decide +kernel
  have h2 : Mix (fun a => vertex a 2) := by unfold Mix; decide +kernel
  change Mix (fun a => D * curve (T c 0) t +
    ((0 + vertex a 1 * T c 1 t) + vertex a 2 * T c 2 t))
  exact addMix (constMix _) (addMix (addMix (constMix 0) (rightMix _ h1)) (rightMix _ h2))

private theorem scan (s : List (ℤ × ℤ)) (f : ℤ → ℤ → ℤ)
    (hf : ∀ i, Mix (fun a => f a i)) (acc : ℤ → ℤ) (h : Mix acc) :
    Mix (fun a => s.foldl (fun x p => x + p.2 * f a p.1) (acc a)) := by
  induction s generalizing acc with
  | nil => exact h
  | cons p _ ih => exact ih _ (addMix h (mulMix p.2 (hf p.1)))

private theorem imageMix (u : ℕ) (p i : ℤ) : Mix (fun a => g u p a i) := by
  have h : ∀ j, Mix (fun a => incoming p a j) :=
    fun j => extMix (j%3) (j/3-p)
  unfold g site
  split
  · exact constMix _
  · split
    · split
      · exact mulMix _ (h _)
      · exact constMix _
    · unfold lin
      exact scan _ (incoming p) h _ (constMix 0)

theorem scalar_mass (u : ℕ) (p t k : ℤ) :
    6000000000000 * law u p 3 t k =
      148135 * law u p 0 t k + 173839 * law u p 1 t k + 5999999678026 * law u p 2 t k := by
  change Mix (fun a => law u p a t k)
  have h := subMix (imageMix u p (3*t)) (imageMix u p (3*(t-1)))
  exact addMix (addMix (mulMix (2*D) h)
    (mulMix (3*eta k 1) (addMix (mulMix D (imageMix u p (3*t+1))) (mulMix (shift 1) h))))
    (mulMix (eta k 2) (addMix (mulMix D (imageMix u p (3*t+2))) (mulMix (shift 2) h)))

#check scalar_mass
#print axioms scalar_mass
end Rim7
