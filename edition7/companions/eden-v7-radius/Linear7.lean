import Std

/-! A verifier for finite sets of integer linear inequalities in twelve variables.
A row represents a nonnegative affine form. All multipliers used below are
natural numbers, and feasibility is a predicate on the original integers. -/
namespace Box7
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 5000

structure Change where
  x1 : Int
  x2 : Int
  x3 : Int
  x4 : Int
  x5 : Int
  x6 : Int
  x7 : Int
  x8 : Int
  x9 : Int
  x10 : Int
  x11 : Int
  x12 : Int

structure Row where
  base : Int
  a1 : Int
  a2 : Int
  a3 : Int
  a4 : Int
  a5 : Int
  a6 : Int
  a7 : Int
  a8 : Int
  a9 : Int
  a10 : Int
  a11 : Int
  a12 : Int

def evaluate (r : Row) (x : Change) : Int :=
  r.base + r.a1*x.x1 + r.a2*x.x2 + r.a3*x.x3 + r.a4*x.x4 + r.a5*x.x5 + r.a6*x.x6 + r.a7*x.x7 + r.a8*x.x8 + r.a9*x.x9 + r.a10*x.x10 + r.a11*x.x11 + r.a12*x.x12

def plus (r s : Row) : Row :=
  ⟨r.base + s.base, r.a1+s.a1, r.a2+s.a2, r.a3+s.a3, r.a4+s.a4, r.a5+s.a5, r.a6+s.a6, r.a7+s.a7, r.a8+s.a8, r.a9+s.a9, r.a10+s.a10, r.a11+s.a11, r.a12+s.a12⟩
def mul (n : Int) (r : Row) : Row :=
  ⟨n*r.base, n*r.a1, n*r.a2, n*r.a3, n*r.a4, n*r.a5, n*r.a6, n*r.a7, n*r.a8, n*r.a9, n*r.a10, n*r.a11, n*r.a12⟩
def fix (n : Int) : Row := ⟨n, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩
def sub (x y : Change) : Change := ⟨x.x1-y.x1, x.x2-y.x2, x.x3-y.x3, x.x4-y.x4, x.x5-y.x5, x.x6-y.x6, x.x7-y.x7, x.x8-y.x8, x.x9-y.x9, x.x10-y.x10, x.x11-y.x11, x.x12-y.x12⟩
def centered (r : Row) (c : Change) : Row := {r with base := evaluate r c}

theorem distribute (r s : Row) (x : Change) :
    evaluate (plus r s) x = evaluate r x + evaluate s x := by
  simp only [evaluate,plus,Int.add_mul]
  omega
theorem distribute_mul (n : Int) (r : Row) (x : Change) :
    evaluate (mul n r) x = n * evaluate r x := by
  simp only [evaluate,mul,Int.mul_add,Int.mul_assoc]
theorem eval_fix (n : Int) (x : Change) : evaluate (fix n) x = n := by
  simp [evaluate,fix]
theorem eval_centered (r : Row) (c x : Change) :
    evaluate (centered r c) (sub x c) = evaluate r x := by
  simp only [evaluate,centered,sub,Int.mul_sub]
  omega

def Valid (S : List Row) (x : Change) : Prop := ∀ r ∈ S, 0 ≤ evaluate r x
def within (R : Int) (x : Change) : Prop :=
  -R ≤ x.x1 ∧ x.x1 ≤ R ∧
  -R ≤ x.x2 ∧ x.x2 ≤ R ∧
  -R ≤ x.x3 ∧ x.x3 ≤ R ∧
  -R ≤ x.x4 ∧ x.x4 ≤ R ∧
  -R ≤ x.x5 ∧ x.x5 ≤ R ∧
  -R ≤ x.x6 ∧ x.x6 ≤ R ∧
  -R ≤ x.x7 ∧ x.x7 ≤ R ∧
  -R ≤ x.x8 ∧ x.x8 ≤ R ∧
  -R ≤ x.x9 ∧ x.x9 ≤ R ∧
  -R ≤ x.x10 ∧ x.x10 ≤ R ∧
  -R ≤ x.x11 ∧ x.x11 ≤ R ∧
  -R ≤ x.x12 ∧ x.x12 ≤ R

theorem within.mono {r s : Int} {x : Change} (h : within r x) (le : r ≤ s) :
    within s x := by
  unfold within at *
  omega
theorem within.sub {R : Int} {x c : Change} (h : within R x) (hc : within R c) :
    within (2*R) (Box7.sub x c) := by
  simp only [within,Box7.sub] at *
  omega

def minor (B a : Int) : Int := if 0 ≤ a then a*(-B) else a*B
theorem minor_le (a b x : Int) (l : -b ≤ x) (h : x ≤ b) : minor b a ≤ a*x := by
  unfold minor
  split
  · exact Int.mul_le_mul_of_nonneg_left l (by omega)
  · exact Int.mul_le_mul_of_nonpos_left (by omega) h
