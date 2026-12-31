import Q7Wallet

/-! Global cost of the six nonnegative payments. The correction may have either
sign. All indices refer to rows of the word, starting at zero. -/
noncomputable section
namespace EdenQuad.Wallet
open Finset
set_option autoImplicit false
set_option maxHeartbeats 1200000

variable {G : Rule} {I P Q : Two} {E w q : Charge} {eps lam : ℝ}
  {xs : List Row} {k T : ℕ} {f : Field}

private theorem mean_const (growth : Growth G) (u v : List Row) (x : ℝ) :
    both G u v (fun _ _ ↦ x) = x := by
  simp only [both, ev_const growth]

private theorem complement (growth : Growth G) (hp : Profit P) (u v : List Row) :
    both G u v P + both G v u P = 1 := by
  rw [← flip G u v P, ← both_add]
  simp_rw [hp.symm]
  exact mean_const growth _ _ _

private theorem mean_applied (G : Rule) (P Q : Two) (q : Charge) (i : Row)
    (u v : List Row) :
    both G u v (applied G P Q q i) =
      both G u (i :: v) P - both G u v Q + both G u v (q i) := by
  unfold applied
  rw [both_add, both_sub, on_right]

/- Pair the two payments at the *same* row. The last two terms below account
for the one-row offset between the two cancellations. -/
private def credit (G : Rule) (P Q : Two) (xs : List Row) (k : ℕ) : ℝ :=
  both G (xs.take (k-1)).reverse (xs.drop k) P -
  both G (xs.take (k-1)).reverse (xs.drop (k+1)) Q +
  both G (xs.take k).reverse (xs.drop (k+1)) P

private theorem credit_step (growth : Growth G) (hp : Profit P) (hq : Profit Q)
    (q : Charge) (hk : k < xs.length) :
    receive G (applied G P Q q) xs k + send G (applied G P Q q) xs k =
      credit G P Q xs k - credit G P Q xs (k+1) +
        receive G q xs k + send G q xs k := by
  simp only [receive, send, List.getElem?_eq_getElem hk, mean_applied, credit,
    Nat.add_sub_cancel]
  rw [List.drop_eq_getElem_cons hk, List.take_succ_eq_append_getElem hk,
    List.reverse_append, List.reverse_singleton, List.singleton_append]
  linarith only [complement growth hp (xs[k] :: (xs.take k).reverse) (xs.drop (k+2)),
    complement growth hq (xs.take k).reverse (xs.drop (k+2))]

private theorem credit_ends (growth : Growth G) (hp : Profit P) (hq : Profit Q)
    (pb : ∀ p : Pt, P none (some p) = 1) (qb : ∀ p : Pt, Q none (some p) = 1)
    (ne : xs ≠ []) :
    credit G P Q xs 0 - credit G P Q xs xs.length = 1 := by
  have blank (l : List Row) : both G [] l P = both G [] l Q := by
    have e : P none = Q none := by
      funext a
      cases a with
      | none => linarith only [hp.symm none none, hq.symm none none]
      | some p => rw [pb, qb]
    simp only [both, ev, e]
  have right (l : List Row) : both G l [] P = both G l [] Q := by
    linarith only [complement growth hp [] l, complement growth hq [] l, blank l]
  have start : both G [] xs P = 1 := by
    cases xs with
    | nil => contradiction
    | cons i l => exact ev_fixed growth i l (P none) 1 pb
  have last : both G xs.reverse [] P = 0 := by
    have e : both G [] xs.reverse P = 1 := by
      generalize he : xs.reverse = ys
      cases ys with
      | nil => exact False.elim (ne (List.reverse_eq_nil_iff.mp he))
      | cons i l => exact ev_fixed growth i l (P none) 1 pb
    linarith only [complement growth hp [] xs.reverse, e]
  simp only [credit, Nat.zero_sub, List.take_zero, List.reverse_nil, List.drop_zero,
    List.drop_length, List.drop_of_length_le (Nat.le_succ xs.length), List.take_length]
  rw [start, last, blank (xs.drop (0+1)), right (xs.take (xs.length-1)).reverse]
  ring

