import PriceTree01

/-! Soundness of a compact coverage proof over masks of right anchors.
A hit only reads a row of the same plan that supplies the arithmetic comparisons. -/

namespace EdenPrice.Cover01
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 5000000

abbrev Row := ℕ × ℕ × ℕ × ℕ
abbrev Groups := List (List Row)

inductive Route where
  | hit (g i : ℕ)
  | anyOf (p q : Route)
  | splitX (p q : Route)
  | splitY (p q : Route)

/-- An invalid pointer or mismatched pair certifies no anchor. -/
def pick (gs : Groups) (g i h : ℕ) (a b : Node) : ℕ :=
  match gs[g]? with
  | none => 0
  | some block =>
    match block[i]? with
    | none => 0
    | some r =>
      if r.1 = h ∧ r.2.1 = a.val ∧ r.2.2.1 = b.val then r.2.2.2 else 0

def walk (gs : Groups) (h : ℕ) : Route → Node → Node → ℕ
  | .hit g i, a, b => pick gs g i h a b
  | .anyOf p q, a, b => walk gs h p a b ||| walk gs h q a b
  | .splitX p q, a, b => walk gs h p (left a) b &&& walk gs h q (right a) b
  | .splitY p q, a, b => walk gs h p a (left b) &&& walk gs h q a (right b)

/-- The witness identifies a concrete tested row and the true right-anchor bit. -/
def Included (gs : Groups) (h k : ℕ) (a b : Node) : Prop :=
  ∃ r ∈ gs.flatten, r.1 = h ∧ r.2.1 = a.val ∧ r.2.2.1 = b.val ∧
    r.2.2.2.testBit k = true

theorem pick_sound (gs : Groups) (g i h k : ℕ) (a b : Node)
    (bit : (pick gs g i h a b).testBit k = true) : Included gs h k a b := by
  unfold pick at bit
  split at bit
  · simp at bit
  · rename_i block hg
    split at bit
    · simp at bit
    · rename_i r hi
      split at bit
      · rename_i eq
        have hb : block ∈ gs := List.mem_of_getElem? hg
        have hr : r ∈ block := List.mem_of_getElem? hi
        exact ⟨r, List.mem_flatten.mpr ⟨block, hb, hr⟩, eq.1, eq.2.1, eq.2.2, bit⟩
      · simp at bit

theorem walk_sound (gs : Groups) (h k : ℕ) (path : Route) (a b : Node) (x y : Label)
    (hx : has a x) (hy : has b y) (bit : (walk gs h path a b).testBit k = true) :
    ∃ u v, has u x ∧ has v y ∧ Included gs h k u v := by
  induction path generalizing a b with
  | hit g i =>
    exact ⟨a,b,hx,hy,pick_sound gs g i h k a b bit⟩
  | anyOf p q first second =>
    rw [walk, Nat.testBit_or, Bool.or_eq_true] at bit
    rcases bit with hp | hq
    · exact first a b hx hy hp
    · exact second a b hx hy hq
  | splitX p q first second =>
    rw [walk, Nat.testBit_and, Bool.and_eq_true] at bit
    rcases children a x hx with l | r
    · exact first _ _ l hy bit.1
    · exact second _ _ r hy bit.2
  | splitY p q first second =>
    rw [walk, Nat.testBit_and, Bool.and_eq_true] at bit
    rcases children b y hy with l | r
    · exact first _ _ hx l bit.1
    · exact second _ _ hx r bit.2

def allRight : ℕ := 2^156 - 1

theorem allRight_test (k : ℕ) (hk : k < 156) : allRight.testBit k = true := by
  have check : ∀ u : Fin 156, allRight.testBit u.val = true := by decide +kernel
  exact check ⟨k,hk⟩

def Covered (d : ℕ) (gs : Groups) (paths : ℕ → Route) : Prop :=
  ∀ h : Fin (156+d), walk gs h.val (paths h.val) 0 0 = allRight

theorem locate (d : ℕ) (gs : Groups) (paths : ℕ → Route) (covered : Covered d gs paths)
    (h k : ℕ) (hh : h < 156+d) (hk : k < 156) (x y : Label) :
    ∃ u v, has u x ∧ has v y ∧ Included gs h k u v := by
  have e : walk gs h (paths h) 0 0 = allRight := covered ⟨h,hh⟩
  refine walk_sound gs h k (paths h) 0 0 x y (root_has x) (root_has y) ?_
  rw [e]
  exact allRight_test k hk

end EdenPrice.Cover01

#print axioms EdenPrice.Cover01.pick_sound
#print axioms EdenPrice.Cover01.walk_sound
#print axioms EdenPrice.Cover01.locate
