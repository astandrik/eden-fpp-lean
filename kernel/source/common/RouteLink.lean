import RoutePlan

/-! Address anchoring, checked joins and exact comparisons to grouped requests. -/
namespace WideRoute
def tagSeq (w : Nat) : Nat → Nat
  | 0 => 0
  | p+1 =>
    let z := tagSeq w p
    join w (2^p) z (z ||| fill w p (2^p))

theorem lane_or (w x y i : Nat) : lane w (x ||| y) i = lane w x i ||| lane w y i := by
  apply Nat.eq_of_testBit_eq
  intro r
  by_cases h : r < w <;> simp [bit,h]

theorem lane_and (w x y i : Nat) : lane w (x &&& y) i = lane w x i &&& lane w y i := by
  apply Nat.eq_of_testBit_eq
  intro r
  by_cases h : r < w <;> simp [bit,h]

theorem lane_tags {w p i : Nat} (hp : p ≤ w) (hi : i < 2^p) :
    lane w (tagSeq w p) i = i := by
  induction p generalizing i with
  | zero =>
    have : i = 0 := by simpa using hi
    simp [this,tagSeq,lane]
  | succ p ih =>
    rw [Nat.pow_succ] at hi
    rw [tagSeq]
    by_cases h : i < 2^p
    · exact (join_left _ _ _ h).trans (ih (by omega) h)
    · have hsmall : i-2^p < 2^p := by omega
      have hp' : 2^p < 2^w := Nat.pow_lt_pow_right (by decide) (by omega)
      have e : lane w (join w (2^p) (tagSeq w p) (tagSeq w p ||| fill w p (2^p))) i =
          lane w (tagSeq w p ||| fill w p (2^p)) (i-2^p) := by
        conv => lhs; arg 3; rw [show i = 2^p+(i-2^p) by omega]
        exact join_right ..
      rw [e,lane_or,ih (by omega) hsmall,lane_fill _ _ _ _ hp' hsmall,
        Nat.or_two_pow_eq_add_of_lt hsmall]
      omega

def ids (w p x : Nat) := x &&& fill w p (2^24-1)

theorem lane_ids {w p i : Nat} (hw : 24 ≤ w) (hi : i < 2^p) (x : Nat) :
    lane w (ids w p x) i = lane w x i % 2^24 := by
  have ha : 2^24-1 < 2^w := Nat.lt_of_lt_of_le (by decide : 2^24-1 < 2^24)
    (Nat.pow_le_pow_right (by decide) hw)
  rw [ids,lane_and,lane_fill _ _ _ _ ha hi,Nat.and_two_pow_sub_one_eq_mod]

def anchor (w p page x : Nat) :=
  decide (p ≤ 24 ∧ 2^p*page + 2^p ≤ 13448351) &&
   ids w p x == (fill w p (2^p*page) ||| tagSeq w p)

theorem anchor_sound {w p page x : Nat} {T : Nat → Nat} (hw : 24 ≤ w)
    (reference : ∀ i < 2^p, lane w x i = T (2^p*page+i))
    (ok : anchor w p page x = true) : tagged w (2^p) x T := by
  simp only [anchor,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at ok
  obtain ⟨⟨hp,hl⟩,eq⟩ := ok
  intro i hi
  have h : 2^p*page < 2^w := Nat.lt_of_lt_of_le
    (by omega : 2^p*page < 2^24) (Nat.pow_le_pow_right (by decide) hw)
  have link := congrArg (fun z ↦ lane w z i) eq
  rw [lane_ids hw hi,lane_or,lane_fill _ _ _ _ h hi,lane_tags (Nat.le_trans hp hw) hi,
      ← Nat.two_pow_add_eq_or_of_lt hi] at link
  dsimp only
  rw [link]
  exact ⟨by omega,reference i hi⟩

def expand (w p : Nat) : Nat → Nat → Nat
  | 0,x => x
  | r+1,x =>
    let z := expand w p r x
    join w (2^(p+r)) z z

theorem tagged_expand {w p x : Nat} {T : Nat → Nat} (h : tagged w (2^p) x T) (r : Nat) :
    tagged w (2^(p+r)) (expand w p r x) T := by
  induction r with
  | zero => exact h
  | succ r ih =>
    rw [expand,← Nat.add_assoc,Nat.pow_succ,Nat.mul_two]
    exact tagged_join ih ih

theorem tagged_choose {w p x y m : Nat} {T : Nat → Nat} (a : tagged w (2^p) x T)
    (b : tagged w (2^p) y T) (ok : clean w p m = true) :
    tagged w (2^p) (choose m x y) T := by
  intro i hi
  dsimp only
  rw [lane_choose (uniform ok hi)]
  split
  · exact b i hi
  · exact a i hi

def linked (w p groups out : Nat) :=
  ids w p (groups >>> 101) == ids w p out

theorem linked_at {w p groups out i : Nat} (hw : 125 ≤ w) (hi : i < 2^p)
    (ok : linked w p groups out = true) :
    lane w out i % 2^24 = (lane w groups i >>> 101) % 2^24 := by
  have e := congrArg (fun z ↦ lane w z i) (eq_of_beq ok)
  have hw' : 24 ≤ w := by omega
  rw [lane_ids hw' hi,lane_ids hw' hi] at e
  rw [← e]
  apply Nat.eq_of_testBit_eq
  intro r
  by_cases h : r < 24
  · simp only [Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,bit,decide_eq_true h,
      decide_eq_true (show r < w by omega),decide_eq_true (show 101+r < w by omega),Bool.true_and]
    congr 1
    omega
  · simp only [Nat.testBit_mod_two_pow,decide_eq_false h,Bool.false_and]

def Answers (w n groups out : Nat) (T : Nat → Nat) :=
  ∀ i < n, let d := (lane w groups i >>> 101) % 2^24
           d < 13448351 ∧ lane w out i = T d

theorem answer {w p groups out : Nat} {T : Nat → Nat} (hw : 125 ≤ w)
    (h : tagged w (2^p) out T) (ok : linked w p groups out = true) :
    Answers w (2^p) groups out T := by
  intro i hi
  dsimp only
  rw [← linked_at hw hi ok]
  exact h i hi

end WideRoute
#print axioms WideRoute.anchor_sound
#print axioms WideRoute.tagged_choose
#print axioms WideRoute.tagged_expand
#print axioms WideRoute.answer