private def sumR (G : Rule) (w : Charge) (xs : List Row) :=
  ∑ k ∈ range xs.length, receive G w xs k

private def sumS (G : Rule) (w : Charge) (xs : List Row) :=
  ∑ k ∈ range xs.length, send G w xs k

private theorem signed_sum (growth : Growth G) (hp : Profit P) (hq : Profit Q)
    (pb : ∀ p : Pt, P none (some p) = 1) (qb : ∀ p : Pt, Q none (some p) = 1)
    (q : Charge) (ne : xs ≠ []) :
    sumR G (applied G P Q q) xs + sumS G (applied G P Q q) xs =
      1 + sumR G q xs + sumS G q xs := by
  have h := sum_congr (s₁ := range xs.length) rfl
    (fun k hk ↦ credit_step growth hp hq q (xs := xs) (mem_range.mp hk))
  rw [sum_add_distrib, sum_add_distrib, sum_add_distrib, sum_range_sub',
    credit_ends growth hp hq pb qb ne] at h
  exact h

private theorem reverse_receive (G : Rule) (w : Charge) (hk : k < xs.length) :
    receive G w xs.reverse k = send G w xs (xs.length-1-k) := by
  have l : xs.drop (xs.length - (k-1)) = xs.drop (xs.length-1-k+2) := by
    by_cases z : k = 0
    · rw [List.drop_of_length_le (by omega), List.drop_of_length_le (by omega)]
    · rw [show xs.length - (k-1) = xs.length-1-k+2 by omega]
  rw [receive, send, List.getElem?_reverse hk, List.take_reverse, List.reverse_reverse,
    List.drop_reverse, l, show xs.length - (k+1) = xs.length-1-k by omega]

private theorem reverse_R (G : Rule) (w : Charge) (xs : List Row) :
    sumR G w xs.reverse = sumS G w xs := by
  rw [sumR, sumS, List.length_reverse, ← sum_range_reflect (send G w xs)]
  exact sum_congr rfl fun _ hk ↦ reverse_receive G w (mem_range.mp hk)

private theorem reverse_S (G : Rule) (w : Charge) (xs : List Row) :
    sumS G w xs.reverse = sumR G w xs := by
  rw [← reverse_R, List.reverse_reverse]

private theorem mean_nonneg (growth : Growth G) (pos : ∀ i a b, 0 ≤ w i a b)
    (i : Row) (u v : List Row) : 0 ≤ both G u v (w i) := by
  rw [← both_zero G u v]
  exact ev_mono growth u fun a ↦ ev_mono growth v (pos i a)

private theorem receive_nonneg (growth : Growth G) (pos : ∀ i a b, 0 ≤ w i a b)
    (xs : List Row) (k : ℕ) : 0 ≤ receive G w xs k := by
  unfold receive
  split
  · exact le_rfl
  · exact mean_nonneg growth pos _ _ _

private theorem send_nonneg (growth : Growth G) (pos : ∀ i a b, 0 ≤ w i a b)
    (xs : List Row) (k : ℕ) : 0 ≤ send G w xs k := by
  unfold send
  split
  · exact le_rfl
  · exact mean_nonneg growth pos _ _ _

/- A nonnegative, zero-extended sequence pays for each of its shifts once. -/
private theorem shift_le (p : ℕ → ℝ) {m n : ℕ} (hm : m ≤ n)
    (pos : ∀ i, 0 ≤ p i) (stop : ∀ i, n ≤ i → p i = 0) (d : ℕ) :
    ∑ i ∈ range m, p (i+d) ≤ ∑ i ∈ range n, p i := by
  have e := sum_range_add p d n
  have z : ∑ i ∈ range d, p (n+i) = 0 := sum_eq_zero fun i _ ↦ stop _ (by omega)
  rw [Nat.add_comm d n, sum_range_add p n d, z, add_zero] at e
  rw [e]
  refine le_trans ?_ (le_add_of_nonneg_left (sum_nonneg (fun i _ ↦ pos i)))
  simp_rw [Nat.add_comm d]
  exact sum_le_sum_of_subset_of_nonneg (range_mono hm) fun i _ _ ↦ pos _

