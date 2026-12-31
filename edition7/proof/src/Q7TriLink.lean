import Q7TriMicro
import Q7TriOverlay

/-! Use the guard and all right columns of the original tree, the fitted source,
and every supplement. Each queried right profile has a checked price. -/
noncomputable section
namespace EdenQuad.Tri
open Paid Gain Cash GridFee
open EdenSeven (Cut Tree)
open EdenSeven.Reprice (Pay beam checkBill billOK near far Overlay used
  Completed Repair removed repairs examine deleted reduced spot)
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000
set_option exponentiation.threshold 40000000

def Claim (alpha : Alpha) (tilt : Height) (d m n : ℕ) (g : Bool) :=
  ∀ t : ℕ, t < 416 → ∀ z : ℤ,
  admiss (GridFee.left d m) (must (GridFee.left d m) (GridFee.right n) (!g)) t z →
  ∀ u : ℕ, u < 416 → ∀ w : ℤ,
  admiss (GridFee.right n) (must (GridFee.right n) (GridFee.left d m) g) u w →
  mass (gate t z) (pin t z) (fun a ↦ mass (gate u w) (pin u w) (entry d m n a)) ≤
    E*K^2 + K * cross
      (lookup alpha tilt (GridFee.left d m) (GridFee.right n) t z)
      (lookup alpha tilt (GridFee.right n) (GridFee.left d m) u w)

def Claims (alpha : Alpha) (tilt : Height) (d m n : ℕ) :=
  ∀ g, chosen d m n g → Claim alpha tilt d m n g

variable {alpha : Alpha} {tilt : Height} {i j : Row} {d m n t u mask : ℕ}
    {z w : ℤ} {L R : Pay} {s r : Tree} {xs : List EdenSeven.Atlas}
    {vs : List Repair} {g : Bool} {v : Repair}

theorem claimed {a b : Six} {f : ℕ → ℤ}
    (ht : t < 416) (hu : u < 416)
    (right : ∀ l < cols d, project d m n l u w ≤ K * (E + f l))
    (left : push t z (extend d f) ≤ cross a b) :
    mass (gate t z) (pin t z) (fun x ↦ mass (gate u w) (pin u w) (entry d m n x)) ≤
      E*K^2 + K * cross a b := by
  have upper (p : Pt) : push u w (entry d m n p) ≤ K * (E + extend d f p) := by
    unfold entry
    by_cases hi : 40 ≤ p.1
    · simp only [extend,if_pos hi,push_zero,add_zero]
      exact mul_nonneg Kp.le (by decide)
    simp only [extend,if_neg hi]
    exact right _ (col_lt (lt_of_not_ge hi))
  simp only [mass_pin ht,mass_pin hu]
  refine (push_mono (t:=t) (z:=z) upper).trans ?_
  rw [push_mul,push_add]
  exact (mul_le_mul_of_nonneg_left (add_le_add (push_one t z) left) Kp.le).trans
    (by apply le_of_eq; ring)

theorem reading_bill (price : Sheet alpha tilt i j R) (good : checkBill v R = true)
    (hu : v.t < 416) (low : -54 ≤ w) (up : w ≤ 53) (e : v.k = (w+54).toNat) :
    ∀ k, beam v.bill k ≤ lookup alpha tilt i j v.t w k := by
  have all : ∀ k, billOK v R k = true := by
    simp only [checkBill,Bool.and_eq_true] at good
    rcases good with ⟨⟨⟨⟨⟨a,b⟩,c⟩,h⟩,p⟩,q⟩
    intro k
    fin_cases k
    · exact a
    · exact b
    · exact c
    · exact h
    · exact p
    · exact q
  intro k
  have tested := all k
  rw [billOK,decide_eq_true_eq,e] at tested
  change beam v.bill k ≤ (digit 256 (R k + bias).toNat (addr v.t w) : ℤ) - 2^255 at tested
  rw [(price k).reading (by decide +kernel) hu low up,add_sub_cancel_right] at tested
  exact tested

