import Std

/-! A simultaneous lookup certificate for 80-bit lanes. Each layer either
copies a source into a higher-index destination or additionally copies the
latter back (a swap if the pairs are disjoint). The masks may be adversarial. -/
namespace EdenReads

def lane (x i : Nat) := (x >>> (80*i)) % (2^80)

def join (n x y : Nat) := (x % (1 <<< (80*n))) ||| (y <<< (80*n))

def fill : Nat → Nat → Nat
  | 0, c => c
  | p+1, c =>
    let z := fill p c
    join (2^p) z z

def tags : Nat → Nat
  | 0 => 0
  | p+1 =>
    let z := tags p
    join (2^p) z (z ||| fill p (2^p))

theorem bit (x i r : Nat) :
    (lane x i).testBit r = (decide (r < 80) && x.testBit (80*i+r)) := by
  simp only [lane, Nat.testBit_mod_two_pow, Nat.testBit_shiftRight]

theorem lane_ext {x y i j : Nat}
    (h : ∀ r < 80, x.testBit (80*i+r) = y.testBit (80*j+r)) : lane x i = lane y j := by
  apply Nat.eq_of_testBit_eq
  intro r
  by_cases hr : r < 80
  · simp [bit, hr, h r hr]
  · simp [bit, hr]

theorem join_left (x y : Nat) {i n : Nat} (hi : i < n) :
    lane (join n x y) i = lane x i := by
  apply lane_ext
  intro r hr
  have h : 80*i+r < 80*n := by omega
  simp [join, Nat.shiftLeft_eq 1, h, Nat.not_le.mpr h]

theorem join_right (x y n i : Nat) : lane (join n x y) (n+i) = lane y i := by
  apply lane_ext
  intro r hr
  have h : 80*(n+i)+r ≥ 80*n := by omega
  have u : 80*(n+i)+r-80*n = 80*i+r := by omega
  simp [join, Nat.shiftLeft_eq 1, h, Nat.not_lt.mpr h, u]

theorem lane_fill (p c i : Nat) (hc : c < 2^80) (hi : i < 2^p) :
    lane (fill p c) i = c := by
  induction p generalizing i with
  | zero =>
    have : i = 0 := by simpa using hi
    simp [this, fill, lane, Nat.mod_eq_of_lt hc]
  | succ p ih =>
    rw [Nat.pow_succ] at hi
    rw [fill]
    by_cases h : i < 2^p
    · exact (join_left _ _ h).trans (ih i h)
    · rw [show i = 2^p+(i-2^p) by omega, join_right]
      exact ih _ (by omega)

theorem lane_or (x y i : Nat) : lane (x ||| y) i = lane x i ||| lane y i := by
  apply Nat.eq_of_testBit_eq
  intro r
  by_cases h : r < 80 <;> simp [bit,h]

theorem lane_tags {p i : Nat} (hp : p ≤ 80) (hi : i < 2^p) :
    lane (tags p) i = i := by
  induction p generalizing i with
  | zero =>
    have : i = 0 := by simpa using hi
    simp [this,tags,lane]
  | succ p ih =>
    rw [Nat.pow_succ] at hi
    rw [tags]
    by_cases h : i < 2^p
    · exact (join_left _ _ h).trans (ih (by omega) h)
    · have hsmall : i-2^p < 2^p := by omega
      have hp' : 2^p < 2^80 := Nat.pow_lt_pow_right (by decide) (by omega)
      have e : lane (join (2^p) (tags p) (tags p ||| fill p (2^p))) i =
          lane (tags p ||| fill p (2^p)) (i-2^p) := by
        conv => lhs; arg 2; rw [show i = 2^p+(i-2^p) by omega]
        exact join_right ..
      rw [e,lane_or,ih (by omega) hsmall,lane_fill _ _ _ hp' hsmall,
        Nat.or_two_pow_eq_add_of_lt hsmall]
      omega

/-- The mask is constant on each of the first 2^p whole lanes. -/
def clean (p m : Nat) : Bool := ((m ^^^ (m >>> 1)) &&& fill p (2^79-1)) == 0

theorem uniform {p m i : Nat} (ok : clean p m = true) (hi : i < 2^p)
    (r : Nat) (hr : r < 80) : m.testBit (80*i+r) = m.testBit (80*i) := by
  induction r with
  | zero => rfl
  | succ r ih =>
    have h : (fill p (2^79-1)).testBit (80*i+r) = true := by
      have e := congrArg (fun x : Nat ↦ x.testBit r)
        (lane_fill p (2^79-1) i (by decide) hi)
      simpa only [bit, Nat.testBit_two_pow_sub_one, decide_eq_true (show r < 80 by omega),
        decide_eq_true (show r < 79 by omega), Bool.true_and] using e
    unfold clean at ok
    have e := congrArg (fun x : Nat ↦ x.testBit (80*i+r)) (eq_of_beq ok)
    have a : 1 + (80*i+r) = 80*i+r.succ := by omega
    simp [h,a] at e
    exact e.symm.trans (ih (by omega))

def choose (m x y : Nat) := x ^^^ ((x ^^^ y) &&& m)

