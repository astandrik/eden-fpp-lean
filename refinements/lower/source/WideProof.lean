import WideGuard

/-! Public 80-bit API. Interpretations describe the low n lanes and prohibit
nonzero higher lanes. All right-hand sides are ordinary natural numbers. -/
namespace Wide

variable {n x y a i : Nat}

theorem lane_lt (x i : Nat) : lane x i < 2^80 := Width.lane_lt 79 x i

theorem lane_shift_left (x a i : Nat) (h : a ≤ i) :
    lane (x <<< (80*a)) i = lane x (i-a) := Width.lane_shift_left 79 x a i h

theorem lane_shift_left_zero (x a i : Nat) (h : i < a) :
    lane (x <<< (80*a)) i = 0 := Width.lane_shift_left_zero 79 x a i h

theorem lane_shift_right (x a i : Nat) :
    lane (x >>> (80*a)) i = lane x (a+i) := Width.lane_shift_right 79 x a i

theorem lane_and (x y i : Nat) :
    lane (x &&& y) i = (lane x i &&& lane y i) := Width.lane_and 79 x y i

theorem lane_or (x y i : Nat) :
    lane (x ||| y) i = (lane x i ||| lane y i) := Width.lane_or 79 x y i

theorem lane_xor (x y i : Nat) :
    lane (x ^^^ y) i = (lane x i ^^^ lane y i) := Width.lane_xor 79 x y i

theorem lane_high (small : x < 2^(80*n)) (h : n ≤ i) :
    lane x i = 0 := Width.lane_high (p := 79) small h

theorem le_of_lanes (small : x < 2^(80*n)) (h : ∀ i < n, lane x i ≤ lane y i) :
    x ≤ y := Width.le_of_lanes (p := 79) small h

theorem eq_of_lanes (h : ∀ i, lane x i = lane y i) : x = y := Width.eq_of_lanes 79 h

theorem lane_add (safe : ∀ j < n, lane x j + lane y j < 2^80) (hi : i < n) :
    lane (x+y) i = lane x i + lane y i := Width.lane_add (p := 79) safe hi

theorem lane_mul (safe : ∀ j < n, a * lane x j < 2^80) (hi : i < n) :
    lane (a*x) i = a * lane x i := Width.lane_mul (p := 79) safe hi

theorem lane_mul_right (safe : ∀ j < n, lane x j * a < 2^80) (hi : i < n) :
    lane (x*a) i = lane x i * a := by
  rw [Nat.mul_comm x a,Nat.mul_comm (lane x i) a]
  exact lane_mul (fun j hj ↦ (Nat.mul_comm a (lane x j)).trans_lt (safe j hj)) hi

theorem lane_sub (hxy : y ≤ x) (safe : ∀ j < n, lane y j ≤ lane x j) (hi : i < n) :
    lane (x-y) i = lane x i - lane y i := Width.lane_sub (p := 79) hxy safe hi

theorem lane_splat (ha : a < 2^80) (hi : i < n) :
    lane (splat n a) i = a := Width.lane_splat (p := 79) ha hi

theorem lane_ones (hi : i < n) : lane (ones n) i = 1 := Width.lane_ones 79 hi

theorem lane_guard (hi : i < n) : lane (guard n) i = 2^79 := Width.lane_guard 79 hi

theorem fits_iff (n x : Nat) :
    fits n x = true ↔ ∀ i < n, lane x i < 2^79 := Width.fits_iff 79 n x

theorem guards_set_iff (n x : Nat) :
    (x &&& guard n) = guard n ↔ ∀ i < n, 2^79 ≤ lane x i := Width.guards_set_iff 79 n x

theorem lane_add_of_fits (hx : fits n x = true) (hy : fits n y = true) (hi : i < n) :
    lane (x+y) i = lane x i + lane y i := by
  apply lane_add _ hi
  intro j hj
  have := (fits_iff n x).mp hx j hj
  have := (fits_iff n y).mp hy j hj
  omega

theorem guarded_sub (hx : fits n x = true) (hy : fits n y = true)
    (hxy : x ≤ y ||| guard n) (hi : i < n) :
    lane ((y ||| guard n) - x) i = lane y i + 2^79 - lane x i :=
  Width.guarded_sub (p := 79) hx hy hxy hi

theorem leAll_sound (hx : fits n x = true) (hy : fits n y = true)
    (h : leAll n x y = true) : ∀ i < n, lane x i ≤ lane y i :=
  Width.leAll_sound (p := 79) hx hy h

theorem leAll_iff (small : x < 2^(80*n)) (hx : fits n x = true) (hy : fits n y = true) :
    leAll n x y = true ↔ ∀ i < n, lane x i ≤ lane y i :=
  Width.leAll_iff (p := 79) small hx hy

/-- A packed natural x represents f on [0,n), and contains no high garbage. -/
structure Rep (n x : Nat) (f : Nat → Nat) : Prop where
  small : x < 2^(80*n)
  atLane : ∀ i < n, lane x i = f i

namespace Rep

