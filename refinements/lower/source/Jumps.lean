import TableBridge

/-! Physical changes of a single signed window under row updates.
The clipped word loses the exact depth once a digit reaches the cutoff. -/

noncomputable section
namespace EdenLower
open scoped Classical

/-- An arrival in row `j` at height `m` above the old maximum. -/
def riseAt (k : ℕ) (x : Word k) (j : Fin (6+k)) (m : ℕ) : Word k :=
  Function.update (fun i ↦ min (cut k) (x i + m)) j 0

/-- Normalized upper bound for one eastward step. -/
def eastCost (g : Tables) (k : ℕ) (x : Word k) (j : Fin (6+k)) : ℝ :=
  if x j = 0 then g k (riseAt k x j 1) / q - g k x
  else
    let Δ := g k (Function.update x j (x j - 1)) - g k x
    if x j = cut k then max 0 Δ else Δ

/-- Normalized vertical charge from heights at or below the old maximum. -/
def vertCost (g : Tables) (k : ℕ) (x : Word k) (j : Fin (6+k)) (t : ℕ) : ℝ :=
  ∑ b ∈ Finset.Ico t (x j), (g k (Function.update x j b) - g k x)

/-- A vertical charge strictly above the old maximum, in its original units. -/
def overAt (g : Tables) (k : ℕ) (x : Word k) (j : Fin (6+k)) (m : ℕ) : ℝ :=
  ∑ b ∈ Finset.Icc 1 m, ((100/59:ℝ)^b * g k (riseAt k x j b) - g k x)

/-- Extra charge at the right boundary, in the scanner's coordinates. -/
def overCost (g : Tables) (k : ℕ) (x : Word k) (m : ℕ) : ℝ :=
  ∑ b ∈ Finset.Icc 1 m, ((100/59:ℝ)^b * g k (raised x b) - g k x)

theorem riseAt_rev (k : ℕ) (x : Word k) (j : Fin (6+k)) (m : ℕ) :
    riseAt k (rev x) j.rev m = rev (riseAt k x j m) := by
  funext i
  by_cases e : i = j.rev
  · subst i
    simp [rev, riseAt]
  · have ne : i.rev ≠ j := by
      intro contra
      exact e (by rw [← contra, Fin.rev_rev])
    simp [riseAt, rev, Function.update_of_ne e, Function.update_of_ne ne]

theorem riseAt_last (k : ℕ) (x : Word k) (j : Fin (6+k)) (hj : j.val = 5+k) (m : ℕ) :
    riseAt k x j m = raised x m := by
  funext i
  by_cases e : i = j
  · subst i
    simp [riseAt, raised, hj]
  · have ne : i.val ≠ 5+k := fun he ↦ e (Fin.ext (he.trans hj.symm))
    simp [riseAt, raised, ne, Function.update_of_ne e]

variable {ι : Type} [AddCommGroup ι] (u : ι)

/-- The whole window, including both endpoints, lies below its top. -/
theorem row_le_top (h : Profile ι) (k : ℕ) (a : ι) (j : Fin (6+k)) :
    h (a + j.val • u) ≤ top u h k a := by
  have step (i : ℕ) : h (a+i • u) ≤ peak u h a i := by
    cases i with
    | zero => simp [peak]
    | succ i => rw [peak_end]; exact le_max_right ..
  exact (step _).trans ((monotone_nat_of_le_succ (peak_left u h a)) (by omega))

theorem weight_top (h : Profile ι) (k : ℕ) (a : ι) :
    weight u h (6+k) a = (100/59:ℝ) ^ top u h k a := by
  rw [show 6+k = 5+k+1 by omega, weight, top]

private theorem at_top (h : Profile ι) (k : ℕ) (a : ι) :
    ∃ i : Fin (6+k), top u h k a = h (a + i.val • u) := by
  obtain ⟨i, hi, hit⟩ := attained u h a (5+k)
  exact ⟨⟨i, by omega⟩, hit⟩

private theorem update_top (h : Profile ι) (k : ℕ) (a : ι) (j : Fin (6+k))
    (z : ℤ) (hz : h (a + j.val • u) ≤ z) :
    top u (Function.update h (a + j.val • u) z) k a = max (top u h k a) z := by
  let H := Function.update h (a + j.val • u) z
  apply le_antisymm
  · obtain ⟨i, hi⟩ := at_top u H k a
    change top u H k a ≤ _
    rw [hi]
    unfold H
    by_cases e : a + i.val • u = a + j.val • u
    · rw [e, Function.update_self]; exact le_max_right ..
    · rw [Function.update_of_ne e]
      exact le_max_of_le_left (row_le_top u h k a i)
  · apply max_le
    · obtain ⟨i, hi⟩ := at_top u h k a
      rw [hi]
      refine le_trans ?_ (row_le_top u H k a i)
      unfold H
      by_cases e : a + i.val • u = a + j.val • u
      · rw [e, Function.update_self]; exact hz
      · rw [Function.update_of_ne e]
    · have hrow := row_le_top u H k a j
      unfold H at hrow
      rwa [Function.update_self] at hrow

