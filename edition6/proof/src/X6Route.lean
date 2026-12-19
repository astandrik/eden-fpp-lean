import X6Frame
import X6SheetIndex

/-! Interface separating the lower-sheet sign check from the raw contact calculation.
No numerical data are assumed once both interfaces have proofs. -/
namespace Signed1184.Route
open Layout Screen
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 15000

def auxiliary (cells : Cells) : Input := ⟨cells,0,fun _ ↦ 0,fun _ ↦ 0⟩

def Covers (k : ℕ) : Prop :=
  ∀ d : ℕ, Ray.reduced (limitOf d k) 0
    (fun i j ↦ (auxiliary (matrixOf k)).record j i)

def ListAccepted : Prop := ∀ k < 171, Covers k

theorem each (p : ListAccepted) (k : ℕ) : Covers k := by
  by_cases h : k < 171
  · exact p k h
  intro d
  rw [matrixOf,if_neg h]
  exact Frame.empty_proof _

theorem route {Q : ℕ → ℕ → ℕ → ℕ} {P : ℕ → ℕ}
    (packet : ∀ d u v : ℕ, d < 21 → u < 11 → v < 11 → Q d u v = packetBase d u v)
    (center : ∀ d : ℕ, P d = Packed1184.stripe d)
    (certs : Layout.Claims Q P) (proj : ListAccepted) :
    ∀ d u v : ℕ, d < 21 → u < 11 → v < 11 → (d = 0 → u ≤ v) →
      Ray.reduced d 0 (cBase d u v) := by
  intro d u v hd hu hv h
  have q := certs d u v hd hu hv h
  rw [packet d u v hd hu hv, center, token] at q
  simp only [Bool.and_eq_true,decide_eq_true_eq] at q
  let k := classOf d u v
  let e := limitOf d k
  let A := auxiliary (matrixOf k)
  have h1 : d ≤ e := q.1
  have h2 : Frame.test (packetBase d u v) (Packed1184.stripe d) A d e = true := by
    rw [Frame.test,← Frame.layout]
    exact q.2
  exact Frame.certified hd hu hv h1 h2 (each proj k d)

theorem interval_join {p m n : ℕ}
    (x : ∀ k : ℕ, p ≤ k → k < m → Covers k)
    (y : ∀ k : ℕ, m ≤ k → k < n → Covers k) :
    ∀ k : ℕ, p ≤ k → k < n → Covers k := by
  intro k h j
  by_cases hk : k < m
  · exact x k h hk
  · exact y k (le_of_not_gt hk) j

theorem interval_one {k : ℕ} (a : Covers k) :
    ∀ i : ℕ, k ≤ i → i < k+1 → Covers i := by
  intro i hi hj
  rw [show i=k by omega]
  exact a

end Signed1184.Route
#print axioms Signed1184.Route.each
#print axioms Signed1184.Route.route
#print axioms Signed1184.Route.interval_join
#print axioms Signed1184.Route.interval_one