private def prev (p : ℕ → ℝ) (k : ℕ) := if k = 0 then 0 else p (k-1)

private theorem prev_le (p : ℕ → ℝ) {m n : ℕ} (hm : m ≤ n) (pos : ∀ i, 0 ≤ p i) :
    ∑ i ∈ range m, prev p i ≤ ∑ i ∈ range n, p i := by
  cases m with
  | zero =>
    rw [sum_range_zero]
    exact sum_nonneg fun i _ ↦ pos i
  | succ m =>
    rw [sum_range_succ']
    simp only [prev, Nat.succ_ne_zero, if_false, Nat.add_sub_cancel, if_true, add_zero]
    exact sum_le_sum_of_subset_of_nonneg (range_mono (by omega : m ≤ n)) fun i _ _ ↦ pos i

private theorem shift_R (growth : Growth G) (pos : ∀ i a b, 0 ≤ w i a b)
    {m : ℕ} (hm : m ≤ xs.length) (d : ℕ) :
    ∑ k ∈ range m, receive G w xs (k+d) ≤ sumR G w xs := by
  apply shift_le _ hm (receive_nonneg growth pos xs) _ d
  intro i hi
  rw [receive, List.getElem?_eq_none hi]

private theorem shift_S (growth : Growth G) (pos : ∀ i a b, 0 ≤ w i a b)
    {m : ℕ} (hm : m ≤ xs.length) (d : ℕ) :
    ∑ k ∈ range m, send G w xs (k+d) ≤ sumS G w xs := by
  apply shift_le _ hm (send_nonneg growth pos xs) _ d
  intro i hi
  rw [send, List.getElem?_eq_none hi]

private theorem lag_sum (growth : Growth G) (pos : ∀ i a b, 0 ≤ w i a b)
    (lag : Lag G w q) (xs : List Row) :
    sumR G q xs ≤ (xs.length : ℝ) * (1 / 10^24) +
      1/50000 * (sumS G w xs + 55 * sumR G w xs) := by
  have past : ∑ i ∈ range xs.length, prev (send G w xs) i ≤ sumS G w xs :=
    prev_le _ le_rfl (send_nonneg growth pos xs)
  have future : (∑ i ∈ range xs.length, ∑ t ∈ range 55, receive G w xs (i+1+t)) ≤
      55 * sumR G w xs := by
    rw [sum_comm]
    calc
      _ ≤ ∑ _t ∈ range 55, sumR G w xs := by
        refine sum_le_sum fun t _ ↦ ?_
        simp_rw [Nat.add_assoc]
        exact shift_R growth pos le_rfl (1+t)
      _ = _ := by rw [sum_const, card_range, nsmul_eq_mul]; norm_num
  have h : sumR G q xs ≤ ∑ i ∈ range xs.length,
      (1/10^24 + (1/50000:ℝ) * (prev (send G w xs) i +
        ∑ t ∈ range 55, receive G w xs (i+1+t))) :=
    sum_le_sum fun i hi ↦ lag xs i (mem_range.mp hi)
  rw [sum_add_distrib, ← mul_sum, sum_add_distrib, sum_const, card_range, nsmul_eq_mul] at h
  exact h.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left
    (add_le_add past future) (by norm_num)))

