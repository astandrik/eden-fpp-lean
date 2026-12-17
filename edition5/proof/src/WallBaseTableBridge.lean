import WallBaseAddress

/-! Mapping the finite table scan to the actual per-window inequalities.
At a positive gap the shorter profile's code is enough to reconstruct the
next coarser address. The remaining deterministic obligation concerns the
single-window physical charge before the envelope on that address. -/
noncomputable section
namespace EdenLower

variable {ι : Type} [Fintype ι] [AddCommGroup ι] (u : ι)

/-- Exterior arrivals into a window, along the chosen row. -/
def exterior (g : Tables) (h : Profile ι) (k : ℕ) (a i j : ι) : ℝ := by
  classical
  exact ∑ x ∈ Finset.Ioc (h i) (h j),
    (contribution u g (Function.update h i x) k a - contribution u g h k a)

/-- The transfer in the telescoping expression is J plus right minus left. -/
def flux (g f : Tables) (h : Profile ι) (k : ℕ) (a : ι) : ℝ :=
  let b := a + (5+k) • u
  contribution u f h k a + exterior u g h k a b (b+u) - exterior u g h k a a (a-u)

def residual (R : Tables) (h : Profile ι) (k : ℕ) (a : ι) : ℝ :=
  if 0 < k ∧ k < 5 then contribution u R h k a else 0

def pair (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι) : ℝ :=
  charge u g h EdenRational.rate k a + charge u g h EdenRational.rate k (a+u) +
    flux u g f h k a - flux u g f h k (a+u) +
    residual u R h k a/2 + residual u R h k (a+u)/2

def forward (h : Profile ι) (k : ℕ) (a : ι) : Word k :=
  if top u h k a ≤ top u h k (a+u) then code u h k a else rev (code u h k (a+u))

def gap (h : Profile ι) (k : ℕ) (a : ι) : ℕ :=
  (top u h k (a+u) - top u h k a).natAbs

def lag (h : Profile ι) (k : ℕ) (a : ι) : ℕ :=
  if gap u h k a = 0 then outside u h k a else 0

omit [Fintype ι] in
theorem forward_good (h : Profile ι) (k : ℕ) (a : ι) : Good (forward u h k a) := by
  unfold forward
  split
  · exact good_code ..
  · exact good_rev _ (good_code ..)

/-- Symmetry of the coarsened envelopes is needed only for a negative
difference of successive maxima. -/
def Mirror (R : Tables) : Prop :=
  ∀ k, 0 < k → k < 5 → ∀ x : Word k, Good x → R k (rev x) = R k x

omit [Fintype ι] in
theorem next_address (R : Tables) (sym : Mirror R)
    (h : Profile ι) (k : ℕ) (hk : k < 5) (a : ι) :
    cap R (forward u h k a) (gap u h k a) (lag u h k a) *
      weight u h (6+(k+1)) a = residual u R h (k+1) a := by
  unfold cap residual contribution
  by_cases earlier : k < 4
  · rw [if_pos earlier, if_pos (by omega : 0<k+1 ∧ k+1<5)]
    apply congrArg (fun z : ℝ => z * weight u h (6+(k+1)) a)
    rcases lt_trichotomy (top u h k a) (top u h k (a+u)) with hl|tie|hr
    · have join : top u h (k+1) a = top u h k (a+u) := by
        rw [top_join,max_eq_right hl.le]
      have endh := top_last u h k a
      unfold forward
      rw [if_pos hl.le,group_forward u h k hk a]
      · unfold gap
        omega
      · unfold lag gap
        split <;> omega
    · have hz : gap u h k a = 0 := by simp [gap,tie]
      unfold forward lag
      rw [hz,if_pos rfl,if_pos tie.le,group_forward u h k hk a]
      · rw [top_join,max_eq_left tie.ge]
        simp
      · rw [top_join,max_eq_left tie.ge]
        rfl
    · have join : top u h (k+1) a = top u h k a := by rw [top_join,max_eq_left hr.le]
      have start := top_first u h k a
      have nz : gap u h k a ≠ 0 := by unfold gap; omega
      unfold forward lag
      rw [if_neg nz,if_neg hr.not_ge,group_reverse u h k hk a,
        sym _ (by omega) (by omega) _ (good_code ..)]
      · unfold gap
        omega
      · omega
  · rw [if_neg earlier,if_neg (by omega : ¬(0<k+1 ∧ k+1<5)),zero_mul]