variable {f g : Nat → Nat}

theorem of_small (h : x < 2^(80*n)) : Rep n x (lane x) := ⟨h,fun _ _ ↦ rfl⟩

theorem const (n : Nat) (ha : a < 2^80) :
    Rep n (Wide.splat n a) (fun _ ↦ a) :=
  ⟨Width.splat_small (p := 79) n ha,fun _ hi ↦ lane_splat ha hi⟩

theorem splat (n : Nat) (ha : a < 2^80) : Rep n (Wide.splat n a) (fun _ ↦ a) :=
  const n ha

theorem congr (r : Rep n x f) (h : ∀ i < n, f i = g i) : Rep n x g :=
  ⟨r.small,fun i hi ↦ (r.atLane i hi).trans (h i hi)⟩

theorem unique (r : Rep n x f) (s : Rep n y f) : x = y := by
  apply eq_of_lanes
  intro j
  by_cases hj : j < n
  · rw [r.atLane j hj,s.atLane j hj]
  · rw [lane_high r.small (by omega),lane_high s.small (by omega)]

theorem le (r : Rep n x f) (s : Rep n y g) (h : ∀ i < n, f i ≤ g i) : x ≤ y :=
  le_of_lanes r.small fun i hi ↦ by rw [r.atLane i hi,s.atLane i hi]; exact h i hi

theorem fits_iff (r : Rep n x f) :
    fits n x = true ↔ ∀ i < n, f i < 2^79 := by
  rw [Wide.fits_iff]
  exact forall_congr' fun i ↦ forall_congr' fun hi ↦ by rw [r.atLane i hi]

theorem leAll_iff (r : Rep n x f) (s : Rep n y g)
    (hx : ∀ i < n, f i < 2^79) (hy : ∀ i < n, g i < 2^79) :
    leAll n x y = true ↔ ∀ i < n, f i ≤ g i := by
  rw [Wide.leAll_iff r.small (r.fits_iff.mpr hx) (s.fits_iff.mpr hy)]
  exact forall_congr' fun i ↦ forall_congr' fun hi ↦ by rw [r.atLane i hi,s.atLane i hi]

theorem add (r : Rep n x f) (s : Rep n y g) (safe : ∀ j < n, f j + g j < 2^80) :
    Rep n (x+y) (fun j ↦ f j + g j) := by
  have bound (j) (hj : j < n) : lane x j + lane y j < 2^80 := by
    rw [r.atLane j hj,s.atLane j hj]
    exact safe j hj
  constructor
  · apply (Width.tail_zero_iff 79 (x+y) n).mp
    rw [Width.tail_add (p := 79) bound,(Width.tail_zero_iff 79 x n).mpr r.small,
      (Width.tail_zero_iff 79 y n).mpr s.small]
  · intro j hj
    rw [lane_add bound hj,r.atLane j hj,s.atLane j hj]

theorem mul (r : Rep n x f) (safe : ∀ j < n, a * f j < 2^80) :
    Rep n (a*x) (fun j ↦ a * f j) := by
  have bound (j) (hj : j < n) : a * lane x j < 2^80 := by
    rw [r.atLane j hj]
    exact safe j hj
  constructor
  · apply (Width.tail_zero_iff 79 (a*x) n).mp
    rw [Width.tail_mul (p := 79) bound,(Width.tail_zero_iff 79 x n).mpr r.small,Nat.mul_zero]
  · intro j hj
    rw [lane_mul bound hj,r.atLane j hj]

theorem sub (r : Rep n x f) (s : Rep n y g) (safe : ∀ j < n, g j ≤ f j) :
    Rep n (x-y) (fun j ↦ f j - g j) := by
  have bound (j) (hj : j < n) : lane y j ≤ lane x j := by
    rw [r.atLane j hj,s.atLane j hj]
    exact safe j hj
  refine ⟨lt_of_le_of_lt (Nat.sub_le _ _) r.small,fun j hj ↦ ?_⟩
  rw [lane_sub (s.le r safe) bound hj,r.atLane j hj,s.atLane j hj]

theorem bitAnd (r : Rep n x f) (s : Rep n y g) :
    Rep n (x &&& y) (fun j ↦ f j &&& g j) := by
  refine ⟨lt_of_le_of_lt Nat.and_le_left r.small,fun j hj ↦ ?_⟩
  rw [lane_and,r.atLane j hj,s.atLane j hj]

theorem bitOr (r : Rep n x f) (s : Rep n y g) :
    Rep n (x ||| y) (fun j ↦ f j ||| g j) := by
  constructor
  · apply (Width.tail_zero_iff 79 (x ||| y) n).mp
    have hx := (Width.tail_zero_iff 79 x n).mpr r.small
    have hy := (Width.tail_zero_iff 79 y n).mpr s.small
    unfold Width.tail at *
    rw [Nat.shiftRight_or_distrib,hx,hy,Nat.zero_or]
  · intro j hj
    rw [lane_or,r.atLane j hj,s.atLane j hj]

end Rep
end Wide
