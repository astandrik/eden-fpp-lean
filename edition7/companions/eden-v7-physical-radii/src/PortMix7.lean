import PortSide7

/-! Separate linearity of a contact in the pair of left signals and in the
right signal. Integer coefficients are unrestricted, including the weights. -/
namespace Port7
open Signed1329 Arithmetic1329 Finset
set_option autoImplicit false
set_option maxHeartbeats 4800000
set_option maxRecDepth 30000

namespace Mixing
variable {n : ℕ} {w : ℕ → ℤ}

/-- Scalar relation used to transport an arbitrary weighted sum through the stencil. -/
private def S (n : ℕ) (w : ℕ → ℤ) (x : ℤ) (f : ℕ → ℤ) : Prop :=
  x = ∑ j ∈ range n, w j * f j

private def V (n : ℕ) (w : ℕ → ℤ) (a : Vec) (f : ℕ → Vec) : Prop :=
  ∀ i, S n w (a i) (fun j => f j i)

private theorem zero : S n w 0 (fun _ => 0) := by simp [S]

private theorem plus {a b : ℤ} {f g : ℕ → ℤ} (h : S n w a f) (k : S n w b g) :
    S n w (a+b) (fun j => f j + g j) := by
  unfold S at *
  simp only [h,k,mul_add,sum_add_distrib]

private theorem minus {a b : ℤ} {f g : ℕ → ℤ} (h : S n w a f) (k : S n w b g) :
    S n w (a-b) (fun j => f j - g j) := by
  unfold S at *
  simp only [h,k,mul_sub,sum_sub_distrib]

private theorem left {a : ℤ} {f : ℕ → ℤ} (c : ℤ) (h : S n w a f) :
    S n w (c*a) (fun j => c*f j) := by
  unfold S at *
  rw [h,mul_sum]
  exact sum_congr rfl fun _ _ => mul_left_comm _ _ _

private theorem right {a : ℤ} {f : ℕ → ℤ} (h : S n w a f) (c : ℤ) :
    S n w (a*c) (fun j => f j*c) := by
  unfold S at *
  rw [h,sum_mul]
  exact sum_congr rfl fun _ _ => mul_assoc _ _ _

private theorem choose {a b : ℤ} {f g : ℕ → ℤ} (p : Prop) [Decidable p]
    (h : S n w a f) (k : S n w b g) :
    S n w (if p then a else b) (fun j => if p then f j else g j) := by
  by_cases c : p
  · simpa only [if_pos c] using h
  · simpa only [if_neg c] using k

private theorem fold {α : Type} (l : List α) (a : α → ℤ) (f : ℕ → α → ℤ)
    (h : ∀ k, S n w (a k) (fun j => f j k)) :
    S n w (l.foldl (fun x k => x + a k) 0)
      (fun j => l.foldl (fun x k => x + f j k) 0) := by
  suffices step : ∀ (z : ℤ) (p : ℕ → ℤ), S n w z p →
      S n w (l.foldl (fun x k => x + a k) z)
        (fun j => l.foldl (fun x k => x + f j k) (p j)) from
    step 0 (fun _ => 0) zero
  induction l with
  | nil => exact fun _ _ hz => hz
  | cons k ks ih =>
    intro z p hz
    exact ih (z+a k) (fun j => p j + f j k) (plus hz (h k))

private theorem total (l : List ℤ) (a : Vec) (f : ℕ → Vec)
    (h : V n w a f) : S n w (tot l a) (fun j => tot l (f j)) :=
  fold l a f h

variable {a : Vec} {f : ℕ → Vec}

private theorem matrix (A : List (List ℤ)) (xs : List ℤ) (h : V n w a f) :
    V n w (lin A xs a) (fun j => lin A xs (f j)) := by
  intro i
  unfold lin
  refine fold _ _ _ ?_
  exact fun k => left k.2 (h k.1)

private theorem atSite (u : ℕ) (h : V n w a f) :
    V n w (site u a) (fun j => site u (f j)) := by
  intro i
  unfold site
  exact choose _ zero (choose _ (choose _ (left b (h i)) zero) (matrix (K u) sites h i))

private theorem atKernel (h : V n w a f) :
    V n w (kernel a) (fun j => kernel (f j)) := by
  intro i
  unfold kernel
  refine total _ _ _ fun k => ?_
  refine total _ _ _ fun e => ?_
  exact choose _ zero (left _ (h _))

private theorem atAux (h : V n w a f) :
    V n w (auxAt a) (fun j => auxAt (f j)) := by
  intro i
  unfold auxAt
  refine fold _ _ _ fun p => ?_
  exact left _ (minus (choose _ (h _) zero) (choose _ (h _) zero))

private theorem atDelta (u : ℕ) (z : ℤ) (h : V n w a f) :
    V n w (delta u z a) (fun j => delta u z (f j)) := by
  intro i
  unfold delta
  refine choose _ zero (minus (atSite u h i) ?_)
  refine atSite _ ?_ _
  exact fun k => h _

private theorem horizontal (u : ℕ) (h : V n w a f) :
    V n w (along u a) (fun j => along u (f j)) := by
  intro i
  unfold along
  refine total _ _ _ fun k => ?_
  exact choose _ (plus (atDelta u (1-k) h i) (atDelta u (-1-k) h i)) zero