def lower (B : Int) (r : Row) : Int :=
  r.base + minor B r.a1 + minor B r.a2 + minor B r.a3 + minor B r.a4 + minor B r.a5 + minor B r.a6 + minor B r.a7 + minor B r.a8 + minor B r.a9 + minor B r.a10 + minor B r.a11 + minor B r.a12
theorem lower_ok (B : Int) (r : Row) (x : Change) (h : within B x) :
    lower B r ≤ evaluate r x := by
  obtain ⟨u1,v1, u2,v2, u3,v3, u4,v4, u5,v5, u6,v6, u7,v7, u8,v8, u9,v9, u10,v10, u11,v11, u12,v12⟩ := h
  have t1 := minor_le r.a1 B _ u1 v1
  have t2 := minor_le r.a2 B _ u2 v2
  have t3 := minor_le r.a3 B _ u3 v3
  have t4 := minor_le r.a4 B _ u4 v4
  have t5 := minor_le r.a5 B _ u5 v5
  have t6 := minor_le r.a6 B _ u6 v6
  have t7 := minor_le r.a7 B _ u7 v7
  have t8 := minor_le r.a8 B _ u8 v8
  have t9 := minor_le r.a9 B _ u9 v9
  have t10 := minor_le r.a10 B _ u10 v10
  have t11 := minor_le r.a11 B _ u11 v11
  have t12 := minor_le r.a12 B _ u12 v12
  unfold lower evaluate
  omega

def combo : List Row → List Nat → Row
  | q::qs, k::ks => plus (mul k q) (combo qs ks)
  | _, _ => fix 0

theorem combo_ok (S : List Row) (x : Change) (h : Valid S x) (m : List Nat) :
    0 ≤ evaluate (combo S m) x := by
  induction S generalizing m with
  | nil => cases m <;> simp [combo,eval_fix]
  | cons r rs ih =>
    cases m with
    | nil => simp [combo,eval_fix]
    | cons k ks =>
      rw [combo,distribute,distribute_mul]
      exact Int.add_nonneg (Int.mul_nonneg (Int.natCast_nonneg _) (h r (by simp)))
        (ih (fun t ht => h t (by simp [ht])) ks)

structure Cert where
  d : Nat
  m : List Nat

/-- D*(1+t) is strictly positive when a nonnegative combination of input
rows can be subtracted with strictly positive remainder throughout the box. -/
def verifies (B : Int) (S : List Row) (t : Row) (c : Cert) : Bool :=
  c.m.length == S.length && decide (0 < lower B (plus (mul c.d (plus (fix 1) t))
    (mul (-1) (combo S c.m))))
theorem verified {B : Int} {x : Change} {S : List Row} (box : within B x)
    (h : Valid S x) {t : Row} {c : Cert} (a : verifies B S t c = true) :
    0 ≤ evaluate t x := by
  rw [verifies, Bool.and_eq_true, decide_eq_true_eq] at a
  have e := Int.lt_of_lt_of_le a.2 (lower_ok B _ x box)
  rw [distribute,distribute_mul,distribute,eval_fix,distribute_mul] at e
  have g := combo_ok S x h c.m
  by_cases bad : 0 ≤ evaluate t x
  · exact bad
  have f := Int.mul_nonpos_of_nonneg_of_nonpos (Int.natCast_nonneg c.d)
    (show 1 + evaluate t x ≤ 0 by omega)
  omega

def layer (B : Int) (S : List Row) : List Row → List Cert → Bool
  | [], [] => true
  | t::ts,c::cs => verifies B S t c && layer B S ts cs
  | _,_ => false

theorem layer_ok {x : Change} {B : Int} {S : List Row} (box : within B x)
    (h : Valid S x) (ts : List Row) (cs : List Cert) (ok : layer B S ts cs = true) :
    Valid ts x := by
  induction ts generalizing cs with
  | nil => simp [Valid]
  | cons t ts ih =>
    cases cs with
    | nil => simp [layer] at ok
    | cons c cs =>
      rw [layer,Bool.and_eq_true] at ok
      intro k hk
      rcases List.mem_cons.mp hk with e|m
      · subst k; exact verified box h ok.1
      exact ih cs ok.2 k m

def boxRows (R : Int) : List Row :=
 [⟨R, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩,
  ⟨R, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0⟩,
  ⟨R, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1⟩,
  ⟨R, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1⟩]

theorem valid_box (R : Int) (x : Change) : Valid (boxRows R) x ↔ within R x := by
  simp [Valid,boxRows,evaluate,within]
  omega

def translate (S : List Row) (p : Change) := S.map (fun r => centered r p)

theorem translate_ok {x : Change} {S : List Row} (h : Valid S x) (c : Change) :
    Valid (translate S c) (sub x c) := by
  intro t m
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp m
  rw [eval_centered]
  exact h r hr

#print axioms verified
#print axioms layer_ok
#print axioms valid_box
#print axioms translate_ok
end Box7
