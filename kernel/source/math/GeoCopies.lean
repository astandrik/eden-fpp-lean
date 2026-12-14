import GeoCount

/-! Interpretation of the three base-five copy digits. Constant tags may
use the ordinary support or the new arrival. A copied tag is covered by
the corresponding enabled predecessor independently of all other flags. -/
namespace WideGeo
set_option exponentiation.threshold 1024
set_option maxHeartbeats 1500000
variable {s t g v i j m : Nat}

theorem bit_adv (g : Nat) : adv g = g.testBit 83 := by
  rw [adv,Bool.beq_eq_decide_eq,Nat.decide_shiftRight_mod_two_eq_one]

theorem move_bit (g m : Nat) (hj : j<3) :
    (move g m).testBit j = copy (origin g j) m := by
  have hc : j=0 ∨ j=1 ∨ j=2 := by omega
  unfold move
  have f : ∀ a b c : Bool, let x : Nat := (if a then 1 else 0) +
      (if b then 2 else 0) + (if c then 4 else 0)
    x.testBit 0 = a ∧ x.testBit 1 = b ∧ x.testBit 2 = c := by decide
  have r := f (copy (origin g 0) m) (copy (origin g 1) m) (copy (origin g 2) m)
  rcases hc with rfl|rfl|rfl
  · exact r.1
  · exact r.2.1
  · exact r.2.2

theorem member_mask (x m i : Nat) :
    (mask x m).testBit i = true ↔ (base x).testBit i = true ∨
      ∃ j < 3, m.testBit j = true ∧ (tag x j).testBit i = true := by
  have opt (j) : (if m.testBit j then tag x j else 0).testBit i = true ↔
      m.testBit j = true ∧ (tag x j).testBit i = true := by
    cases h : m.testBit j <;> simp
  simp only [mask,Nat.testBit_or,Bool.or_eq_true,opt]
  constructor
  · rintro (((a|a)|a)|a)
    · exact .inl a
    · exact .inr ⟨0,by decide,a⟩
    · exact .inr ⟨1,by decide,a⟩
    · exact .inr ⟨2,by decide,a⟩
  · rintro (a|⟨j,hj,b⟩)
    · exact .inl (.inl (.inl a))
    have hc : j=0 ∨ j=1 ∨ j=2 := by omega
    rcases hc with rfl|rfl|rfl
    · exact .inl (.inl (.inr b))
    · exact .inl (.inr b)
    · exact .inr b

def known (s g m : Nat) := (mask s m <<< 13) ||| target g

theorem base_bit (m : Nat) (h : (common s g).testBit i = true) :
    (known s g m).testBit i = true := by
  simp only [common,known,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_shiftLeft,
    Bool.and_eq_true] at h ⊢
  exact h.imp_left fun a ↦ ⟨a.1,(member_mask ..).mpr (.inl a.2)⟩

private theorem enabled_copy {z : Nat} (h : copy z m = true) :
    z = 1 ∨ (z = 2 ∧ m.testBit 0 = true) ∨ (z = 3 ∧ m.testBit 1 = true) ∨
      (z = 4 ∧ m.testBit 2 = true) := by
  unfold copy at h
  split at h
  · exact .inl (by assumption)
  split at h
  next v =>
    have cases : z = 2 ∨ z = 3 ∨ z = 4 := by omega
    rcases cases with rfl|rfl|rfl
    · exact .inr (.inl ⟨rfl,h⟩)
    · exact .inr (.inr (.inl ⟨rfl,h⟩))
    · exact .inr (.inr (.inr ⟨rfl,h⟩))
  · contradiction

private theorem active_tag (g : Nat) (hj : j<3) (a : m.testBit j = true)
    (h : (tag s j <<< 13).testBit i = true) :
    (known s g m).testBit i = true := by
  simp only [known,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_shiftLeft,
    Bool.and_eq_true] at h ⊢
  exact .inl ⟨h.1,(member_mask ..).mpr (.inr ⟨j,hj,a,h.2⟩)⟩

theorem copied_bit (hj : j<3) (a : (move g m).testBit j = true)
    (h : (available s g j).testBit i = true) : (known s g m).testBit i = true := by
  rw [move_bit g m hj] at a
  unfold available at h
  rcases enabled_copy a with e|⟨e,b⟩|⟨e,b⟩|⟨e,b⟩
  · rw [e] at h
    exact base_bit m h
  · rw [e] at h
    exact active_tag g (by decide : 0<3) b h
  · rw [e] at h
    exact active_tag g (by decide : 1<3) b h
  · rw [e] at h
    exact active_tag g (by decide : 2<3) b h

/-- Boolean support at every destination bit. The bit's origin is fixed or
comes from one active predecessor, never from their statistical average. -/
theorem Supply.provide (ok : Supply s t g) (hit : (mask t (move g m)).testBit v = true)
    (wire : ∀ x : Nat, x.testBit v = true → (required g x).testBit i = true) :
    (known s g m).testBit i = true := by
  have sub {x y : Nat} (eq : (x &&& y) = x) (on : x.testBit i = true) :
      y.testBit i = true := by
    have e := congrArg (fun z : Nat ↦ z.testBit i) eq
    simpa only [Nat.testBit_and,on,Bool.true_and] using e
  rcases (member_mask ..).mp hit with hb|⟨j,hj,en,hb⟩
  · exact base_bit m (sub ok.1 (wire _ hb))
  · exact copied_bit hj en (sub (ok.2 j hj) (wire _ hb))

end WideGeo