theorem lane_choose {m x y i : Nat} {b : Bool}
    (ok : ∀ r < 80, m.testBit (80*i+r) = b) :
    lane (choose m x y) i = if b then lane y i else lane x i := by
  cases b
  · simp only [Bool.false_eq_true, if_false]
    apply lane_ext
    intro r hr
    simp [choose,ok r hr]
  · simp only [if_true]
    apply lane_ext
    intro r hr
    simp [choose,ok r hr]

structure Hop where
  d : Nat
  mask : Nat
  both : Bool

def Hop.valid (p : Nat) (s : Hop) : Bool :=
  s.d ≤ 2^p && (s.mask >>> (80*(2^p-s.d))) == 0 && clean p s.mask

def Hop.step (s : Hop) (x : Nat) :=
  let v := if s.both then choose s.mask x (x >>> (80*s.d)) else x
  choose (s.mask <<< (80*s.d)) v (x <<< (80*s.d))

theorem hop_source {p i : Nat} {s : Hop} (ok : s.valid p = true) (hi : i < 2^p) :
    ∃ j < 2^p, ∀ x, lane (s.step x) i = lane x j := by
  simp only [Hop.valid, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ok
  obtain ⟨⟨hd,hb⟩,hc⟩ := ok
  let left := decide (s.d ≤ i) && s.mask.testBit (80 * (i-s.d))
  have hl (r : Nat) (hr : r < 80) :
      (s.mask <<< (80*s.d)).testBit (80*i+r) = left := by
    by_cases h : s.d ≤ i
    · have h' : 80*s.d ≤ 80*i+r := by omega
      have e : 80*i+r-80*s.d = 80*(i-s.d)+r := by omega
      simp only [Nat.testBit_shiftLeft, h', e, left, h, decide_true, Bool.true_and]
      exact uniform hc (by omega) r hr
    · have h' : ¬80*s.d ≤ 80*i+r := by omega
      simp [Nat.testBit_shiftLeft,h',left,h]
  by_cases le : left = true
  · have h : s.d ≤ i := by
      simp only [left,Bool.and_eq_true,decide_eq_true_eq] at le
      exact le.1
    refine ⟨i-s.d, by omega, ?_⟩
    intro x
    rw [Hop.step,lane_choose hl,if_pos le]
    apply lane_ext
    intro r hr
    simp [show 80*i+r ≥ 80*s.d by omega,show 80*i+r-80*s.d = 80*(i-s.d)+r by omega]
  by_cases active : s.both = true ∧ s.mask.testBit (80*i) = true
  · have lim : s.d+i < 2^p := by
      apply Classical.byContradiction
      intro h
      have e := congrArg (fun x : Nat ↦ x.testBit (80*i-80*(2^p-s.d))) hb
      have a : 80*(2^p-s.d)+(80*i-80*(2^p-s.d)) = 80*i := by omega
      simp [a,active.2] at e
    refine ⟨s.d+i, lim, ?_⟩
    intro x
    rw [Hop.step,lane_choose hl,if_neg le,if_pos active.1,lane_choose (uniform hc hi),
      if_pos active.2]
    apply lane_ext
    intro r hr
    rw [Nat.testBit_shiftRight]
    congr 1
    omega
  · refine ⟨i,hi,?_⟩
    intro x
    rw [Hop.step,lane_choose hl,if_neg le]
    split
    · next eq => rw [lane_choose (uniform hc hi), if_neg (fun h ↦ active ⟨eq,h⟩)]
    · rfl

def route (xs : List Hop) (x : Nat) := xs.foldl (fun v s ↦ s.step v) x

theorem route_source {p i : Nat} (xs : List Hop)
    (ok : xs.all (Hop.valid p) = true) (hi : i < 2^p) :
    ∃ j < 2^p, ∀ x, lane (route xs x) i = lane x j := by
  induction xs generalizing i with
  | nil => exact ⟨i,hi,fun _ ↦ rfl⟩
  | cons s xs ih =>
    rw [List.all_cons,Bool.and_eq_true] at ok
    obtain ⟨j,hj,e⟩ := ih ok.2 hi
    obtain ⟨k,hk,h⟩ := hop_source ok.1 hj
    exact ⟨k,hk,fun x ↦ (e (s.step x)).trans (h x)⟩

def check (p table q out : Nat) (xs : List Hop) :=
  decide (p ≤ 80) && xs.all (Hop.valid p) &&
    route xs (tags p) == q && route xs table == out

theorem checked {p table q out : Nat} {xs : List Hop} (ok : check p table q out xs = true)
    (i : Nat) (hi : i < 2^p) :
    lane q i < 2^p ∧ lane out i = lane table (lane q i) := by
  simp only [check, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ok
  obtain ⟨⟨⟨hp,hv⟩,rfl⟩,rfl⟩ := ok
  obtain ⟨j,hj,e⟩ := route_source xs hv hi
  rw [e,e,lane_tags hp hj]
  exact ⟨hj,rfl⟩

end EdenReads
#check EdenReads.checked
#print axioms EdenReads.checked
