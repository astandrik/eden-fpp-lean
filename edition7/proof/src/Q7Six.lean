import Q7Wallet

/-! Decomposition of the six payments before averaging the two exterior inputs. -/
noncomputable section
namespace EdenQuad.Wallet
set_option autoImplicit false

namespace SixProof

variable {G : Rule} {P Q : Two} {w : Charge}

private theorem act_sub (s : Weights) (f g : Atm → ℝ) :
    act s (fun x ↦ f x - g x) = act s f - act s g := by
  apply eq_sub_iff_add_eq.mpr
  rw [← act_add]
  simp only [sub_add_cancel]

private theorem pass_add (G : Rule) (l : Option Row) (a : Atm) (f g : Atm → ℝ) :
    pass G l a (fun x ↦ f x + g x) = pass G l a f + pass G l a g := by
  cases l with
  | none => rfl
  | some i => exact act_add (G i a) f g

private theorem pass_sub (G : Rule) (l : Option Row) (a : Atm) (f g : Atm → ℝ) :
    pass G l a (fun x ↦ f x - g x) = pass G l a f - pass G l a g := by
  cases l with
  | none => rfl
  | some i => exact act_sub (G i a) f g

private theorem pass_const (growth : Growth G) (l : Option Row) (a : Atm) (c : ℝ) :
    pass G l a (fun _ ↦ c) = c := by
  cases l with
  | none => rfl
  | some i => exact act_const growth i a c

private theorem pass_act (G : Rule) (l : Option Row) (a : Atm) (s : Weights) (f : Two) :
    pass G l a (fun y ↦ act s (f y)) = act s (fun u ↦ pass G l a (fun y ↦ f y u)) := by
  cases l with
  | none => rfl
  | some i =>
    simp only [pass]
    induction s with
    | nil => simp [act]
    | cons p s ih =>
      have cons (g : Atm → ℝ) : act (p :: s) g = p.1 * g (some p.2) + act s g := by
        simp only [act, List.map_cons, List.sum_cons]
      simp only [cons, act_add, act_mul, ih]

private theorem pass_swap (G : Rule) (l r : Option Row) (a b : Atm) (f : Two) :
    pass G l a (fun y ↦ pass G r b (f y)) =
      pass G r b (fun x ↦ pass G l a (fun y ↦ f y x)) := by
  cases r with
  | none => rfl
  | some j => exact pass_act G l a (G j b) f

/- The blank case uses equality of the two blank sections, including at none. -/
private theorem paired (growth : Growth G) (hp : Profit P) (hq : Profit Q)
    (pb : ∀ p : Pt, P none (some p) = 1) (qb : ∀ p : Pt, Q none (some p) = 1)
    (q : Charge) (i : Row) (l : Option Row) (a : Atm) (hl : l = none → a = none) (u : Atm) :
    applied G P Q q i a u + outside (applied G P Q q) l u a =
      act (G i u) (P a) - pass G l a (fun y ↦ P y u) + (q i a u + outside q l u a) := by
  cases l with
  | none =>
    have blank : Q none u = P none u := by
      cases u with
      | none => linarith only [hp.symm none none, hq.symm none none]
      | some p => rw [pb, qb]
    simp only [hl rfl, applied, outside, pass, blank, add_zero]
  | some s =>
    have h : act (G s a) (P u) + act (G s a) (fun y ↦ P y u) = 1 := by
      rw [← act_add]
      simp only [hp.symm, act_const growth]
    simp only [outside, applied, pass]
    linarith only [h, hq.symm a u]

private def gap (G : Rule) (P Q : Two) (i j : Row) (x y : Atm) : ℝ :=
  act (G i y) (P x) - act (G j x) (P y) - Q x y

