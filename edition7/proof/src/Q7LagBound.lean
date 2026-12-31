import Q7LagLaw

/-! Transfer the signed correction to the preceding send and the next 55
receives. Keep the incoming atom fixed until the choice of branch is made. -/
noncomputable section
namespace EdenQuad.Wallet
open Finset
set_option autoImplicit false
set_option maxHeartbeats 1000000

namespace LagProof

variable {G : Rule} {w q : Charge} {ρ W : ℝ}
  {u : ℤ → Atm → ℝ} {A N : ℕ → ℤ → Atm → ℝ}
  {h : ℤ} {t : ℕ} {F : (Atm → ℝ) → ℝ}

-- The prefix starts at a fixed atom. Each insertion extends its average.
private structure Average (F : (Atm → ℝ) → ℝ) : Prop where
  mono : ∀ {f g : Atm → ℝ}, (∀ a, f a ≤ g a) → F f ≤ F g
  add : ∀ f g : Atm → ℝ, F (fun a ↦ f a + g a) = F f + F g
  scale : ∀ (c : ℝ) (f : Atm → ℝ), F (fun a ↦ c * f a) = c * F f
  const : ∀ c : ℝ, F (fun _ ↦ c) = c

private theorem act_average (growth : Growth G) (i : Row) (a : Atm) :
    Average (act (G i a)) where
  mono le := act_mono _ (growth.positive i a) fun p ↦ le (some p)
  add := act_add _
  scale := act_mul _
  const := act_const growth i a

private theorem extend (growth : Growth G) (avg : Average F) (i : Row) :
    Average (fun f ↦ F (fun a ↦ act (G i a) f)) where
  mono le := avg.mono fun a ↦ (act_average growth i a).mono le
  add f g := by simp only [act_add, avg.add]
  scale c f := by simp only [act_mul, avg.scale]
  const c := by simp only [act_const growth, avg.const]

private theorem nonneg (avg : Average F) {f : Atm → ℝ} (pos : ∀ a, 0 ≤ f a) :
    0 ≤ F f :=
  (avg.const 0).symm.le.trans (avg.mono pos)

private theorem ev_nonneg (growth : Growth G) (r : List Row) {f : Atm → ℝ}
    (pos : ∀ b, 0 ≤ f b) : 0 ≤ ev G r f :=
  (ev_zero G r).symm.le.trans (ev_mono growth r pos)

/-- The first row of the suffix is paid now. The currently skipped row
enters the prefix only for the next payment. -/
private def future (G : Rule) (w : Charge) : ℕ → Row → List Row → Atm → ℝ
  | 0, _, _ => fun _ ↦ 0
  | _+1, _, [] => fun _ ↦ 0
  | n+1, i, j :: r => fun a ↦ ev G r (w j a) + act (G i a) (future G w n j r)

private theorem future_nonneg (growth : Growth G) (pos : ∀ i a b, 0 ≤ w i a b)
    (n : ℕ) (i : Row) (r : List Row) (a : Atm) : 0 ≤ future G w n i r a := by
  induction n generalizing i r a with
  | zero => exact le_rfl
  | succ n ih =>
    cases r with
    | nil => exact le_rfl
    | cons j r =>
      exact add_nonneg (ev_nonneg growth r (pos j a))
        (nonneg (act_average growth i a) (ih j r))

private theorem move_mass (law : LagLaw G w q ρ u A N) (ht : t < 55)
    (i : Row) (hi : i.h ≤ h+14+9*(t:ℤ)) (avg : Average F)
    (mass : ρ^(t+1) * W ≤ F (N t h)) :
    ρ^(t+1+1) * W ≤ F (fun a ↦ act (G i a) (N (t+1) h)) := by
  calc
    ρ^(t+1+1) * W = ρ * (ρ^(t+1) * W) := by rw [pow_succ]; ring
    _ ≤ ρ * F (N t h) := mul_le_mul_of_nonneg_left mass law.rho.le
    _ = F (fun a ↦ ρ * N t h a) := (avg.scale _ _).symm
    _ ≤ _ := avg.mono fun a ↦ law.move t ht h i a hi

