import CheckRow01

/-! Interfaces between exact computations of a marked transfer and the
interval-envelope estimates. The two obligations use the very same row. -/
namespace EdenForty.Packed
open Finset EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 2000000

def select01 (p : List Triple) (i : ℕ) : Triple := p[i]?.getD ⟨0,0,0⟩

def represented01 (p : List Triple) (i : ℕ) : ℕ → ℤ :=
  rowCell01 (select01 p i)

def blockCheck01 (p : List Triple) (z : ℕ → ℤ) (start n : ℕ) : Bool :=
  (List.range' start n).all fun i ↦ accepted01 (select01 p i) (z i)

def rowClaim01 (d : ℕ) (p : List Triple) (i : ℕ) : Prop :=
  ∃ z : ℤ, target d i ≡ z [ZMOD radix^399] ∧ accepted01 (select01 p i) z = true

theorem claims_of_block01 {d : ℕ} {p : List Triple} {z : ℕ → ℤ} {start n : ℕ}
    (reprProof : ∀ i < 3*(133+d), target d i ≡ z i [ZMOD radix^399])
    (ok : blockCheck01 p z start n = true) (i : ℕ)
    (hi : i < 3*(133+d)) (h₁ : start ≤ i) (h₂ : i < start+n) :
    rowClaim01 d p i :=
  ⟨_,reprProof i hi,List.all_eq_true.mp ok i (by simpa using And.intro h₁ h₂)⟩

theorem claims_enclose01 {d : ℕ} {p : List Triple} (hd : d ≤ 16)
    (h : ∀ i < 3*(133+d), rowClaim01 d p i) : Encloses01 d (represented01 p) := by
  intro i hi j hj
  obtain ⟨z,rep,ok⟩ := h i hi
  exact accepted01_sound d i _ z hd hi rep ok j hj

theorem passed_of_claims01 {d : ℕ} {p : List Triple} (hd : d ≤ 16)
    (h : ∀ i < 3*(133+d), rowClaim01 d p i)
    (c : Certified EdenPrice.g01 d (represented01 p)) : Passed01 d :=
  ⟨_,claims_enclose01 hd h,c⟩

theorem passed_of_table01 {d : ℕ} {p : List Triple} (hd : d ≤ 16)
    (z : ℕ → ℤ) (reprProof : ∀ i < 3*(133+d), target d i ≡ z i [ZMOD radix^399])
    (ok : blockCheck01 p z 0 (3*(133+d)) = true)
    (c : Certified EdenPrice.g01 d (represented01 p)) : Passed01 d :=
  passed_of_claims01 hd (fun i hi ↦ claims_of_block01 reprProof ok i hi (Nat.zero_le _) (by omega)) c

end EdenForty.Packed
#print axioms EdenForty.Packed.passed_of_claims01
#print axioms EdenForty.Packed.passed_of_table01