private theorem word_bound (growth : Growth G) (hp : Profit P) (hq : Profit Q)
    (pb : ∀ p : Pt, P none (some p) = 1) (qb : ∀ p : Pt, Q none (some p) = 1)
    (pos : ∀ i a b, 0 ≤ applied G P Q q i a b) (lag : Lag G (applied G P Q q) q)
    (ne : xs ≠ []) :
    sumR G (applied G P Q q) xs + sumS G (applied G P Q q) xs ≤
      (1 + 2 * (xs.length : ℝ) / 10^24) / (1 - 12/10000) := by
  have fw := lag_sum growth pos lag xs
  have bw := lag_sum growth pos lag xs.reverse
  rw [List.length_reverse, reverse_R, reverse_S, reverse_R] at bw
  have rn : 0 ≤ sumR G (applied G P Q q) xs :=
    sum_nonneg fun i _ ↦ receive_nonneg growth pos xs i
  have sn : 0 ≤ sumS G (applied G P Q q) xs :=
    sum_nonneg fun i _ ↦ send_nonneg growth pos xs i
  apply (le_div_iff₀ (by norm_num : (0:ℝ) < 1 - 12/10000)).mpr
  linarith only [signed_sum growth hp hq pb qb q ne, fw, bw, rn, sn]

#print axioms word_bound

/- Open a contact at the two exterior rows. If an exterior is absent,
its insertion is the identity and its own payment vanishes. -/
private def prepend (l : Option Row) (u : List Row) := l.toList ++ u

private theorem mean_pair (G : Rule) (I : Two) (E : Charge) (i j : Row)
    (l r : Option Row) (u v : List Row) :
    both G (prepend l u) (prepend r v) (contact G I E i j) =
      both G u v (pairValue G I E i j l r) := by
  cases l with
  | none => cases r <;> rfl
  | some s =>
    change both G (s :: u) (prepend r v) _ = _
    unfold pairValue
    rw [on_left]
    cases r <;> simp only [both, ev, exchange_act, pass, prepend,
      Option.toList, List.cons_append, List.nil_append]

private theorem mean_side (G : Rule) (w : Charge) (i j : Row)
    (l r : Option Row) (u v : List Row) :
    both G u v (side G w i j l r) =
      both G u (j :: prepend r v) (w i) +
      both G (j :: prepend r v) u (outside w l) +
      both G (prepend r v) (prepend l u) (w i) := by
  have openR : both G u v (side G w i j l r) =
      both G u (prepend r v) (fun a x ↦
        act (G j x) (fun y ↦ w i a y + outside w l y a) +
        pass G l a (fun y ↦ w i x y)) := by cases r <;> rfl
  rw [openR, both_add, ← on_right G u (prepend r v) j
    (fun a y ↦ w i a y + outside w l y a), both_add,
    flip G u (j :: prepend r v) (outside w l),
    flip G u (prepend r v) (fun x a ↦ pass G l a (w i x))]
  cases l <;> rfl

private def prior (xs : List Row) : ℕ → Option Row
  | 0 => none
  | k+1 => xs[k]?

private theorem left_rows (xs : List Row) (k : ℕ) :
    prepend (prior xs k) (xs.take (k-1)).reverse = (xs.take k).reverse := by
  cases k with
  | zero => rfl
  | succ k =>
    rw [prior, Nat.add_sub_cancel, List.take_add_one (i := k), List.reverse_append]
    cases xs[k]? <;> rfl

private theorem right_rows (xs : List Row) (k : ℕ) :
    prepend xs[k]? (xs.drop (k+1)) = xs.drop k :=
  List.drop_eq_getElem?_toList_append.symm

private theorem prior_send (G : Rule) (w : Charge) (xs : List Row) (k : ℕ) :
    both G (xs.drop (k+1)) (xs.take (k-1)).reverse (outside w (prior xs k)) =
      prev (send G w xs) k := by
  cases k with
  | zero => exact both_zero G _ _
  | succ k =>
    simp only [prior, prev, Nat.succ_ne_zero, if_false, Nat.add_sub_cancel, send]
    cases xs[k]? with
    | none => exact both_zero G _ _
    | some _ => rfl

private theorem next_receive (G : Rule) (w : Charge) (xs : List Row) (k : ℕ) :
    both G (xs.take (k-1)).reverse (xs.drop (k+1)) (outside w xs[k]?) =
      receive G w xs k := by
  unfold receive
  cases xs[k]? with
  | none => exact both_zero G _ _
  | some _ => rfl

