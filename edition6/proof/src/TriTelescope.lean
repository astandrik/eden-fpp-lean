import TriExternal

/-! The exact three-step cancellation on a finite open wall. At the first
and last pair a missing exterior leaves the empty message unchanged. -/
noncomputable section
namespace EdenTri
open Finset
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000

variable {T L k : ℕ} {f : Field} {G : Rule} {I W : Two} {E : Row → Two}
  {ε lam : ℝ}

theorem both_const (growth : Growth G) (l r : List Row) (a : ℝ) :
    both G l r (fun _ _ ↦ a) = a := by
  simp only [both,ev_const growth]

theorem both_mono (growth : Growth G) (l r : List Row) {c d : Two}
    (h : ∀ a b, c a b ≤ d a b) : both G l r c ≤ both G l r d :=
  ev_mono growth l (fun a ↦ ev_mono growth r (h a))

theorem both_profit (growth : Growth G) (win : Profit W) (l r : List Row) :
    both G l r W + both G r l W = 1 := by
  rw [← flip G l r W,← both_add]
  simp_rw [win.symm]
  exact both_const growth _ _ _

theorem use_exteriors (G : Rule) (l r : Option Row) (u v : List Row) (c : Two) :
    both G (includeRow l u) (includeRow r v) c =
      both G u v (fun a b ↦ pass G l a (fun x ↦ pass G r b (c x))) := by
  cases l with
  | none => cases r <;> rfl
  | some i =>
    rw [includeRow,on_left]
    cases r <;> simp only [both,includeRow,pass,ev,exchange_act]

theorem triple_gain (G : Rule) (W : Two) (i j : Row) (r : Option Row)
    (u v : List Row) :
    both G u v (fun a b ↦ triple G i j r b (W a)) =
      both G u (i :: j :: includeRow r v) W := by
  cases r <;> rfl

theorem allowance_mean (growth : Growth G) (win : Profit W) (i j : Row)
    (l r : Option Row) (u v : List Row) :
    both G u v (allowance G W i j l r) =
      both G u (i :: j :: includeRow r v) W -
        both G (j :: i :: includeRow l u) v W := by
  unfold allowance
  rw [both_sub,both_add,both_const growth,triple_gain,
    flip G u v (fun b a ↦ triple G j i l a (W b)),triple_gain]
  linarith only [both_profit growth win v (j :: i :: includeRow l u)]

theorem average_test (growth : Growth G) (sf : SupportFloor G) (ok : Valid T L f)
    (win : Profit W) (tests : PairTests G I W E ε lam) (y : ℤ)
    (lo : inside T y) (hi : inside T (y+1))
    {u v : List Row} (a : HasBody T f (y-2) u) (b : HasBody T f (y+3) v) :
    let l := outer T f (y-1)
    let r := outer T f (y+2)
    let i := f y
    let j := f (y+1)
    both G (includeRow l u) (includeRow r v) (contact G I E i j) ≤
      ε + lam * (both G u (i :: j :: includeRow r v) W -
        both G (j :: i :: includeRow l u) v W) := by
  intro l r i j
  have t : both G u v (pairValue G I E i j l r) ≤
      both G u v (fun x z ↦ ε + lam * allowance G W i j l r x z) := by
    apply a.mono growth sf ok
    intro a ha
    apply b.mono growth sf ok
    intro b hb
    exact tests _ _ _ _ _ _ (pair_ok ok lo hi ha hb)
  rw [both_add,both_const growth,both_mul,allowance_mean growth win] at t
  rw [use_exteriors]
  exact t

/-- Skip the row immediately to the left of boundary k.
The two extreme values use empty messages at the ends. -/
def psi (G : Rule) (W : Two) (T : ℕ) (f : Field) (k : ℕ) :=
  both G (west T f (k-1)).reverse (rest T f k) W

