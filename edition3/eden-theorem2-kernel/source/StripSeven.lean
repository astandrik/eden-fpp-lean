import StripBellman

/-! A two-parameter induction. Internal moves increase the address, advances
decrease the remaining vertical distance. The scalar certificate bounds
the sum of potential differences over the same physical arrows. -/
noncomputable section
namespace EdenStrip
open OAI.PlanarFPP EdenUpper Set
set_option maxHeartbeats 3200000
set_option maxRecDepth 8192
variable {G : Set Vertex → ℝ} {k y σ j : ℤ}

theorem scaled (h : Obeys k G) (at_target : ∀ B, (k+6,j) ∈ B → G B = 0)
    (hs : σ = 1 ∨ σ = -1) (d : ℕ) (endAt : j = y + (d:ℤ)*σ) :
    ∀ n : ℕ, 128 ≤ n → n < 16384 →
      10000000 * G (occupied k y σ n) ≤ 60000000 + 5143270 * (d:ℝ) + price n := by
  induction d generalizing y with
  | zero =>
    intro n lo hn
    simp only [Nat.cast_zero,zero_mul,add_zero] at endAt
    subst y
    have le := finish h at_target σ lo hn
    have hp : 0 ≤ price n := Nat.cast_nonneg _
    rw [Nat.cast_zero,mul_zero,add_zero]
    linarith only [le,hp]
  | succ d prev =>
    have nearer : j = (y+σ) + (d:ℤ)*σ := by rw [endAt,Nat.cast_succ];ring
    have step (r : ℕ) : ∀ n : ℕ, 128 ≤ n → n < 16384 → 16384 - n ≤ r →
        10000000 * G (occupied k y σ n) ≤
          60000000 + 5143270 * ((d+1:ℕ):ℝ) + price n := by
      induction r with
      | zero => intro n lo hn lt; omega
      | succ r smaller =>
        intro n lo hn rem
        by_contra! violation
        have cost := mul_le_mul_of_nonneg_left (local_row h y hs lo hn)
          (by norm_num : (0:ℝ) ≤ 10000000)
        rw [Finset.mul_sum,mul_one] at cost
        refine (not_lt_of_ge (cost.trans (numeric lo hn))) ?_
        apply Finset.sum_lt_sum_of_nonempty (active_nonempty lo hn)
        intro p hp
        obtain ⟨hl,hu⟩ := child_bounds hp lo hn
        by_cases same : p.2 < 14
        · have higher := internal_more (n:=n) same
          have le := smaller (child n p) hl hu (by omega)
          rw [credit,if_pos same,Nat.cast_zero,nextSet,if_pos same]
          linarith only [violation,le]
        · have le := prev nearer (child n p) hl hu
          rw [credit,if_neg same,Nat.cast_ofNat,nextSet,if_neg same]
          rw [Nat.cast_succ] at violation
          linarith only [violation,le]
    exact fun n lo hn ↦ step (16384-n) n lo hn le_rfl

theorem signed_start (h : Obeys k G) (at_target : ∀ B, (k+6,j) ∈ B → G B = 0)
    (hs : σ = 1 ∨ σ = -1) (d : ℕ) (endAt : j = y + (d:ℤ)*σ) :
    G {(k,y)} ≤ 69954419/10000000 + 5143270/10000000 * (d:ℝ) := by
  have le := scaled h at_target hs d endAt 128 (by decide) (by decide)
  rw [start_set,initial] at le
  linarith only [le]

theorem precise (k i j : ℤ) (G : Set Vertex → ℝ) (h : Obeys k G)
    (at_target : ∀ B, (k+6,j) ∈ B → G B = 0) :
    G {(k,i)} ≤ 69954419/10000000 + 5143270/10000000 * |(i:ℝ)-j| := by
  rcases le_total i j with below|above
  · have eq : j = i + ((j-i).toNat:ℤ)*1 := by omega
    have dist : ((j-i).toNat:ℝ) = |(i:ℝ)-j| := by
      rw [abs_of_nonpos (sub_nonpos.mpr (by exact_mod_cast below))]
      have e : ((j-i).toNat:ℤ) = j-i := by omega
      rw [← Int.cast_natCast, e, Int.cast_sub,neg_sub]
    rw [← dist]
    exact signed_start h at_target (.inl rfl) _ eq
  · have eq : j = i + ((i-j).toNat:ℤ)*(-1) := by omega
    have dist : ((i-j).toNat:ℝ) = |(i:ℝ)-j| := by
      rw [abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast above))]
      have e : ((i-j).toNat:ℤ) = i-j := by omega
      rw [← Int.cast_natCast,e,Int.cast_sub]
    rw [← dist]
    exact signed_start h at_target (.inr rfl) _ eq

theorem cross (k i j : ℤ) (G : Set Vertex → ℝ) (h : Obeys k G)
    (at_target : ∀ B, (k+6,j) ∈ B → G B = 0) :
    G {(k,i)} ≤ 7 + 5144/10000 * |(i:ℝ)-j| := by
  refine (precise k i j G h at_target).trans ?_
  exact add_le_add (by norm_num) (mul_le_mul_of_nonneg_right (by norm_num) (abs_nonneg _))

end EdenStrip
end

#check EdenStrip.precise
#check EdenStrip.cross
#print axioms EdenStrip.scaled
#print axioms EdenStrip.precise
#print axioms EdenStrip.cross
