import FastCore01
import CacheBase01

/-! The vertical recurrence and its 26-level increment. No row bound is assumed. -/
namespace EdenForty.Packed
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 12000

theorem jumps_step (x : Signal) (i : ℤ) (a : Atm) (n : ℕ) :
    jumps x (i-1) a (n+1) = jumps x i a n + ((n:ℤ)+1) * delta x (i-1) i a := by
  induction n with
  | zero =>
    rw [jumps, jumps, jumps, Nat.cast_zero, add_zero, sub_add_cancel]
    ring
  | succ n ih =>
    rw [jumps, ih, jumps, Nat.cast_succ,
      show i-1+((n:ℤ)+1)+1 = i+n+1 by omega]
    unfold delta
    ring

theorem vertical_step (x : Signal) (d : ℕ) (a : Atm) :
    jumps x (-(↑(d+1) : ℤ)) a (d+1) =
      jumps x (-(d:ℤ)) a d + ((d:ℤ)+1) * delta x (-(↑(d+1) : ℤ)) (-(d:ℤ)) a := by
  rw [show -(↑(d+1) : ℤ) = -(d:ℤ)-1 by omega]
  exact jumps_step x _ _ _

theorem diff_constant (l : ℤ) (j : ℕ) (f : Signal) (v : ℤ)
    (h : ∀ x s, l+↑(j/3) ≤ x → x ≤ l+↑(j/3)+1 → f (some (x,s)) = v) :
    diffZ01 l j f = 0 := by
  have a (s) := h (l+↑(j/3)) s le_rfl (by omega)
  have b (s) := h (l+↑(j/3)+1) s (by omega) le_rfl
  simp only [diffZ01, impulseZ01, weightZ01, a, b, sub_self, ite_self]

theorem delta_support (i l : ℤ) (j : ℕ) (x : Signal)
    (out : l+↑(j/3) < i-12 ∨ i+13 < l+↑(j/3)) :
    diffZ01 l j (delta x i (i+1)) = 0 := by
  rcases out with lo | hi
  · apply diff_constant _ _ _ (delta x i (i+1) none)
    intro y s _ hy
    unfold delta run
    rw [inc01_raw_low i y s (by omega), inc01_raw_low (i+1) y s (by omega)]
  · apply diff_constant _ _ _ 0
    intro y s hy _
    unfold delta run
    rw [inc01_raw_high i y s (by omega), inc01_raw_high (i+1) y s (by omega), sub_self]

theorem jumps_low (x : Signal) (i y : ℤ) (s : Fin 4) (n : ℕ) (lo : y ≤ i-12) :
    jumps x i (some (y,s)) n = jumps x i none n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [jumps, jumps, ih]
    unfold delta run
    rw [inc01_raw_low i y s lo, inc01_raw_low (i+n+1) y s (by omega)]

theorem jumps_high (x : Signal) (i y : ℤ) (s : Fin 4) (n : ℕ) (hi : i+n+12 < y) :
    jumps x i (some (y,s)) n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [jumps, ih (by omega)]
    unfold delta run
    rw [inc01_raw_high i y s (by omega), inc01_raw_high (i+n+1) y s (by omega)]
    ring

def body (x y : Signal) (i : ℤ) : Signal :=
  assemble x y (skew (total firstTable) i) (fun _ ↦ 0) i 0

theorem body_low (x y : Signal) (i t : ℤ) (s : Fin 4) (lo : t ≤ i-12) :
    body x y i (some (t,s)) = body x y i none := by
  have e : slot01 i (some (t,s)) = slot01 i none := by
    change slot01 i (some (t,s)) = 0
    rw [slot01, if_pos (by omega)]
  have h : correction01 i (some (t,s)) = correction01 i none := by
    funext a
    simp only [correction01, e]
  unfold body assemble delta run skew
  rw [inc01_raw_low i t s lo, inc01_raw_low (i+1) t s (by omega),
    jumps_low _ _ _ _ _ lo, h]

theorem body_high (x y : Signal) (i t : ℤ) (s : Fin 4) (hi : 13 < t) (le : i ≤ 0) :
    body x y i (some (t,s)) = run 0 (some (t,s)) y := by
  have e : slot01 i (some (t,s)) = 101 := by
    rw [slot01, if_neg (by omega), if_pos (by omega)]
  have h : correction01 i (some (t,s)) = fun _ ↦ 0 := by
    funext a
    simp [correction01, e]
  unfold body assemble delta run skew
  rw [inc01_raw_high i t s (by omega), inc01_raw_high (i+1) t s (by omega),
    jumps_high _ _ _ _ _ (by omega), h, (total_linear _).zero, inc01_raw_high 0 t s (by omega)]
  ring

theorem diff_sub (l : ℤ) (j : ℕ) (f g : Signal) :
    diffZ01 l j (fun a ↦ f a - g a) = diffZ01 l j f - diffZ01 l j g := by
  unfold diffZ01 impulseZ01
  split_ifs <;> (try simp only [weightZ01]) <;> ring

def shortTarget (x y : Signal) (d : ℕ) (m : Terms) (j : ℕ) : ℤ :=
  let low : ℤ := -(d:ℤ)-61
  let positive :=
    if j/3 < 49 then 0
    else if 75+d ≤ j/3 then diffZ01 low j (fun a ↦ run 0 a y)
    else diffZ01 low j (body x y (-(d:ℤ)))
  positive - diffZ01 low j (psi (total m))

theorem short_eq (x y : Signal) (d : ℕ) (m : Terms) (j : ℕ) :
    shortTarget x y d m j =
      diffZ01 (-(d:ℤ)-61) j
        (assemble x y (skew (total firstTable) (-(d:ℤ))) (psi (total m)) (-(d:ℤ)) 0) := by
  have e : assemble x y (skew (total firstTable) (-(d:ℤ))) (psi (total m)) (-(d:ℤ)) 0 =
      fun a ↦ body x y (-(d:ℤ)) a - psi (total m) a := by
    funext a
    unfold body assemble
    ring
  rw [e, diff_sub]
  simp only [shortTarget]
  congr 1
  split
  · symm
    apply diff_constant _ _ _ (body x y (-(d:ℤ)) none)
    exact fun t s _ hu ↦ body_low _ _ _ _ s (by omega)
  split
  · rename_i hi
    have one (s : Fin 4) :=
      body_high x y (-(d:ℤ)) (-(d:ℤ)-61+↑(j/3)) s (by omega) (by omega)
    have two (s : Fin 4) :=
      body_high x y (-(d:ℤ)) (-(d:ℤ)-61+↑(j/3)+1) s (by omega) (by omega)
    simp only [diffZ01, impulseZ01, weightZ01, one, two]
  · rfl

end EdenForty.Packed
#print axioms EdenForty.Packed.vertical_step
#print axioms EdenForty.Packed.delta_support
#print axioms EdenForty.Packed.short_eq