/- An averaged difference can be negative. Only substitute the prefix
lower bound when multiplication by that difference preserves the order. -/
private theorem pay_step (growth : Growth G) (law : LagLaw G w q ρ u A N)
    (ht : t < 55) (j : Row) (r : List Row) (hj : j.h ≤ h+14+9*(t:ℤ))
    (hw : 0 ≤ W) (avg : Average F) (mass : ρ^(t+1) * W ≤ F (N t h)) :
    W * (ev G (j :: r) (A t h) - ev G r (A (t+1) h)) ≤
      (1/50000:ℝ) * F (fun a ↦ ev G r (w j a)) := by
  let d := ev G (j :: r) (A t h) - ev G r (A (t+1) h)
  by_cases hd : 0 ≤ d
  · have averaged (a : Atm) :
        N t h a * d ≤ ρ^(t+1) * (1/50000:ℝ) * ev G r (w j a) := by
      have e : ev G r (fun b ↦ N t h a * (act (G j b) (A t h) - A (t+1) h b)) ≤
          ev G r (fun b ↦ ρ^(t+1) * (1/50000:ℝ) * w j a b) :=
        ev_mono growth r fun b ↦ law.step t ht h j a b hj
      rw [ev_mul, ev_sub, ev_mul] at e
      exact e
    have joint : d * F (N t h) ≤ ρ^(t+1) * (1/50000:ℝ) * F (fun a ↦ ev G r (w j a)) := by
      rw [← avg.scale, ← avg.scale]
      apply avg.mono
      intro a
      rw [mul_comm d]
      exact averaged a
    apply le_of_mul_le_mul_left _ (pow_pos law.rho (t+1))
    calc
      ρ^(t+1) * (W * d) = d * (ρ^(t+1) * W) := by ring
      _ ≤ d * F (N t h) := mul_le_mul_of_nonneg_left mass hd
      _ ≤ _ := joint
      _ = _ := by ring
  · exact (mul_nonpos_of_nonneg_of_nonpos hw (lt_of_not_ge hd).le).trans
      (mul_nonneg (by norm_num) (nonneg avg fun a ↦ ev_nonneg growth r (law.pos j a)))

#print axioms pay_step

/- Carry the same reference height and initial weight through the suffix.
The additive error is charged only at the terminal time. -/
private theorem suffix_bound (growth : Growth G) (law : LagLaw G w q ρ u A N)
    (hw : 0 ≤ W ∧ W ≤ 1) (n : ℕ) (time : t+n = 55) (i : Row) (rows : List Row)
    (hi : i.h ≤ h+14+9*(t:ℤ)) (avg : Average F) (mass : ρ^(t+1) * W ≤ F (N t h)) :
    W * ev G rows (A t h) ≤ 1/10^24 + (1/50000:ℝ) * F (future G w n i rows) := by
  induction n generalizing t i rows F with
  | zero =>
    have ht : t = 55 := by omega
    subst t
    have terminal : ev G rows (A 55 h) ≤ ev G rows (fun _ ↦ 1/10^24) :=
      ev_mono growth rows (law.final h)
    rw [ev_const growth] at terminal
    have z : F (future G w 0 i rows) = 0 := avg.const 0
    rw [z, mul_zero, add_zero]
    exact (mul_le_mul_of_nonneg_left terminal hw.1).trans
      (mul_le_of_le_one_left (by norm_num) hw.2)
  | succ n ih =>
    have ht : t < 55 := by omega
    have rhs : 0 ≤ 1/10^24 + (1/50000:ℝ) * F (future G w (n+1) i rows) :=
      add_nonneg (by norm_num) (mul_nonneg (by norm_num)
        (nonneg avg (future_nonneg growth law.pos _ _ _)))
    cases rows with
    | nil =>
      rw [ev, law.blank, mul_zero]
      exact rhs
    | cons j r =>
      by_cases hj : j.h ≤ h+14+9*(t:ℤ)
      · have current := pay_step growth law ht j r hj hw.1 avg mass
        have later := ih (t := t+1) (by omega) j r (by omega)
          (extend growth avg i) (move_mass law ht i hi avg mass)
        have splitCost : F (future G w (n+1) i (j :: r)) =
            F (fun a ↦ ev G r (w j a)) + F (fun a ↦ act (G i a) (future G w n j r)) :=
          avg.add _ _
        rw [splitCost]
        linarith only [current, later]
      · have z : (fun b ↦ act (G j b) (A t h)) = fun _ ↦ 0 :=
          funext fun b ↦ law.stop t ht h j b (lt_of_not_ge hj)
        rw [ev, z, ev_zero, mul_zero]
        exact rhs