private theorem side_eq (growth : Growth G) (hp : Profit P) (hq : Profit Q)
    (pb : ∀ p : Pt, P none (some p) = 1) (qb : ∀ p : Pt, Q none (some p) = 1)
    (q : Charge) (i j : Row) (l r : Option Row) (a b : Atm) (hl : l = none → a = none) :
    side G (applied G P Q q) i j l r a b =
      triple G i j r b (P a) + pass G r b (fun x ↦ pass G l a (gap G P Q i j x)) +
        side G q i j l r a b := by
  unfold side triple
  rw [← pass_add, ← pass_add]
  apply congrArg (pass G r b)
  funext x
  simp only [paired growth hp hq pb qb q i l a hl, act_add, act_sub]
  rw [← pass_act G l a (G j x) P]
  delta gap
  simp only [applied, pass_add, pass_sub]
  ring

private theorem gap_sum (growth : Growth G) (P : Two) (hq : Profit Q)
    (i j : Row) (l r : Option Row) (a b : Atm) :
    pass G r b (fun x ↦ pass G l a (gap G P Q i j x)) +
      pass G l a (fun y ↦ pass G r b (gap G P Q j i y)) = -1 := by
  have h (x y : Atm) : gap G P Q i j x y + gap G P Q j i y x = -1 := by
    unfold gap
    linarith only [hq.symm x y]
  rw [pass_swap G l r a b (gap G P Q j i)]
  simp only [← pass_add, h, pass_const growth]

private theorem act_nonneg (growth : Growth G) (i : Row) (a : Atm) {f : Atm → ℝ}
    (pos : ∀ t, 0 ≤ f t) : 0 ≤ act (G i a) f := by
  rw [← act_const growth i a 0]
  exact act_mono _ (growth.positive i a) fun p ↦ pos (some p)

private theorem pass_nonneg (growth : Growth G) (l : Option Row) (a : Atm) {f : Atm → ℝ}
    (pos : ∀ t, 0 ≤ f t) : 0 ≤ pass G l a f := by
  cases l with
  | none => exact pos a
  | some i => exact act_nonneg growth i a pos

private theorem side_nonneg (growth : Growth G) (pos : ∀ i a b, 0 ≤ w i a b)
    (i j : Row) (l r : Option Row) (a b : Atm) : 0 ≤ side G w i j l r a b := by
  have outer (u : Atm) : 0 ≤ outside w l u a := by
    cases l with
    | none => exact le_rfl
    | some s => exact pos s u a
  unfold side
  apply pass_nonneg growth
  intro x
  exact add_nonneg (act_nonneg growth j x (fun u ↦ add_nonneg (pos i a u) (outer u)))
    (pass_nonneg growth l a (pos i x))

end SixProof

theorem six_eq {G : Rule} {P Q : Two} (growth : Growth G)
    (hp : Profit P) (hq : Profit Q)
    (pb : ∀ p : Pt, P none (some p) = 1)
    (qb : ∀ p : Pt, Q none (some p) = 1)
    (q : Charge) (i j : Row) (l r : Option Row) (a b : Atm)
    (hl : l = none → a = none) (hr : r = none → b = none) :
    six G (applied G P Q q) i j l r a b =
      allowance G P i j l r a b + six G q i j l r a b := by
  rw [six, SixProof.side_eq growth hp hq pb qb q i j l r a b hl,
    SixProof.side_eq growth hp hq pb qb q j i r l b a hr, allowance, six]
  linarith only [SixProof.gap_sum growth P hq i j l r a b]

theorem six_nonneg {G : Rule} (growth : Growth G)
    {w : Charge} (pos : ∀ i a b, 0 ≤ w i a b)
    (i j : Row) (l r : Option Row) (a b : Atm) :
    0 ≤ six G w i j l r a b :=
  add_nonneg (SixProof.side_nonneg growth pos i j l r a b)
    (SixProof.side_nonneg growth pos j i r l b a)

end EdenQuad.Wallet

#check @EdenQuad.Wallet.six_eq
#check @EdenQuad.Wallet.six_nonneg
#print axioms EdenQuad.Wallet.six_eq
#print axioms EdenQuad.Wallet.six_nonneg
