import CertifiedRows01

/-! Interval endpoints are indices of physical rows. Adjacency, the gap
and the list of supplied rows are shared type parameters in every join. -/
namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 1000000

def Covers01 (d : ℕ) (p : List Triple) (lo hi : ℕ) : Prop :=
  ∀ i : ℕ, lo ≤ i → i < hi → rowClaim01 d p i

theorem join01_rows {d : ℕ} {p : List Triple} {l m u : ℕ}
    (a : Covers01 d p l m) (b : Covers01 d p m u) : Covers01 d p l u := by
  intro i hi hu
  rcases lt_or_ge i m with h | h
  · exact a i hi h
  · exact b i h hu

theorem of_checked01 {d : ℕ} {p : List Triple} {z : ℕ → ℤ} {start n : ℕ}
    (reprProof : ∀ i, target d i ≡ z i [ZMOD radix^399])
    (hi : start+n ≤ 3*(133+d)) (ok : blockCheck01 p z start n = true) :
    Covers01 d p start (start+n) :=
  fun i hlo hu ↦ claims_of_block01 (d := d) (fun j _ ↦ reprProof j)
    ok i (lt_of_lt_of_le hu hi) hlo hu

theorem covered01 {d : ℕ} {p : List Triple}
    (proof : Covers01 d p 0 (3*(133+d))) :
    ∀ i < 3*(133+d), rowClaim01 d p i :=
  fun i hi ↦ proof i (Nat.zero_le i) hi

end EdenForty.Packed
#print axioms EdenForty.Packed.join01_rows
#print axioms EdenForty.Packed.of_checked01
#print axioms EdenForty.Packed.covered01
