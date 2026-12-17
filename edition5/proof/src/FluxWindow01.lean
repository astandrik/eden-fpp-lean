import RowTails01

/-! Take the left difference before multiplying by the transposed current.
Outside the interval [-58,59] the two saturated prices give zero exactly. -/
namespace EdenForty.Packed
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 18000

theorem impulse_add (f g : Signal) (x : ℤ) (c : ℕ) :
    impulseZ01 (fun a ↦ f a + g a) x c = impulseZ01 f x c + impulseZ01 g x c := by
  unfold impulseZ01
  split_ifs <;> (try simp only [weightZ01]) <;> ring

theorem impulse_mul (z : ℤ) (f : Signal) (x : ℤ) (c : ℕ) :
    impulseZ01 (fun a ↦ z * f a) x c = z * impulseZ01 f x c := by
  unfold impulseZ01
  split_ifs <;> (try simp only [weightZ01]) <;> ring

theorem impulse_fixed (f : Signal) (x : ℤ) (c : ℕ) (v : ℤ)
    (h : ∀ y t, x ≤ y → y ≤ x+1 → f (some (y,t)) = v) : impulseZ01 f x c = 0 := by
  have h0 (s) := h x s le_rfl (by omega)
  have h1 (s) := h (x+1) s (by omega) le_rfl
  simp only [impulseZ01, weightZ01, h0, h1, sub_self, ite_self]

theorem flux_flat (p : Pt) (x : ℤ) (c : ℕ) (h : p.1 < x-58 ∨ x+59 < p.1) :
    impulseZ01 (fun a ↦ fluxInt01 a (some p)) x c = 0 := by
  rcases p with ⟨y,u⟩
  change y < x-58 ∨ x+59 < y at h
  rcases h with h | h
  · apply impulse_fixed _ _ _ (-fluxCap01)
    intro z t hz _
    rw [fluxInt01, if_pos (by omega), topFlux01, if_pos (by omega)]
  · apply impulse_fixed _ _ _ fluxCap01
    intro z t _ hz
    rw [fluxInt01, if_neg (by omega), topFlux01, if_pos (by omega)]

def diffFlux (x : ℤ) (c : ℕ) : Terms → ℤ
  | [] => 0
  | p :: ps =>
    if p.1.1 < x-58 ∨ x+59 < p.1.1 then diffFlux x c ps
    else p.2 * impulseZ01 (fun a ↦ fluxInt01 a (some p.1)) x c + diffFlux x c ps

theorem diffFlux_eq (x : ℤ) (c : ℕ) (m : Terms) :
    diffFlux x c m = impulseZ01 (psi (total m)) x c := by
  induction m with
  | nil => simp [diffFlux, psi, total, impulseZ01, weightZ01]
  | cons p ps ih =>
    have e : psi (total (p :: ps)) =
        fun a ↦ p.2 * fluxInt01 a (some p.1) + psi (total ps) a := rfl
    rw [e, impulse_add, impulse_mul, diffFlux, ih]
    split
    · rename_i h
      rw [flux_flat p.1 x c h, mul_zero, zero_add]
    · rfl

def trim (i : ℤ) : Terms → Terms
  | [] => []
  | p :: ps => if i+13 < p.1.1 then trim i ps else p :: trim i ps

theorem trim_eq (i : ℤ) (m : Terms) :
    skew (total (trim i m)) i = skew (total m) i := by
  funext a
  unfold skew
  induction m with
  | nil => rfl
  | cons p ps ih =>
    rw [trim]
    split
    · rename_i h
      have eq : slot01 i (some p.1) = 101 := by
        rcases p with ⟨⟨x,t⟩,w⟩
        change i+13 < x at h
        rw [slot01, if_neg (by omega), if_pos (by omega)]
      have z : correction01 i a (some p.1) = 0 := by simp [correction01, eq]
      simp only [ih, total, z, mul_zero, zero_add]
    · simp only [total, ih]

def windowBody (x y : Signal) (i : ℤ) : Signal :=
  assemble x y (skew (total (trim i firstTable)) i) (fun _ ↦ 0) i 0

theorem windowBody_eq (x y : Signal) (i : ℤ) : windowBody x y i = body x y i := by
  rw [windowBody, trim_eq]
  rfl

def windowTarget (x y : Signal) (d : ℕ) (m : Terms) (j : ℕ) : ℤ :=
  let low : ℤ := -(d:ℤ)-61
  let localPart :=
    if j/3 < 49 then 0
    else if 75+d ≤ j/3 then diffZ01 low j (fun a ↦ run 0 a y)
    else diffZ01 low j (windowBody x y (-(d:ℤ)))
  localPart - diffFlux (low+↑(j/3)) (j%3) m

theorem windowTarget_eq (x y : Signal) (d : ℕ) (m : Terms) (j : ℕ) :
    windowTarget x y d m j =
      diffZ01 (-(d:ℤ)-61) j
        (assemble x y (skew (total firstTable) (-(d:ℤ))) (psi (total m)) (-(d:ℤ)) 0) := by
  rw [← short_eq]
  simp only [windowTarget, shortTarget, windowBody_eq, diffFlux_eq, diffZ01]

end EdenForty.Packed
#print axioms EdenForty.Packed.diffFlux_eq
#print axioms EdenForty.Packed.windowTarget_eq