theorem kept {k : ℕ} (absent : ∀ x ∈ vs, spot x.t x.k ≠ k) :
    (deleted (removed vs)).testBit k = false := by
  induction vs with
  | nil => simp [deleted,removed]
  | cons x xs ih =>
    have here := absent x (List.mem_cons_self ..)
    have later := ih (fun v hv ↦ absent v (List.mem_cons_of_mem _ hv))
    change ((1 <<< spot x.t x.k) ||| deleted (removed xs)).testBit k = false
    rw [Nat.testBit_or,Nat.one_shiftLeft,Nat.testBit_two_pow_of_ne here,later]
    rfl

theorem covered (mark : Marks mask u w) :
    Marks (reduced mask (removed vs)) u w ∨
      ∃ x ∈ vs, spot x.t x.k = 256*addr u w+255 := by
  by_cases found : ∃ x ∈ vs, spot x.t x.k = 256*addr u w+255
  · exact Or.inr found
  left
  have no := kept (vs:=vs) (k:=256*addr u w+255) (fun x hx h ↦ found ⟨x,hx,h⟩)
  unfold Marks at mark ⊢
  rw [reduced,Nat.testBit_xor,mark,no]
  rfl

theorem extend_mix (d : ℕ) (rs : List Ray) (u : ℕ) (w : ℤ) :
    extend d (fun k ↦ mix rs u w (fun x ↦ x.col k)) =
      (fun p ↦ mix rs u w (fun x ↦ extend d x.col p)) := by
  funext p
  by_cases hi : 40 ≤ p.1
  · simp only [extend,if_pos hi]
    induction rs with
    | nil => simp [mix]
    | cons r rs ih => rw [mix_cons,mul_zero,zero_add,← ih]
  simp only [extend,if_neg hi]

theorem pass
    (hd : d ≤ 16) (fit : Raw.Fitted d m n xs)
    (h : DataOK alpha tilt)
    (left : Sheet alpha tilt (GridFee.left d m) (GridFee.right n) L)
    (right : Sheet alpha tilt (GridFee.right n) (GridFee.left d m) R)
    (old : EdenSeven.guard s = true ∧
      EdenSeven.twin s EdenSeven.book d (flagR d m n g) 0 xs = true)
    (cert : Completed d (flagL d m n g) (flagR d m n g) L R xs s r vs) :
    Claim alpha tilt d m n g := by
  intro t ht z hz u hu w hw
  obtain ⟨lo,hi,ml⟩ := side_contains hd _ _ _ ht _ hz
  obtain ⟨low,up,mr⟩ := right_contains _ _ _ hu _ hw
  have positive := lookup_pos h (GridFee.left d m) (GridFee.right n) t z
  rcases covered (vs:=vs) mr with good | ⟨v,hv,eq⟩
  · have onright := lit_column book_proved fit old.1 old.2 hu low up mr
    refine claimed ht hu onright ?_
    have upper := preserve hd left cert.common.checked ht lo hi ml hu low up
      (o:=0) (Bool.and_eq_true_iff.mp old.1).1
    rw [extend_mix,push_mix]
    refine upper.trans ?_
    rw [cross_mix]
    exact cross_mono positive (far_bound right cert.common.safe cert.common.paid hu low up good)
  have tests : examine d (flagL d m n g) L R xs v = true := List.all_eq_true.mp cert.rest _ hv
  simp only [examine,Bool.and_eq_true,decide_eq_true_eq] at tests
  obtain ⟨⟨⟨⟨tv,kv⟩,nl⟩,nr⟩,cols⟩ := tests
  unfold spot addr at eq
  have su : v.t = u := by omega
  have sw : v.k = (w+54).toNat := by omega
  subst u
  refine claimed ht hu (direct fit cols tv low up sw) ?_
  exact (beam_sign hd left nl ht lo hi ml).trans
    (cross_mono positive (reading_bill right nr tv low up sw))

theorem one_claim (a : Claim alpha tilt d m n false) (distinct : ¬shared d m n) :
    Claims alpha tilt d m n := by
  rintro (_|_) h
  · exact a
  exact (distinct (h rfl)).elim

theorem two_claims (a : Claim alpha tilt d m n false) (b : Claim alpha tilt d m n true) :
    Claims alpha tilt d m n := by
  rintro (_|_) _
  · exact a
  exact b

end EdenQuad.Tri
#check EdenQuad.Tri.pass
#print axioms EdenQuad.Tri.covered
#print axioms EdenQuad.Tri.pass
#print axioms EdenQuad.Tri.one_claim
#print axioms EdenQuad.Tri.two_claims