private def payments (G : Rule) (w : Charge) (xs : List Row) (k : ℕ) :=
  (receive G w xs k + prev (send G w xs) k + send G w xs k) +
  (send G w xs (k+1) + receive G w xs (k+2) + receive G w xs (k+1))

private theorem six_at (G : Rule) (w : Charge) {i j : Row}
    (hi : xs[k]? = some i) (hj : xs[k+1]? = some j) :
    both G (xs.take (k-1)).reverse (xs.drop (k+3))
      (six G w i j (prior xs k) xs[k+2]?) = payments G w xs k := by
  have left : i :: (xs.take k).reverse = (xs.take (k+1)).reverse := by
    rw [List.take_add_one, hi, List.reverse_append]
    rfl
  have right : j :: xs.drop (k+2) = xs.drop (k+1) := by
    rw [← right_rows xs (k+1), hj]
    rfl
  unfold six
  rw [both_add, flip G _ _ (side G w j i xs[k+2]? (prior xs k)),
    mean_side, mean_side, left_rows, right_rows xs (k+2), left, right,
    prior_send, payments, ← next_receive G w xs (k+2)]
  simp only [receive, send, hi, hj, Nat.add_sub_cancel]
  rfl

private theorem payments_sum (growth : Growth G) (pos : ∀ i a b, 0 ≤ w i a b)
    {m : ℕ} (hm : m ≤ xs.length) :
    ∑ k ∈ range m, payments G w xs k ≤ 3 * (sumR G w xs + sumS G w xs) := by
  simp only [payments, sum_add_distrib]
  have p := prev_le _ hm (send_nonneg growth pos xs)
  have r0 := shift_R growth pos hm 0
  have s0 := shift_S growth pos hm 0
  simp only [Nat.add_zero] at r0 s0
  change ∑ i ∈ range m, prev (send G w xs) i ≤ sumS G w xs at p
  linarith only [p, r0, s0, shift_S growth pos hm 1,
    shift_R growth pos hm 2, shift_R growth pos hm 1]

#print axioms six_at
#print axioms payments_sum

/- Only atoms with positive weight must satisfy the support floor. -/
private theorem act_mono_support (s : Weights) (pos : ∀ t ∈ s, 0 ≤ t.1)
    {g h : Atm → ℝ} (le : ∀ t ∈ s, 0 < t.1 → g (some t.2) ≤ h (some t.2)) :
    act s g ≤ act s h := by
  induction s with
  | nil => exact le_rfl
  | cons t s ih =>
    have a : t.1 * g (some t.2) ≤ t.1 * h (some t.2) := by
      rcases (pos t (List.mem_cons_self ..)).eq_or_lt with e | p
      · simp only [← e, zero_mul, le_refl]
      · exact mul_le_mul_of_nonneg_left (le t (List.mem_cons_self ..) p) p.le
    have b := ih (fun u hu ↦ pos u (List.mem_cons_of_mem _ hu))
      (fun u hu ↦ le u (List.mem_cons_of_mem _ hu))
    simpa only [act, List.map_cons, List.sum_cons] using add_le_add a b

private theorem input_mono (growth : Growth G) (sf : SupportFloor G) (ok : Admissible T f)
    {z : ℤ} {rows : List Row} (head : rows.head? = outer T f z)
    {u v : Atm → ℝ} (le : ∀ a, RealInput T f z a → u a ≤ v a) :
    ev G rows u ≤ ev G rows v := by
  by_cases insideZ : inside T z
  · rw [outer, if_pos insideZ] at head
    obtain ⟨tail, rfl⟩ := List.head?_eq_some_iff.mp head
    apply ev_mono growth tail
    intro a
    apply act_mono_support _ (growth.positive _ _)
    intro t ht hp
    apply le
    rw [RealInput, if_pos insideZ]
    exact ⟨_, rfl, sf _ (ok.size z insideZ) a t ht hp⟩
  · rw [outer, if_neg insideZ, List.head?_eq_none_iff] at head
    subst rows
    exact le none (by rw [RealInput, if_neg insideZ])

