import X7Band
import X7Frame

/-! The geometric comparison and the projected signs meet here. Each
physical triple uses a single lower matrix. Different eligibility
rectangles of that matrix may use different prices and auxiliary rays. -/
namespace Signed1329.Route
open Finset Layout Gate
set_option autoImplicit false
set_option maxHeartbeats 5500000
set_option maxRecDepth 20000

def ContactSigns : Prop := ∀ d u v : Nat, d < 21 → u < 11 → v < 11 →
    (d = 0 → u ≤ v) → ∀ l r : Nat, 13 ≤ l → 13 ≤ r →
    admissible d l → admissible 0 r → allowed d u v l r →
    0 ≤ ∑ i ∈ range (nx d), weight d l i *
      (∑ j ∈ range (nx 0), cBase d u v i j * weight 0 r j)

def aux (c : Cells) : Raw1329.Input := ⟨c,0,fun _ ↦ 0⟩
def Covers (e : Nat) (c : Cells) (boxes : List Rectangle) : Prop :=
  ∀ b ∈ boxes, Ray.reduced e 0 b.1 b.2 (fun i j ↦ (aux c).record j i)

abbrev Selector := Nat → Nat → Nat → Nat
abbrev Height := Nat → Nat → Nat
abbrev Panels := Nat → List Rectangle

def rowOK (select : Selector) (level : Height) (boxes : Panels) (n d : Nat) : Bool :=
  all 11 fun u => all 11 fun v =>
    (d == 0 && v < u) ||
    let k := select d u v
    decide (k < n) && Gate.route d (level d k) u v (boxes k)

def AllCases (level : Height) (mat : Nat → Cells) (boxes : Panels) (n : Nat) : Prop :=
  ∀ k < n, ∀ d : Nat, Covers (level d k) (mat k) (boxes k)

theorem combine {select Q : Selector} {P : Nat → Nat} {level : Height}
    {mat : Nat → Cells} {boxes : Panels} {n : Nat}
    (packet : ∀ d u v : Nat, d < 21 → u < 11 → v < 11 → Q d u v = packetBase d u v)
    (center : ∀ d : Nat, P d = Packed1329.stripe d)
    (checks : ∀ d u v : Nat, d < 21 → u < 11 → v < 11 → (d = 0 → u ≤ v) →
      let k := select d u v
      let e := level d k
      (decide (d ≤ e) && Layout.test (Q d u v) (P d) (mat k) d e) = true)
    (filter : ∀ d < 21, rowOK select level boxes n d = true)
    (sign : AllCases level mat boxes n) : ContactSigns := by
  intro d u v hd hu hv ho l r hl hr al ar ok
  have q := checks d u v hd hu hv ho
  dsimp only at q
  rw [packet d u v hd hu hv,center,Bool.and_eq_true,decide_eq_true_eq] at q
  have chk := of_all (of_all (filter d hd) _ hu) _ hv
  simp only [Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at chk
  have c := chk.resolve_left (by rintro ⟨dz,lt⟩; exact (Nat.not_lt_of_le (ho dz)) lt)
  obtain ⟨b,hb,hL,hR⟩ := routed hd hu hv hl hr al ar ok c.2
  have low := sign _ c.1 d b hb
  have cmp := Frame.test_ok hd hu hv q.1 (aux (mat (select d u v))) q.2
  apply Lift.monotone q.1 low cmp al ar
  · simpa only [Scan.code,Scan.slide,if_neg (show l ≠ 0 by omega),
      if_neg (show ¬ l < 13 by omega)] using hL
  · simpa only [Scan.code,Scan.slide,if_neg (show r ≠ 0 by omega),
      if_neg (show ¬ r < 13 by omega)] using hR

theorem interval_join {p m n : Nat} {C : Nat → Prop}
    (x : ∀ k : Nat, p ≤ k → k < m → C k)
    (y : ∀ k : Nat, m ≤ k → k < n → C k) :
    ∀ k : Nat, p ≤ k → k < n → C k := by
  intro k h j
  by_cases hk : k < m
  · exact x k h hk
  · exact y k (le_of_not_gt hk) j

theorem interval_one {k : Nat} {C : Nat → Prop} (a : C k) :
    ∀ i : Nat, k ≤ i → i < k+1 → C i := by
  intro i hi hj
  rw [show i=k by omega]
  exact a

end Signed1329.Route
#check Signed1329.Route.combine
#print axioms Signed1329.Route.combine