def scanValue (g : Tables) (W : Costs) (h : Profile ι) (k : ℕ) (a : ι) : ℝ :=
  if gap u h k a = 0 then equalCost W (forward u h k a) (lag u h k a)
  else rawCost W g (forward u h k a) (gap u h k a)

omit [Fintype ι] in
theorem scanned (g R : Tables) (W : Costs) (scan : Scan g R W)
    (h : Profile ι) (k : ℕ) (hk : k < 5) (a : ι) :
    scanValue u g W h k a ≤ cap R (forward u h k a) (gap u h k a) (lag u h k a) := by
  unfold scanValue
  split
  next hz =>
    rw [hz]
    apply scan.same k hk _ (forward_good ..)
    · simp [lag,hz,outside]
    · have tie : top u h k a = top u h k (a+u) := by unfold gap at hz; omega
      unfold forward lag
      rw [hz,if_pos rfl,if_pos tie.le,back_ok u h k a tie]
      exact good_rev _ (good_code ..)
  next nz =>
    unfold lag
    rw [if_neg nz]
    exact scan_unbounded g R W scan k hk _ (forward_good ..) _ (Nat.pos_of_ne_zero nz)

/-- The remaining fine-scale comparison with the actual generator,
before using any table maxima, coarsening or signed tail estimates. -/
def Physical (g f R : Tables) (W : Costs) : Prop :=
  ∀ h : Profile ι, ∀ k < 5, ∀ a,
    pair u g f R h k a ≤ scanValue u g W h k a * weight u h (6+(k+1)) a

theorem local_of_scan (g f R : Tables) (W : Costs)
    (scan : Scan g R W) (sym : Mirror R) (physical : Physical u g f R W)
    (h : Profile ι) : Local u g h EdenRational.rate := by
  refine ⟨flux u g f h,residual u R h,fun _ => by simp [residual],?_,
    fun _ => by simp [residual]⟩
  intro k hk a
  change pair u g f R h k a ≤ residual u R h (k+1) a
  rw [← next_address u R sym h k hk a]
  exact (physical h k hk a).trans
    (mul_le_mul_of_nonneg_right (scanned u g R W scan h k hk a) (weight_nonneg ..))

/-- Unified lower route with explicit finite table and physical inputs. -/
theorem input_of_scan (g f R : Tables) (W : Costs)
    (scan : Scan g R W) (sym : Mirror R)
    (geometry : ∀ n k : ℕ, ∃ d : ℕ,
      Physical (1 : ZMod (d+13)) g f R W ∧
      ∀ H, Realization (1 : ZMod (d+13)) n k H) :
    LowerInput g := by
  refine ⟨scan.floors,?_⟩
  intro n k
  obtain ⟨d,hp,hr⟩ := geometry n k
  exact ⟨d,local_of_scan _ g f R W scan sym hp,hr⟩

theorem strict_lower_of_scan (g f R : Tables) (W : Costs)
    (scan : Scan g R W) (sym : Mirror R)
    (geometry : ∀ n k : ℕ, ∃ d : ℕ,
      Physical (1 : ZMod (d+13)) g f R W ∧
      ∀ H, Realization (1 : ZMod (d+13)) n k H) :
    (1153:ℝ)/3000 < EdenAxis.mu :=
  strict_lower g (input_of_scan g f R W scan sym geometry)

end EdenLower
end
