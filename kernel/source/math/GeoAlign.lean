import GeoBits

/-! Correctness of the simultaneous reflection and row rotation. The finite
controls below check the wiring of bit positions, independently of the mask. -/
namespace EdenBits

private abbrev carries (k mask i j : ℕ) :=
  (j = k+i ∧ mask.testBit i = true) ∨ (i = k+j ∧ mask.testBit j = true)

private def swapAt (k mask i : ℕ) := if mask.testBit i then i+k else i-k

private lemma exchange_ok {x k mask i j : ℕ} (h : x.testBit i = true)
    (cert : carries k mask i j) : (exchange x k mask).testBit j = true := by
  rw [exchange,Nat.testBit_or,Nat.testBit_shiftLeft,Nat.testBit_and,
    Nat.testBit_and,Nat.testBit_shiftRight,Bool.or_eq_true]
  rcases cert with ⟨rfl,b⟩|⟨rfl,b⟩
  · left
    simp [b,h]
  · right
    simp [b,h]

def reflected (i : ℕ) : ℕ := 13*(i/13) + (13-i%13)%13

private lemma reflect_routes :
    ∀ e : Fin 39,
      let i := e.val
      let j := reflected i
      let a := swapAt 1 183229565610 i
      let b := swapAt 2 109937739366 a
      (j = i ∧ (67117057:ℕ).testBit j = true) ∨
      (carries 1 183229565610 i a ∧ carries 2 109937739366 a b ∧
        (carries 8 2013511710 b j ∨ (j = b ∧ (32216187360:ℕ).testBit j = true))) := by
  decide +kernel

lemma reflect3_ok (x i : ℕ) (hi : i < 39) (on : x.testBit i = true) :
    (reflect3 x).testBit (reflected i) = true := by
  have cert := reflect_routes ⟨i,hi⟩
  dsimp only at cert
  rw [reflect3,Nat.testBit_or,Bool.or_eq_true]
  rcases cert with ⟨e,b⟩|⟨p,q,last⟩
  · right
    rw [Nat.testBit_and,b,e,on]
    rfl
  · left
    have h := exchange_ok (exchange_ok on p) q
    rw [Nat.testBit_or,Bool.or_eq_true]
    rcases last with last|⟨e,b⟩
    · exact .inl (exchange_ok h last)
    · right
      rw [Nat.testBit_and,b,e,h]
      rfl

def rotated (i k : ℕ) : ℕ := 13*(i/13) + (i%13+k)%13

private lemma rotate_routes :
    ∀ e : Fin 39, ∀ b : Fin 13,
      let i := e.val
      let k := b.val
      let j := rotated i k
      let lo := ((1 <<< k) - 1) * 67117057
      (j = k+i ∧ (549755813887-lo).testBit j = true) ∨
      (i = (13-k)+j ∧ lo.testBit j = true) := by
  decide +kernel

lemma rotate3_ok (x i k : ℕ) (hi : i < 39) (hk : k < 13) (on : x.testBit i = true) :
    (rotate3 x k).testBit (rotated i k) = true := by
  have cert := rotate_routes ⟨i,hi⟩ ⟨k,hk⟩
  dsimp only at cert
  rw [rotate3,Nat.testBit_or,Bool.or_eq_true]
  rcases cert with ⟨e,b⟩|⟨e,b⟩
  · left
    rw [Nat.testBit_and,b,Nat.testBit_shiftLeft,e]
    simp [on]
  · right
    rw [Nat.testBit_and,b,Nat.testBit_shiftRight,← e,on]
    rfl

def faced (i v : ℕ) := if 13 ≤ v then reflected i else i

def oriented (i v : ℕ) := rotated (faced i v) (v%13)

lemma faced_lt (i v : ℕ) (hi : i < 39) : faced i v < 39 := by
  unfold faced reflected
  split <;> omega

lemma aligned_ok (t i v : ℕ) (hi : i < 39) (on : t.testBit i = true) :
    (aligned t v).testBit (oriented i v) = true := by
  refine rotate3_ok _ _ _ (faced_lt i v hi) (Nat.mod_lt _ (by decide)) ?_
  unfold faced
  split
  · exact reflect3_ok t i hi on
  · exact on

end EdenBits
