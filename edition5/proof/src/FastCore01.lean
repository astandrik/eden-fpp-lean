import Wave01

/-! Reuse packed words for all translates of a threshold. -/
namespace EdenForty.Packed
open Finset
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 16000

theorem poly_split (x : ℤ) (n m : ℕ) (f : Signal) :
    poly x (n+m) f = poly x n f + radix^(3*n)*poly (x+n) m f := by
  induction n generalizing x with
  | zero => simp [poly]
  | succ n ih =>
    rw [Nat.succ_add, poly_next, ih (x+1), poly_next,
      show 3*n.succ = 3+3*n by omega, pow_add, show x+(n.succ : ℤ)=x+1+n by omega]
    ring

theorem poly_constant (x : ℤ) (n : ℕ) (f : Signal) (z : ℤ)
    (hf : ∀ y : ℤ, ∀ t : Fin 4, x ≤ y → y ≤ x+n → f (some (y,t)) = z) :
    poly x n f = 0 := by
  apply sum_eq_zero
  intro j hj
  rw [mem_range] at hj
  have u (t : Fin 4) := hf (x+↑(j/3)) t (by omega) (by omega)
  have v (t : Fin 4) := hf (x+↑(j/3)+1) t (by omega) (by omega)
  simp only [diffZ01, impulseZ01, weightZ01, u, v, sub_self, ite_self, zero_mul]

def middle : Terms := mass (-12) (radix^147) 26

theorem skew_middle (p : Atm) : skew H 0 p = skew (total middle) 0 p := by
  have low : poly (-61) 49 (correction01 0 p) = 0 := by
    refine poly_constant _ _ _ (correction01 0 p none) ?_
    intro y t _ hy
    have eq : slot01 0 (some (y,t)) = slot01 0 none := by
      change slot01 0 (some (y,t)) = 0
      rw [slot01, if_pos (by omega)]
    simp only [correction01, eq]
  have high : poly 14 58 (correction01 0 p) = 0 := by
    refine poly_constant _ _ _ 0 ?_
    intro y t hy _
    have eq : slot01 0 (some (y,t)) = 101 := by
      rw [slot01, if_neg (by omega), if_pos (by omega)]
    simp [correction01, eq]
  unfold skew
  rw [H_eq, middle, mass_eq, poly_split (-61) 49 84, low, zero_add,
    show (-61 : ℤ)+(49 : ℕ) = -12 by decide, poly_split (-12) 26 58,
    show (-12 : ℤ)+(26 : ℕ) = 14 by decide, high, mul_zero, add_zero]

theorem row_congr (r : Row01) (f g : Signal)
    (h : ∀ p ∈ r, f (some p.2) ≡ g (some p.2) [ZMOD period]) :
    row r f ≡ row r g [ZMOD period] := by
  induction r with
  | nil => exact Int.ModEq.rfl
  | cons p r ih =>
    exact ((h p (List.mem_cons_self ..)).mul_left (p.1 : ℤ)).add
      (ih (fun q hq ↦ h q (List.mem_cons_of_mem _ hq)))

theorem run_congr (i : ℤ) (p : Atm) {f g : Signal}
    (h : ∀ a, f a ≡ g a [ZMOD period]) : run i p f ≡ run i p g [ZMOD period] :=
  row_congr _ _ _ (fun _ _ ↦ h _)

theorem run_above (i : ℤ) (p : Atm) (hi : 0 ≤ i) (f g : Signal)
    (h : ∀ x s, -2 ≤ x → f (some (x,s)) ≡ g (some (x,s)) [ZMOD period]) :
    run i p f ≡ run i p g [ZMOD period] := by
  apply row_congr (raw01 i p)
  intro q hq
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
  have b := Join.minimum _ r hr
  exact h (i+r.2.1) r.2.2 (by omega)

theorem delta_congr (i k : ℤ) (a : Atm) {f g : Signal}
    (h : ∀ p, f p ≡ g p [ZMOD period]) :
    delta f i k a ≡ delta g i k a [ZMOD period] :=
  (run_congr k a h).sub (run_congr i a h)

theorem jumps_congr (i : ℤ) (a : Atm) (n : ℕ) {f g : Signal}
    (h : ∀ p, f p ≡ g p [ZMOD period]) :
    jumps f i a n ≡ jumps g i a n [ZMOD period] := by
  induction n with
  | zero => exact Int.ModEq.rfl
  | succ n ih => exact ih.add (delta_congr _ _ _ h)

theorem assemble_congr (i j : ℤ) (a : Atm) {x y x' y' : Signal} (z u : Signal)
    (hx : ∀ p, x p ≡ x' p [ZMOD period]) (hy : ∀ p, y p ≡ y' p [ZMOD period]) :
    assemble x y z u i j a ≡ assemble x' y' z u i j a [ZMOD period] := by
  unfold assemble
  exact (((((delta_congr i (i+1) a hx).mul_left _).add
    ((jumps_congr i a _ hx).mul_left _)).add_right _).sub_right _).add (run_congr i a hy)

abbrev Seeds := Fin 4 → ℤ

def shifted (seed : Seeds) : Signal
  | none => 0
  | some (x,s) => moved x (seed s) % period

def fwd (seed : Seeds) (p : Atm) : ℤ :=
  run 0 p (shifted seed)

def back (l r : Seeds) (p : Atm) : ℤ :=
  2 * 10^26 * (run 1 p (shifted l) - fwd l p) -
    2 * 10^26 * skew (total middle) 0 p + run 0 p (shifted r)

theorem move_join (seed : Seeds) (e : ∀ s, phi H (some (-2,s)) = seed s)
    (i : ℤ) (p : Atm) (hi : 0 ≤ i) :
    run i p (phi H) ≡ run i p (shifted seed) [ZMOD period] := by
  apply run_above i p hi
  intro x s hx
  have h := move_phi x s hx
  rw [e] at h
  exact h.trans (Int.mod_modEq _ _).symm

theorem move_flux (seed : Seeds) (e : ∀ s, psi H (some (-2,s)) = seed s)
    (i : ℤ) (p : Atm) (hi : 0 ≤ i) :
    run i p (psi H) ≡ run i p (shifted seed) [ZMOD period] := by
  apply run_above i p hi
  intro x s hx
  have h := move_psi x s hx
  rw [e] at h
  exact h.trans (Int.mod_modEq _ _).symm

theorem fwd_correct (l : Seeds) (el : ∀ s, phi H (some (-2,s)) = l s) (p : Atm) :
    phi (total right0) p ≡ fwd l p [ZMOD period] := by
  rw [← right0_eq, Linear.phi_push (h := H) (total_linear base)]
  exact move_join l el 0 p le_rfl

theorem back_correct (l r : Seeds) (el : ∀ s, phi H (some (-2,s)) = l s)
    (er : ∀ s, psi H (some (-2,s)) = r s) (p : Atm) :
    reverseTerm H 0 p ≡ back l r p [ZMOD period] := by
  unfold reverseTerm back delta fwd
  rw [skew_middle]
  exact ((((move_join l el 1 p (by decide)).sub (move_join l el 0 p le_rfl)).mul_left _).sub_right
    _).add (move_flux r er 0 p le_rfl)

end EdenForty.Packed
#print axioms EdenForty.Packed.fwd_correct
#print axioms EdenForty.Packed.back_correct
