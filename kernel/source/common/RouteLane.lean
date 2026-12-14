import Std

/-! Block lookup on a packed natural. The payload and its address are
carried in the same lane. No switch setting is trusted. -/
namespace WideRoute
def lane (w x i : Nat) := (x >>> (w*i)) % (2^w)

def trim (w n x : Nat) := x % (1 <<< (w*n))

def join (w n x y : Nat) := trim w n x ||| (y <<< (w*n))

def part (w a n x : Nat) := trim w n (x >>> (w*a))

def fill (w : Nat) : Nat → Nat → Nat
  | 0, c => c
  | p+1, c =>
    let z := fill w p c
    join w (2^p) z z

theorem bit (w x i r : Nat) :
    (lane w x i).testBit r = (decide (r < w) && x.testBit (w*i+r)) := by
  simp only [lane, Nat.testBit_mod_two_pow,Nat.testBit_shiftRight]

theorem lane_ext {w x y i j : Nat}
    (h : ∀ r < w, x.testBit (w*i+r) = y.testBit (w*j+r)) : lane w x i = lane w y j := by
  apply Nat.eq_of_testBit_eq
  intro r
  by_cases hr : r < w
  · simp [bit,hr,h r hr]
  · simp [bit,hr]

theorem inside {w i n r : Nat} (hi : i < n) (hr : r < w) : w*i+r < w*n := by
  have e := Nat.mul_le_mul_left w hi
  rw [Nat.mul_succ] at e
  omega

theorem join_left (w x y : Nat) {i n : Nat} (hi : i < n) :
    lane w (join w n x y) i = lane w x i := by
  apply lane_ext
  intro r hr
  have h := inside hi hr
  simp [join,trim,Nat.shiftLeft_eq 1,h,Nat.not_le.mpr h]

theorem join_right (w x y n i : Nat) : lane w (join w n x y) (n+i) = lane w y i := by
  apply lane_ext
  intro r hr
  have h : w*(n+i)+r ≥ w*n := by rw [Nat.mul_add];omega
  have u : w*(n+i)+r-w*n = w*i+r := by rw [Nat.mul_add];omega
  simp [join,trim,Nat.shiftLeft_eq 1,h,Nat.not_lt.mpr h,u]

theorem part_lane {w n x i : Nat} (a : Nat) (hi : i < n) :
    lane w (part w a n x) i = lane w x (a+i) := by
  apply lane_ext
  intro r hr
  have h := inside hi hr
  simp [part,trim,Nat.shiftLeft_eq 1,h,Nat.mul_add,Nat.add_assoc]

theorem lane_fill (w p c i : Nat) (hc : c < 2^w) (hi : i < 2^p) :
    lane w (fill w p c) i = c := by
  induction p generalizing i with
  | zero =>
    have : i = 0 := by simpa using hi
    simp [this,fill,lane,Nat.mod_eq_of_lt hc]
  | succ p ih =>
    rw [Nat.pow_succ] at hi
    rw [fill]
    by_cases h : i < 2^p
    · exact (join_left _ _ _ h).trans (ih i h)
    · rw [show i = 2^p+(i-2^p) by omega,join_right]
      exact ih _ (by omega)

def clean (w p m : Nat) : Bool := ((m ^^^ (m >>> 1)) &&& fill w p (2^(w-1)-1)) == 0

theorem uniform {w p m i : Nat} (ok : clean w p m = true) (hi : i < 2^p)
    (r : Nat) (hr : r < w) : m.testBit (w*i+r) = m.testBit (w*i) := by
  induction r with
  | zero => rfl
  | succ r ih =>
    have h : (fill w p (2^(w-1)-1)).testBit (w*i+r) = true := by
      have l : 2^(w-1)-1 < 2^w := by
        have h := Nat.pow_lt_pow_right (by decide : 1 < 2) (show w-1 < w by omega)
        exact Nat.lt_of_le_of_lt (Nat.sub_le ..) h
      have e := congrArg (fun x : Nat ↦ x.testBit r) (lane_fill w p (2^(w-1)-1) i l hi)
      simpa only [bit,Nat.testBit_two_pow_sub_one,decide_eq_true (show r < w by omega),
        decide_eq_true (show r < w-1 by omega),Bool.true_and] using e
    unfold clean at ok
    have e := congrArg (fun x : Nat ↦ x.testBit (w*i+r)) (eq_of_beq ok)
    have a : 1+(w*i+r) = w*i+r.succ := by omega
    simp [h,a] at e
    exact e.symm.trans (ih (by omega))

def choose (m x y : Nat) := x ^^^ ((x ^^^ y) &&& m)

theorem lane_choose {w m x y i : Nat} {b : Bool}
    (ok : ∀ r < w, m.testBit (w*i+r) = b) :
    lane w (choose m x y) i = if b then lane w y i else lane w x i := by
  cases b
  · simp only [Bool.false_eq_true,if_false]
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

def Hop.valid (w p : Nat) (s : Hop) : Bool :=
  s.d ≤ 2^p && (s.mask >>> (w*(2^p-s.d))) == 0 && clean w p s.mask &&
    (!s.both || (s.mask &&& (s.mask <<< (w*s.d))) == 0)

def Hop.plain (w : Nat) (s : Hop) (x : Nat) :=
  let v := if s.both then choose s.mask x (x >>> (w*s.d)) else x
  choose (s.mask <<< (w*s.d)) v (x <<< (w*s.d))