private theorem average_contact (growth : Growth G) (sf : SupportFloor G)
    (ok : Admissible T f) (test : Local G I E w eps lam) {y : ℤ}
    (lo : inside T y) (hi : inside T (y+1)) {u v : List Row}
    (a : u.head? = outer T f (y-2)) (b : v.head? = outer T f (y+3)) :
    let l := outer T f (y-1)
    let r := outer T f (y+2)
    let i := f y
    let j := f (y+1)
    both G (prepend l u) (prepend r v) (contact G I E i j) ≤
      eps + lam * both G u v (six G w i j l r) := by
  intro l r i j
  have h : both G u v (pairValue G I E i j l r) ≤
      both G u v (fun x z ↦ eps + lam * six G w i j l r x z) := by
    apply input_mono growth sf ok a
    intro x hx
    apply input_mono growth sf ok b
    intro z hz
    exact test _ _ _ _ _ _ (ok.pair y lo hi x z hx hz)
  rw [both_add, mean_const growth, both_mul] at h
  rw [mean_pair]
  exact h

/- Physical indices. A wall of 2T contacts already contains both end rows. -/
-- Specify the index type explicitly to move the coercion inside the map.
private theorem seg_as_map (f : Field) (z : ℤ) (n : ℕ) :
    seg f z n = (List.range n).map (fun i : ℕ ↦ f (z+(i:ℤ))) := by
  unfold seg
  generalize List.range n = l
  induction l with
  | nil => rfl
  | cons i l ih =>
    change f (z + (i:ℤ)) :: _ = _
    rw [List.map_cons]
    exact congrArg (List.cons _) ih

private def wall (T : ℕ) (f : Field) := seg f (-(T:ℤ)) (2*T+1)

private theorem wall_length (T : ℕ) (f : Field) : (wall T f).length = 2*T+1 := by
  simp only [wall, seg_as_map, List.length_map, List.length_range]

private theorem wall_get (f : Field) (hk : k ≤ 2*T) :
    (wall T f)[k]? = some (f (-(T:ℤ)+k)) := by
  rw [wall, seg_as_map, List.getElem?_map, List.getElem?_range (by omega : k < 2*T+1)]
  rfl

private theorem wall_outer (T : ℕ) (f : Field) (k : ℕ) :
    (wall T f)[k]? = outer T f (-(T:ℤ)+k) := by
  by_cases hk : k ≤ 2*T
  · rw [wall_get f hk, outer, if_pos (by unfold inside; omega)]
  · rw [List.getElem?_eq_none (by rw [wall_length]; omega),
      outer, if_neg (by unfold inside; omega)]

private theorem prior_outer (T : ℕ) (f : Field) (k : ℕ) :
    prior (wall T f) k = outer T f (-(T:ℤ)+k-1) := by
  cases k with
  | zero => rw [prior, outer, if_neg (by unfold inside; omega)]
  | succ k =>
    rw [prior, wall_outer, show -(T:ℤ) + ↑(k+1) - 1 = -(T:ℤ)+k by omega]

private theorem west_input (f : Field) (hk : k < 2*T) :
    ((wall T f).take (k-1)).reverse.head? = outer T f (-(T:ℤ)+k-2) := by
  cases k with
  | zero =>
    rw [outer, if_neg (by unfold inside; omega)]
    rfl
  | succ k =>
    cases k with
    | zero =>
      rw [outer, if_neg (by unfold inside; omega)]
      rfl
    | succ k =>
      rw [Nat.add_sub_cancel, List.take_add_one, wall_get f (by omega), List.reverse_append,
        outer, if_pos (by unfold inside; omega),
        show -(T:ℤ) + ↑(k+1+1) - 2 = -(T:ℤ)+k by omega]
      rfl