private theorem change_below (g : Tables) (h : Profile ι) (k : ℕ) (a : ι) (j : Fin (6+k))
    (inj : Function.Injective (fun i : Fin (6+k) ↦ a + i.val • u))
    (z : ℤ) (hz : h (a + j.val • u) ≤ z) (le : z ≤ top u h k a) :
    contribution u g (Function.update h (a + j.val • u) z) k a - contribution u g h k a =
      weight u h (6+k) a *
        (g k (Function.update (code u h k a) j (min (cut k) (top u h k a-z).toNat)) -
          g k (code u h k a)) := by
  let H := Function.update h (a + j.val • u) z
  have ht : top u H k a = top u h k a := (update_top u h k a j z hz).trans (max_eq_left le)
  have hc : code u H k a = Function.update (code u h k a) j
      (min (cut k) (top u h k a-z).toNat) := by
    funext i
    change min (cut k) (top u H k a - H (a + i.val • u)).toNat = _
    rw [ht]
    unfold H
    by_cases e : i = j
    · rw [e, Function.update_self, Function.update_self]
    · rw [Function.update_of_ne e, Function.update_of_ne (inj.ne e)]
      rfl
  change contribution u g H k a - contribution u g h k a = _
  unfold contribution
  rw [hc, weight_top, weight_top, ht]
  ring

private theorem change_above (g : Tables) (h : Profile ι) (k : ℕ) (a : ι) (j : Fin (6+k))
    (inj : Function.Injective (fun i : Fin (6+k) ↦ a + i.val • u)) (m : ℕ) :
    contribution u g (Function.update h (a + j.val • u) (top u h k a + m)) k a -
      contribution u g h k a =
      weight u h (6+k) a * ((100/59:ℝ)^m * g k (riseAt k (code u h k a) j m) -
        g k (code u h k a)) := by
  let H := Function.update h (a + j.val • u) (top u h k a + m)
  have ht : top u H k a = top u h k a + m := by
    have low := row_le_top u h k a j
    exact (update_top u h k a j _ (by omega)).trans (max_eq_right (by omega))
  have hc : code u H k a = riseAt k (code u h k a) j m := by
    funext i
    change min (cut k) (top u H k a - H (a + i.val • u)).toNat = _
    rw [ht]
    unfold H riseAt
    by_cases e : i = j
    · rw [e, Function.update_self, Function.update_self]
      simp
    · rw [Function.update_of_ne e, Function.update_of_ne (inj.ne e)]
      have low := row_le_top u h k a i
      unfold code
      unfold top at *
      omega
  change contribution u g H k a - contribution u g h k a = _
  unfold contribution
  rw [hc, weight_top, weight_top, ht, zpow_add₀ (by norm_num), zpow_natCast]
  ring

/-- Clipping can only overestimate the east charge at a saturated digit. -/
theorem east_bound (g : Tables) (h : Profile ι) (k : ℕ) (a : ι) (j : Fin (6+k))
    (inj : Function.Injective (fun i : Fin (6+k) ↦ a + i.val • u)) :
    contribution u g (Function.update h (a + j.val • u) (h (a + j.val • u) + 1)) k a -
      contribution u g h k a ≤ weight u h (6+k) a * eastCost g k (code u h k a) j := by
  let r := a + j.val • u
  have low : h r ≤ top u h k a := row_le_top u h k a j
  have hx : code u h k a j = min (cut k) (top u h k a - h r).toNat := rfl
  have pos : 0 < cut k := by unfold cut; split <;> decide
  unfold eastCost
  split
  next lead =>
    have step : h (a + j.val • u) + 1 = top u h k a + (1:ℕ) := by
      change h r + 1 = _
      omega
    rw [step, change_above u g h k a j inj 1, pow_one]
    apply le_of_eq
    unfold q
    ring
  next behind =>
    have bound : h r + 1 ≤ top u h k a := by omega
    rw [change_below u g h k a j inj _ (by change h r ≤ h r + 1; omega) bound]
    apply mul_le_mul_of_nonneg_left _ (weight_nonneg ..)
    change g k (Function.update (code u h k a) j
      (min (cut k) (top u h k a - (h r + 1)).toNat)) - _ ≤ _
    dsimp only
    by_cases deep : cut k < (top u h k a - h r).toNat
    · have stay : min (cut k) (top u h k a - (h r + 1)).toNat = code u h k a j := by omega
      rw [stay, Function.update_eq_self, sub_self, if_pos (by omega)]
      exact le_max_left ..
    · have move : min (cut k) (top u h k a - (h r + 1)).toNat = code u h k a j - 1 := by omega
      rw [move]
      split
      · exact le_max_right ..
      · exact le_rfl