def Hop.step (w : Nat) (s : Hop) (x : Nat) :=
  if s.both then
    let z := (x ^^^ (x >>> (w*s.d))) &&& s.mask
    x ^^^ (z ||| (z <<< (w*s.d)))
  else choose (s.mask <<< (w*s.d)) x (x <<< (w*s.d))

theorem step_eq {w p : Nat} {s : Hop} (ok : s.valid w p = true) (x : Nat) :
    s.step w x = s.plain w x := by
  by_cases b : s.both = true
  · have eq : s.mask &&& (s.mask <<< (w*s.d)) = 0 := by
      simp only [Hop.valid,b,Bool.not_true,Bool.false_or,Bool.and_eq_true,beq_iff_eq] at ok
      exact ok.2
    apply Nat.eq_of_testBit_eq
    intro i
    have E := congrArg (fun z : Nat ↦ z.testBit i) eq
    simp only [Nat.testBit_and,Nat.testBit_shiftLeft,Nat.zero_testBit] at E
    simp only [Hop.step,Hop.plain,choose,b,if_true,Nat.testBit_and,Nat.testBit_xor,
      Nat.testBit_or,Nat.testBit_shiftLeft,Nat.testBit_shiftRight]
    by_cases h : i ≥ w*s.d
    · rw [Nat.add_sub_of_le h]
      simp only [decide_eq_true h,Bool.true_and] at E ⊢
      revert E
      generalize x.testBit (i-w*s.d) = a
      generalize x.testBit i = b
      generalize x.testBit (w*s.d+i) = c
      generalize s.mask.testBit i = u
      generalize s.mask.testBit (i-w*s.d) = v
      cases a <;> cases b <;> cases c <;> cases u <;> cases v <;> decide
    · simp [h]
  · simp [Hop.step,Hop.plain,b]

theorem hop_source {w p i : Nat} {s : Hop} (ok : s.valid w p = true)
    (hi : i < 2^p) : ∃ j < 2^p, ∀ x, lane w (s.step w x) i = lane w x j := by
  have step := step_eq ok
  simp only [Hop.valid,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at ok
  obtain ⟨⟨⟨hd,hb⟩,hc⟩,_⟩ := ok
  let left := decide (s.d ≤ i) && s.mask.testBit (w * (i-s.d))
  have hl (r : Nat) (hr : r < w) :
      (s.mask <<< (w*s.d)).testBit (w*i+r) = left := by
    by_cases h : s.d ≤ i
    · have h' := Nat.mul_le_mul_left w h
      have e : w*i+r-w*s.d = w*(i-s.d)+r := by rw [Nat.mul_sub]; omega
      simp only [Nat.testBit_shiftLeft,show w*i+r ≥ w*s.d by omega,e,left,h,decide_true,
        Bool.true_and]
      exact uniform hc (by omega) r hr
    · have h' : ¬w*s.d ≤ w*i+r := Nat.not_le.mpr (inside (Nat.lt_of_not_ge h) hr)
      simp [Nat.testBit_shiftLeft,h',left,h]
  by_cases le : left = true
  · have h : s.d ≤ i := by
      simp only [left,Bool.and_eq_true,decide_eq_true_eq] at le
      exact le.1
    refine ⟨i-s.d,by omega,?_⟩
    intro x
    rw [step,Hop.plain,lane_choose hl,if_pos le]
    apply lane_ext
    intro r hr
    have h' := Nat.mul_le_mul_left w h
    simp [show w*i+r ≥ w*s.d by omega,show w*i+r-w*s.d = w*(i-s.d)+r by rw [Nat.mul_sub];omega]
  by_cases active : s.both = true ∧ s.mask.testBit (w*i) = true
  · have lim : s.d+i < 2^p := by
      apply Classical.byContradiction
      intro h
      have u := Nat.mul_le_mul_left w (show 2^p-s.d ≤ i by omega)
      have e := congrArg (fun x : Nat ↦ x.testBit (w*i-w*(2^p-s.d))) hb
      have a : w*(2^p-s.d)+(w*i-w*(2^p-s.d)) = w*i := by omega
      simp [a,active.2] at e
    refine ⟨s.d+i,lim,?_⟩
    intro x
    rw [step,Hop.plain,lane_choose hl,if_neg le,if_pos active.1,lane_choose (uniform hc hi),
      if_pos active.2]
    apply lane_ext
    intro r hr
    rw [Nat.testBit_shiftRight,Nat.mul_add,Nat.add_assoc]
  · refine ⟨i,hi,?_⟩
    intro x
    rw [step,Hop.plain,lane_choose hl,if_neg le]
    split
    · next eq => rw [lane_choose (uniform hc hi), if_neg (fun h ↦ active ⟨eq,h⟩)]
    · rfl

def route (w : Nat) (xs : List Hop) (x : Nat) := xs.foldl (fun v s ↦ s.step w v) x

theorem route_source {w p i : Nat} (xs : List Hop)
    (ok : xs.all (Hop.valid w p) = true) (hi : i < 2^p) :
    ∃ j < 2^p, ∀ x, lane w (route w xs x) i = lane w x j := by
  induction xs generalizing i with
  | nil => exact ⟨i,hi,fun _ ↦ rfl⟩
  | cons s xs ih =>
    rw [List.all_cons,Bool.and_eq_true] at ok
    obtain ⟨j,hj,e⟩ := ih ok.2 hi
    obtain ⟨k,hk,h⟩ := hop_source ok.1 hj
    exact ⟨k,hk,fun x ↦ (e (s.step w x)).trans (h x)⟩

end WideRoute
#print axioms WideRoute.route_source