private theorem wall_drop (f : Field) (hk : k < 2*T) :
    (wall T f).drop (k+2) = seg f (-(T:ℤ)+k+2) (2*T-(k+1)) := by
  have e : wall T f = seg f (-(T:ℤ)) (k+2) ++ seg f (-(T:ℤ)+k+2) (2*T-(k+1)) := by
    rw [wall, show 2*T+1 = (k+2) + (2*T-(k+1)) by omega]
    simp only [seg_as_map]
    rw [List.range_add, List.map_append, List.map_map]
    congr 1
    apply List.map_congr_left
    intro j _
    simp only [Function.comp_apply]
    exact congrArg f (by omega)
  rw [e, List.drop_left' (by simp only [seg_as_map, List.length_map, List.length_range])]

private theorem cut_payments (growth : Growth G) (sf : SupportFloor G)
    (ok : Admissible T f) (test : Local G I E w eps lam) (hk : k < 2*T) :
    cut G I E T f k ≤ eps + lam * payments G w (wall T f) k := by
  let y := -(T:ℤ)+k
  have lo : inside T y := by unfold inside y; omega
  have hi : inside T (y+1) := by unfold inside y; omega
  have b : ((wall T f).drop (k+3)).head? = outer T f (y+3) := by
    rw [List.head?_drop, wall_outer, show -(T:ℤ) + ↑(k+3) = y+3 by unfold y; omega]
  have r : (wall T f)[k+2]? = outer T f (y+2) := by
    rw [wall_outer, show -(T:ℤ) + ↑(k+2) = y+2 by unfold y; omega]
  have j : (wall T f)[k+1]? = some (f (y+1)) := by
    rw [wall_get f hk, show -(T:ℤ) + ↑(k+1) = y+1 by unfold y; omega]
  have h := average_contact growth sf ok test lo hi (west_input f hk) b
  dsimp only at h
  have l : prior (wall T f) k = outer T f (y-1) := prior_outer T f k
  rw [← l, ← r, left_rows, right_rows (wall T f) (k+2),
    six_at G w (wall_get f hk.le) j] at h
  have left : (wall T f).take k = seg f (-(T:ℤ)) k := by
    simp only [wall, seg_as_map, ← List.map_take, List.take_range,
      min_eq_left (by omega : k ≤ 2*T+1)]
  rw [left, wall_drop f hk] at h
  exact h

#print axioms cut_payments

theorem bound {G : Rule} {I P Q : Two} {E q : Charge} {eps lam : ℝ}
    (growth : Growth G) (sf : SupportFloor G) (hp : Profit P) (hq : Profit Q)
    (pb : ∀ p : Pt, P none (some p) = 1)
    (qb : ∀ p : Pt, Q none (some p) = 1)
    (pos : ∀ i a b, 0 ≤ applied G P Q q i a b)
    (lag : Lag G (applied G P Q q) q)
    (local_test : Local G I E (applied G P Q q) eps lam)
    (hl : 0 ≤ lam) {T : ℕ} {f : Field} (ht : 0 < T) (ok : Admissible T f) :
    Total G I E T f ≤ quote (2*T) eps lam := by
  have hm : 2*T ≤ (wall T f).length := by rw [wall_length]; omega
  have ne : wall T f ≠ [] := by
    intro h
    rw [h, List.length_nil] at hm
    exact (Nat.not_lt_of_ge hm) (Nat.mul_pos (by omega) ht)
  have cap := (payments_sum growth pos hm).trans
    (mul_le_mul_of_nonneg_left (word_bound growth hp hq pb qb pos lag ne)
      (by norm_num : (0:ℝ) ≤ 3))
  rw [wall_length, Nat.cast_add, Nat.cast_one] at cap
  have h : Total G I E T f ≤ ∑ k ∈ range (2*T),
      (eps + lam * payments G (applied G P Q q) (wall T f) k) :=
    sum_le_sum fun k hk ↦ cut_payments growth sf ok local_test (mem_range.mp hk)
  rw [sum_add_distrib, ← mul_sum, sum_const, card_range, nsmul_eq_mul] at h
  refine h.trans ((add_le_add le_rfl (mul_le_mul_of_nonneg_left cap hl)).trans ?_)
  unfold quote
  exact le_of_eq (by ring)

end EdenQuad.Wallet

#check @EdenQuad.Wallet.bound
#print axioms EdenQuad.Wallet.bound