-- The decision between high and first depends only on the incoming atom.
private theorem conditional (growth : Growth G) (law : LagLaw G w q ρ u A N)
    (l i : Row) (r : List Row) (a : Atm) :
    ev G r (q i a) ≤ 1/10^24 + (1/50000:ℝ) *
      (ev G r (fun b ↦ w l b a) + act (G l a) (future G w 55 i r)) := by
  have past : 0 ≤ ev G r (fun b ↦ w l b a) :=
    ev_nonneg growth r fun b ↦ law.pos l b a
  have later : 0 ≤ act (G l a) (future G w 55 i r) :=
    nonneg (act_average growth l a) (future_nonneg growth law.pos 55 i r)
  cases a with
  | none =>
    rw [show q i none = fun _ ↦ 0 from funext (law.empty i), ev_zero]
    exact add_nonneg (by norm_num) (mul_nonneg (by norm_num) (add_nonneg past later))
  | some x =>
    by_cases high : x.1 < l.h
    · have upper : ev G r (q i (some x)) ≤
          ev G r (fun b ↦ (1/50000:ℝ) * w l b (some x)) :=
        ev_mono growth r fun b ↦ law.high i l x b high
      rw [ev_mul] at upper
      exact upper.trans ((mul_le_mul_of_nonneg_left (le_add_of_nonneg_right later)
        (by norm_num : (0:ℝ) ≤ 1/50000)).trans (le_add_of_nonneg_left (by norm_num)))
    · have initial : ρ^(0+1:ℕ) * u i.h (some x) ≤ act (G l (some x)) (N 0 i.h) := by
        rw [pow_one]
        exact law.first i.h l x (le_of_not_gt high)
      have next := suffix_bound growth law (law.unit i.h (some x)) 55 (t := 0)
        rfl i r (by omega) (act_average growth l (some x)) initial
      rw [show q i (some x) = fun b ↦ u i.h (some x) * A 0 i.h b from
        funext (law.init i (some x)), ev_mul]
      exact next.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left
        (le_add_of_nonneg_left past) (by norm_num)))

private theorem average_bound (growth : Growth G) (law : LagLaw G w q ρ u A N)
    (l i : Row) (p r : List Row) :
    both G p r (q i) ≤ 1/10^24 + (1/50000:ℝ) *
      (both G r p (w l) + ev G (l :: p) (future G w 55 i r)) := by
  have e : ev G p (fun a ↦ ev G r (q i a)) ≤
      ev G p (fun a ↦ 1/10^24 + (1/50000:ℝ) *
        (ev G r (fun b ↦ w l b a) + act (G l a) (future G w 55 i r))) :=
    ev_mono growth p (conditional growth law l i r)
  rw [ev_add, ev_const growth, ev_mul, ev_add] at e
  rw [← flip G p r (w l)]
  exact e

#print axioms suffix_bound
#print axioms average_bound

