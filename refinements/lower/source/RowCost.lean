import ReverseFace
import Jumps

/-! Compute the finite one-sided cost directly from the three tables.
The rounding statements use mathematical ceiling even for signed terms. -/
noncomputable section
namespace EdenLower

def atRim (k : ℕ) : Fin (6+k) := ⟨5+k, by omega⟩

def rowCost (g : Tables) (k : ℕ) (x : Word k) (j : Fin (6+k)) : ℝ :=
  (⌈eastCost g k x j⌉ : ℝ) +
    (if j.val < 5+k then vertCost g k x j (digit x (j.val+1)) else 0) +
    (if 0 < j.val then vertCost g k x j (digit x (j.val-1)) else 0)

def chargeIn (R : Tables) (k : ℕ) (x : Word k) : ℝ :=
  if 0 < k ∧ k < 5 then R k x / 2 else 0

def costOf (g f R : Tables) : Costs := fun k x t ↦
  (∑ j, rowCost g k x j) + f k x - (⌊EdenRational.rate * g k x⌋ : ℝ) +
    (⌈chargeIn R k x⌉ : ℝ) + 2 * vertCost g k x (atRim k) t

variable {ι : Type} [AddCommGroup ι] (u : ι)

def insideRow (g : Tables) (h : Profile ι) (k : ℕ) (a : ι) (j : Fin (6+k)) : ℝ := by
  classical
  let i := a + j.val • u
  exact (contribution u g (Function.update h i (h i+1)) k a - contribution u g h k a) +
    (if j.val < 5+k then exterior u g h k a i (i+u) else 0) +
    (if 0 < j.val then exterior u g h k a i (i-u) else 0)

theorem inside_estimate (g : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u)) :
    (∑ j : Fin (6+k), insideRow u g h k a j) ≤
      weight u h (6+k) a * ∑ j, rowCost g k (code u h k a) j := by
  classical
  have hw := weight_nonneg u h (6+k) a
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j _
  unfold insideRow rowCost
  dsimp only
  rw [mul_add,mul_add]
  refine add_le_add (add_le_add ?_ ?_) ?_
  · exact (east_bound u g h k a j inj).trans
      (mul_le_mul_of_nonneg_left (Int.le_ceil _) hw)
  · split
    next hj =>
      let y : Fin (6+k) := ⟨j.val+1,by omega⟩
      have eq : a+j.val • u+u = a+y.val • u := by
        dsimp [y]
        rw [add_smul,one_smul]; abel
      have tn : digit (code u h k a) (j.val+1) = code u h k a y :=
        dif_pos (by omega)
      rw [eq,tn,exterior_low u g h k a j inj _ (row_le_top u h k a y)]
      exact le_rfl
    next => simp
  · split
    next hj =>
      let y : Fin (6+k) := ⟨j.val-1,by omega⟩
      have eq : a+j.val • u-u = a+y.val • u := by
        rw [show j.val = y.val+1 by dsimp [y]; omega,add_smul,one_smul]
        abel
      have tn : digit (code u h k a) (j.val-1) = code u h k a y :=
        dif_pos (by omega)
      rw [eq,tn,exterior_low u g h k a j inj _ (row_le_top u h k a y)]
      exact le_rfl
    next => simp

theorem residual_charge (R : Tables) (h : Profile ι) (k : ℕ) (a : ι) :
    residual u R h k a / 2 =
      weight u h (6+k) a * chargeIn R k (code u h k a) := by
  unfold residual chargeIn
  split
  · rw [contribution]; ring
  · ring

variable [Fintype ι]

theorem face_eq (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u)) :
    face u g f R h k a = (∑ j : Fin (6+k), insideRow u g h k a j) +
      weight u h (6+k) a * (f k (code u h k a) - EdenRational.rate * g k (code u h k a) +
        chargeIn R k (code u h k a)) +
      2 * exterior u g h k a (a+(5+k) • u) (a+(6+k) • u) := by
  classical
  rw [face,charge,wall_window u g h k a inj,residual_charge,at_end]
  unfold flux insideRow
  dsimp only
  simp only [contribution]
  ring

theorem face_estimate (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u))
    (t : ℕ) (z : ℝ)
    (hx : exterior u g h k a (a+(5+k) • u) (a+(6+k) • u) =
      weight u h (6+k) a * (vertCost g k (code u h k a) (atRim k) t + z)) :
    face u g f R h k a ≤ weight u h (6+k) a *
      (costOf g f R k (code u h k a) t + 2 * z) := by
  rw [face_eq u g f R h k a inj, hx]
  have hw := weight_nonneg u h (6+k) a
  have i := inside_estimate u g h k a inj
  have x := mul_le_mul_of_nonneg_left (Int.floor_le (EdenRational.rate * g k (code u h k a))) hw
  have y := mul_le_mul_of_nonneg_left (Int.le_ceil (chargeIn R k (code u h k a))) hw
  unfold costOf
  linarith only [i,x,y]

theorem face_at_most (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u))
    (le : lastHeight u h k a ≤ top u h k a) :
    face u g f R h k a ≤ weight u h (6+k) a *
      costOf g f R k (code u h k a) (outside u h k a) := by
  have e := exterior_low u g h k a (atRim k) inj (a+(6+k) • u) le
  have x := face_estimate u g f R h k a inj (outside u h k a) 0 (by rw [add_zero]; exact e)
  simpa only [mul_zero,add_zero] using x

end EdenLower
end
#print axioms EdenLower.inside_estimate
#print axioms EdenLower.face_estimate
#print axioms EdenLower.face_at_most