/-- Only the arrivals above the clipping floor change the word. The depth
parameter runs in reverse order, converting the open endpoint on heights
to an open endpoint at the receiving digit. -/
private theorem sum_clipped (D : ℕ) (M r y : ℤ) (hy : y ≤ M) (F : ℕ → ℝ)
    (zero : F (min D (M-r).toNat) = 0) :
    ∑ z ∈ Finset.Ioc r y, F (min D (M-z).toNat) =
      ∑ b ∈ Finset.Ico (min D (M-y).toNat) (min D (M-r).toNat), F b := by
  calc
    _ = ∑ z ∈ Finset.Ioc (max r (M-D)) y, F (min D (M-z).toNat) := by
      symm
      refine Finset.sum_subset (Finset.Ioc_subset_Ioc (le_max_left ..) le_rfl) ?_
      intro z hz hn
      rw [Finset.mem_Ioc] at hz hn
      rw [show min D (M-z).toNat = min D (M-r).toNat by omega, zero]
    _ = _ := by
      refine Finset.sum_bij' (fun z _ ↦ (M-z).toNat) (fun b _ ↦ M-b) ?_ ?_ ?_ ?_ ?_
      · intro z hz
        rw [Finset.mem_Ioc] at hz
        rw [Finset.mem_Ico]
        omega
      · intro b hb
        rw [Finset.mem_Ico] at hb
        rw [Finset.mem_Ioc]
        omega
      · intro z hz
        rw [Finset.mem_Ioc] at hz
        omega
      · intro b _
        omega
      · intro z hz
        rw [Finset.mem_Ioc] at hz
        rw [min_eq_right (by omega : (M-z).toNat ≤ D)]

private theorem sum_below (g : Tables) (h : Profile ι) (k : ℕ) (a : ι) (j : Fin (6+k))
    (inj : Function.Injective (fun i : Fin (6+k) ↦ a + i.val • u))
    (z : ℤ) (hz : z ≤ top u h k a) :
    (∑ b ∈ Finset.Ioc (h (a + j.val • u)) z,
      (contribution u g (Function.update h (a + j.val • u) b) k a - contribution u g h k a)) =
    weight u h (6+k) a *
      vertCost g k (code u h k a) j (min (cut k) (top u h k a - z).toNat) := by
  let F := fun d ↦ g k (Function.update (code u h k a) j d) - g k (code u h k a)
  have zero : F (code u h k a j) = 0 := by simp [F, Function.update_eq_self]
  calc
    _ = ∑ b ∈ Finset.Ioc (h (a + j.val • u)) z,
        weight u h (6+k) a * F (min (cut k) (top u h k a - b).toNat) := by
      apply Finset.sum_congr rfl
      intro b hb
      obtain ⟨hl, hr⟩ := Finset.mem_Ioc.mp hb
      exact change_below u g h k a j inj b hl.le (hr.trans hz)
    _ = _ := by
      rw [← Finset.mul_sum, sum_clipped (cut k) (top u h k a) _ _ hz F zero]
      rfl

/-- All arrivals from a row no higher than the window maximum, including
those from rows interior to the window. -/
theorem exterior_low (g : Tables) (h : Profile ι) (k : ℕ) (a : ι) (j : Fin (6+k))
    (inj : Function.Injective (fun i : Fin (6+k) ↦ a + i.val • u))
    (y : ι) (hy : h y ≤ top u h k a) :
    exterior u g h k a (a + j.val • u) y = weight u h (6+k) a *
      vertCost g k (code u h k a) j (min (cut k) (top u h k a - h y).toNat) :=
  sum_below u g h k a j inj (h y) hy

/-- For an internal vertical edge both clipped digits are in the same word. -/
theorem exterior_inside (g : Tables) (h : Profile ι) (k : ℕ) (a : ι) (j : Fin (6+k))
    (inj : Function.Injective (fun i : Fin (6+k) ↦ a + i.val • u)) (i : Fin (6+k)) :
    exterior u g h k a (a + j.val • u) (a + i.val • u) =
      weight u h (6+k) a * vertCost g k (code u h k a) j (code u h k a i) :=
  exterior_low u g h k a j inj _ (row_le_top u h k a i)