private theorem vertical (u v : ℕ) (d : ℤ) (h : V n w a f) :
    V n w (across u v d a) (fun j => across u v d (f j)) := by
  intro i
  unfold across
  refine total _ _ _ fun k => ?_
  exact choose _ (atDelta u (d-k) h i) zero

private theorem atTranslate (k : ℤ) (h : V n w a f) :
    V n w (translate k a) (fun j => translate k (f j)) :=
  fun i => minus (h (i+3*k)) (h (i-3*k))

private theorem atScalar (k : ℤ) (h : V n w a f) :
    V n w (scalar k a) (fun j => scalar k (f j)) :=
  fun i => choose (i%3=0) (atTranslate k h i) zero

private theorem atForward (x : List ℤ) (u : ℕ) (h : V n w a f) :
    V n w (forward x u a) (fun j => forward x u (f j)) := by
  intro i
  unfold forward
  refine total _ _ _ fun k => ?_
  exact left (seqVal x k) (minus (atTranslate k (atSite u h) i)
    (atSite u (atTranslate k h) i))

private theorem atRim (y : List ℤ) (u : ℕ) (h : V n w a f) :
    V n w (rim y u a) (fun j => rim y u (f j)) := by
  intro i
  unfold rim
  refine total _ _ _ fun k => ?_
  exact left (seqVal y k) (minus (atScalar k (atKernel (atSite u h)) i)
    (atSite u (atKernel (atScalar k h)) i))

private theorem atOp (x y : List ℤ) (u v : ℕ) (d : ℤ) (h : V n w a f) :
    V n w (op x y u v d a) (fun j => op x y u v d (f j)) := by
  intro i
  have xpart := left b (plus (plus (left 2 (horizontal u h i))
    (left 4 (vertical u v d h i))) (left 4 (matrix (X u) skew h i)))
  exact minus (right (minus xpart (atForward x u h i)) stepUnit) (atRim y u h i)

private theorem mixed (n : ℕ) (w : ℕ → ℤ) (a : ℕ → Vec) :
    V n w (mix n w a) a := fun _ => rfl

private theorem first (x y : List ℤ) (u v : ℕ) (d : ℤ)
    (n : ℕ) (w : ℕ → ℤ) (a o : ℕ → Vec) (c : Vec) :
    sideAt x y u v d (mix n w a) (mix n w o) c =
      ∑ i ∈ range n, w i * sideAt x y u v d (a i) (o i) c := by
  have ha := mixed n w a
  have ho := mixed n w o
  have hl := atAux (atSite u ha)
  change S n w _ (fun i => sideAt x y u v d (a i) (o i) c)
  unfold sideAt
  refine total _ _ _ fun k => ?_
  exact minus (plus (right (ha k) _) (right (left _ (ho k)) _))
    (left _ (plus (right (ho k) _) (left _ (hl k))))

private theorem second (x y : List ℤ) (u v : ℕ) (d : ℤ)
    (m : ℕ) (z : ℕ → ℤ) (a o : Vec) (c : ℕ → Vec) :
    sideAt x y u v d a o (mix m z c) =
      ∑ j ∈ range m, z j * sideAt x y u v d a o (c j) := by
  have hc := atSite v (mixed m z c)
  have hg : V m z (fun i => site v (mix m z c) (i-3*d))
      (fun j i => site v (c j) (i-3*d)) := fun i => hc (i-3*d)
  have hp : V m z (fun i => kernel (site v (mix m z c)) (i-3*d))
      (fun j i => kernel (site v (c j)) (i-3*d)) :=
    fun i => atKernel hc (i-3*d)
  change S m z _ (fun j => sideAt x y u v d a o (c j))
  unfold sideAt
  refine total _ _ _ fun k => ?_
  exact minus (plus (left _ (atOp x y u v d hp k)) (left _ (matrix (Z u) raw hg k)))
    (left _ (plus (left _ (atAux (atSite u hp) k)) (right (hg k) _)))

end Mixing

/-- The two sums can be contracted independently even for signed weights. -/
theorem weighted (x y : List ℤ) (u v : ℕ) (d : ℤ) (n m : ℕ)
    (w z : ℕ → ℤ) (a o c : ℕ → Signed1329.Vec) :
    sideAt x y u v d (mix n w a) (mix n w o) (mix m z c) =
      ∑ i ∈ Finset.range n, w i *
        (∑ j ∈ Finset.range m, sideAt x y u v d (a i) (o i) (c j) * z j) := by
  rw [Mixing.first]
  refine sum_congr rfl fun i _ => ?_
  rw [Mixing.second]
  exact congrArg (w i * ·) (sum_congr rfl fun _ _ => mul_comm _ _)

/-- Multiplying all three inputs by t scales each side by exactly t². -/
theorem scaled (x y : List ℤ) (u v : ℕ) (d t : ℤ) (a o c : Signed1329.Vec) :
    sideAt x y u v d (fun i => t*a i) (fun i => t*o i) (fun i => t*c i) =
      t^2 * sideAt x y u v d a o c := by
  have h := weighted x y u v d 1 1 (fun _ => t) (fun _ => t)
    (fun _ => a) (fun _ => o) (fun _ => c)
  have oneMix (f : Vec) : mix 1 (fun _ => t) (fun _ => f) = fun i => t * f i := by
    funext i
    simp only [mix, Finset.sum_range_one]
  simp only [oneMix, Finset.sum_range_one] at h
  rw [h]
  ring

#check weighted
#check scaled
#print axioms weighted
#print axioms scaled
end Port7