theorem psi_le (growth : Growth G) (win : Profit W) (T : ℕ) (f : Field) (k : ℕ) :
    0 ≤ psi G W T f k ∧ psi G W T f k ≤ 1 := by
  unfold psi
  constructor
  · rw [← both_const growth (west T f (k-1)).reverse (rest T f k) 0]
    exact both_mono growth _ _ (fun a b ↦ (win.bounds a b).1)
  · rw [← both_const growth (west T f (k-1)).reverse (rest T f k) 1]
    exact both_mono growth _ _ (fun a b ↦ (win.bounds a b).2)

theorem cut_bound (growth : Growth G) (sf : SupportFloor G) (ok : Valid T L f)
    (win : Profit W) (tests : PairTests G I W E ε lam) (hk : k < 2*T) :
    cut G I E T f k ≤ ε + lam * (psi G W T f k - psi G W T f (k+3)) := by
  have lo := pos_valid hk.le
  have hi : inside T (pos T k+1) := by rw [← pos_succ]; exact pos_valid hk
  have next : HasBody T f (pos T k+3) (rest T f (k+3)) := by
    rw [show pos T k+3 = pos T (k+3) by unfold pos; omega]
    exact right_body T (k+3) f
  have t := average_test growth sf ok win tests _ lo hi (left_body hk.le f) next
  dsimp only at t
  have openR : rest T f (k+2) = includeRow (outer T f (pos T k+2)) (rest T f (k+3)) := by
    rw [show pos T k+2 = pos T (k+2) by unfold pos; omega]
    exact right_open T (k+2) f
  rw [← openR,← left_open hk.le f] at t
  have rest2 : rest T f (k+2) = seg f (pos T k+2) (2*T-(k+1)) := by
    unfold rest pos
    congr 1 <;> omega
  have a : rest T f k = f (pos T k) :: f (pos T k+1) :: rest T f (k+2) := by
    rw [rest_cons f hk.le,rest_cons f hk,pos_succ]
  have b : (west T f (k+3-1)).reverse =
      f (pos T k+1) :: f (pos T k) :: (west T f k).reverse := by
    rw [show k+3-1=k+1+1 by omega]
    simp only [west_succ,List.reverse_append,List.reverse_singleton,
      List.singleton_append,pos_succ]
  rw [psi,psi,a,b]
  rw [rest2] at t ⊢
  exact t

theorem shifted_sum (s : ℕ → ℝ) (n : ℕ) :
    (∑ k ∈ range n, (s k - s (k+3))) =
      s 0 + s 1 + s 2 - (s n + s (n+1) + s (n+2)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ,ih]
    ring

theorem total_bound (growth : Growth G) (sf : SupportFloor G) (ok : Valid T L f)
    (win : Profit W) (tests : PairTests G I W E ε lam) (hl : 0 ≤ lam) :
    Total G I E T f ≤ ((2*T:ℕ):ℝ)*ε + 3*lam := by
  have h : Total G I E T f ≤ ∑ k ∈ range (2*T),
      (ε + lam * (psi G W T f k - psi G W T f (k+3))) :=
    sum_le_sum fun k hk ↦ cut_bound growth sf ok win tests (mem_range.mp hk)
  have bounds (k : ℕ) := psi_le growth win T f k
  have cap : ∑ k ∈ range (2*T), (psi G W T f k - psi G W T f (k+3)) ≤ 3 := by
    rw [shifted_sum]
    linarith only [(bounds 0).2,(bounds 1).2,(bounds 2).2,
      (bounds (2*T)).1,(bounds (2*T+1)).1,(bounds (2*T+2)).1]
  rw [sum_add_distrib,← mul_sum,sum_const,card_range,nsmul_eq_mul] at h
  linarith only [h,mul_le_mul_of_nonneg_left cap hl]

end EdenTri
#print axioms EdenTri.allowance_mean
#print axioms EdenTri.cut_bound
#check EdenTri.total_bound
#print axioms EdenTri.total_bound