/-- Split arrivals at the old maximum. Above it the new window weight
increases by the factor `(100/59)^b` and every other digit is shifted. -/
theorem exterior_above (g : Tables) (h : Profile ι) (k : ℕ) (a : ι) (j : Fin (6+k))
    (inj : Function.Injective (fun i : Fin (6+k) ↦ a + i.val • u))
    (y : ι) (m : ℕ) (hy : h y = top u h k a + m) :
    exterior u g h k a (a + j.val • u) y = weight u h (6+k) a *
      (vertCost g k (code u h k a) j 0 + overAt g k (code u h k a) j m) := by
  let M := top u h k a
  let r := a + j.val • u
  have above : M ≤ M + m := by omega
  have disj : Disjoint (Finset.Ioc (h r) M) (Finset.Ioc M (M + m)) := by
    refine Finset.disjoint_left.mpr ?_
    intro z hz hb
    exact (not_lt_of_ge (Finset.mem_Ioc.mp hz).2) (Finset.mem_Ioc.mp hb).1
  rw [exterior, hy, ← Finset.Ioc_union_Ioc_eq_Ioc (row_le_top u h k a j) above,
    Finset.sum_union disj, sum_below u g h k a j inj M le_rfl, mul_add]
  have zero : min (cut k) (top u h k a - M).toNat = 0 := by simp [M]
  rw [zero, add_right_inj, overAt, Finset.mul_sum]
  refine Finset.sum_bij' (fun z _ ↦ (z-M).toNat) (fun b _ ↦ M+b) ?_ ?_ ?_ ?_ ?_
  · intro z hz
    rw [Finset.mem_Ioc] at hz
    rw [Finset.mem_Icc]
    omega
  · intro b hb
    rw [Finset.mem_Icc] at hb
    rw [Finset.mem_Ioc]
    omega
  · intro z hz
    rw [Finset.mem_Ioc] at hz
    omega
  · intro b _
    omega
  · intro z hz
    rw [Finset.mem_Ioc] at hz
    have eq : top u h k a + ((z-M).toNat : ℤ) = z := by change M + _ = z; omega
    have step := change_above u g h k a j inj (z-M).toNat
    rw [eq] at step
    exact step

theorem overAt_last (g : Tables) (k : ℕ) (x : Word k) (j : Fin (6+k)) (hj : j.val = 5+k)
    (m : ℕ) : overAt g k x j m = overCost g k x m := by
  unfold overAt overCost
  simp_rw [riseAt_last k x j hj]

/-- At the last digit, the above-peak part uses precisely `raised`. -/
theorem exterior_high (g : Tables) (h : Profile ι) (k : ℕ) (a : ι) (j : Fin (6+k))
    (inj : Function.Injective (fun i : Fin (6+k) ↦ a + i.val • u)) (hj : j.val = 5+k)
    (y : ι) (m : ℕ) (hy : h y = top u h k a + m) :
    exterior u g h k a (a + j.val • u) y = weight u h (6+k) a *
      (vertCost g k (code u h k a) j 0 + overCost g k (code u h k a) m) := by
  rw [exterior_above u g h k a j inj y m hy, overAt_last g k _ j hj]

theorem overCost_zero (g : Tables) (k : ℕ) (x : Word k) : overCost g k x 0 = 0 := by
  simp [overCost]

theorem overCost_succ (g : Tables) (k : ℕ) (x : Word k) (m : ℕ) :
    overCost g k x (m+1) =
      overCost g k x m + ((100/59:ℝ)^(m+1) * g k (raised x (m+1)) - g k x) := by
  unfold overCost
  rw [Finset.sum_Icc_succ_top (by omega)]

/-- The scanner recurrence is the base estimate plus the exact over-peak sum,
both expressed in units of the higher maximum. -/
theorem evolve_eq_overCost (W : Costs) (g : Tables) (k : ℕ) (x : Word k) (m : ℕ) :
    evolve W g x m = q^m * (W k x 0 + 2 * overCost g k x m) := by
  induction m with
  | zero => simp [evolve, overCost_zero]
  | succ m ih =>
    rw [evolve, ih, overCost_succ]
    have inverse : q^(m+1) * (100/59:ℝ)^(m+1) = 1 := by
      rw [← mul_pow]
      norm_num [q]
    linear_combination -2 * g k (raised x (m + 1)) * inverse

end EdenLower
end