-- Each recursive transition advances the prefix by exactly one row.
-- Once the word is exhausted, all remaining indexed payments vanish.
private theorem future_sum (G : Rule) (w : Charge) (xs : List Row) (n : ℕ)
    {k : ℕ} (hk : k < xs.length) :
    ev G (xs.take k).reverse (future G w n xs[k] (xs.drop (k+1))) =
      ∑ t ∈ range n, receive G w xs (k+1+t) := by
  induction n generalizing k with
  | zero => rw [future, ev_zero, sum_range_zero]
  | succ n ih =>
    by_cases hn : k+1 < xs.length
    · have head : receive G w xs (k+1) =
          ev G (xs.take k).reverse (fun a ↦ ev G (xs.drop (k+2)) (w xs[k+1] a)) := by
        rw [receive, List.getElem?_eq_getElem hn, Nat.add_sub_cancel]
        rfl
      have tail : ev G (xs.take k).reverse (fun a ↦
          act (G xs[k] a) (future G w n xs[k+1] (xs.drop (k+2)))) =
          ∑ t ∈ range n, receive G w xs (k+1+(t+1)) := by
        have e := ih hn
        rw [List.take_succ_eq_append_getElem hk, List.reverse_append,
          List.reverse_singleton, List.singleton_append, ev] at e
        rw [e]
        exact sum_congr rfl fun t _ ↦ congrArg (receive G w xs) (by omega)
      rw [List.drop_eq_getElem_cons hn, future, ev_add, tail, ← head,
        sum_range_succ', Nat.add_zero]
      exact add_comm _ _
    · rw [List.drop_of_length_le (le_of_not_gt hn), future, ev_zero]
      symm
      refine sum_eq_zero fun t _ ↦ ?_
      rw [receive, List.getElem?_eq_none (by omega)]

private theorem receive_nonneg (growth : Growth G) (pos : ∀ i a b, 0 ≤ w i a b)
    (xs : List Row) (k : ℕ) : 0 ≤ receive G w xs k := by
  unfold receive
  split
  · exact le_rfl
  · unfold both
    exact ev_nonneg growth _ fun a ↦ ev_nonneg growth _ (pos _ a)

#print axioms future_sum

end LagProof

theorem lag_bound {G : Rule} {w q : Charge} {ρ : ℝ}
    {u : ℤ → Atm → ℝ} {A N : ℕ → ℤ → Atm → ℝ}
    (growth : Growth G) (law : LagLaw G w q ρ u A N) :
    Lag G w q := by
  intro xs i hi
  cases i with
  | zero =>
    have z : receive G q xs 0 = 0 := by
      rw [receive, List.getElem?_eq_getElem hi]
      change ev G (xs.drop 1) (q xs[0] none) = 0
      rw [show q xs[0] none = fun _ ↦ 0 from funext (law.empty xs[0]), ev_zero]
    rw [z, if_pos rfl, zero_add]
    exact add_nonneg (by norm_num) (mul_nonneg (by norm_num)
      (sum_nonneg fun _ _ ↦ LagProof.receive_nonneg growth law.pos xs _))
  | succ k =>
    have hk : k < xs.length := by omega
    have a := LagProof.average_bound growth law xs[k] xs[k+1]
      (xs.take k).reverse (xs.drop (k+2))
    have pre : (xs.take (k+1)).reverse = xs[k] :: (xs.take k).reverse := by
      rw [List.take_succ_eq_append_getElem hk, List.reverse_append,
        List.reverse_singleton, List.singleton_append]
    rw [← pre, LagProof.future_sum G w xs 55 hi] at a
    rw [if_neg (Nat.succ_ne_zero k), show k.succ - 1 = k by omega,
      send, List.getElem?_eq_getElem hk, receive, List.getElem?_eq_getElem hi]
    exact a

end EdenQuad.Wallet

#check @EdenQuad.Wallet.lag_bound
#print axioms EdenQuad.Wallet.lag_bound
