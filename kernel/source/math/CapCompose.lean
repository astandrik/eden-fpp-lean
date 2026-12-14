import CapColumns
import CapAccept

/-! Composition independent of the implementation of the price and transfer proofs.
Neither a numeric test nor a theorem about a different set of words is substituted. -/
namespace EdenCap
open WideGeo (item check Slots separate)

def GeometrySound : Prop :=
  ∀ {n src dst group i m : ℕ}, check n src dst group = true → i < n → m < 8 →
    Slots (item src i) (item dst i) (item group i) m

def PriceSound : Prop :=
  ∀ {n src len i m : ℕ} {groups dst : ℕ → ℕ},
    EdenPay.paid n src groups dst len = true → i < n → m < 8 →
      PriceOK (item src i) len (fun j ↦ item (groups j) i) (fun j ↦ item (dst j) i) m

variable {S : Set ℕ} {n src len : ℕ} {groups dst : ℕ → ℕ}

theorem shapes_iff :
    shapes n src groups dst len = true ↔ separate n len groups = true ∧
      ∀ j < len, check n src (dst j) (groups j) = true := by
  simp only [shapes, Bool.and_eq_true, List.all_eq_true, List.mem_range]

theorem accept_iff :
    accept n src groups dst len = true ↔ shapes n src groups dst len = true ∧
      EdenPay.paid n src groups dst len = true := by
  rw [accept,Bool.and_eq_true]

theorem series_of_checks (geometry : GeometrySound) (priceProof : PriceSound)
    (hc : Closed S n groups dst len)
    (geo : shapes n src groups dst len = true)
    (money : EdenPay.paid n src groups dst len = true) :
    Series S n src := by
  have length : len ≤ 32 := by
    unfold EdenPay.paid at money
    exact of_decide_eq_true (Bool.and_eq_true_iff.mp money).1
  obtain ⟨sep,ok⟩ := shapes_iff.mp geo
  apply of_columns length hc sep ok
  · intro j hj i hi m hm
    exact geometry (ok j hj) hi hm
  · intro i hi m hm
    exact priceProof money hi hm

theorem series_of_accept (geometry : GeometrySound) (priceProof : PriceSound)
    (hc : Closed S n groups dst len) (ok : accept n src groups dst len = true) :
    Series S n src :=
  series_of_checks geometry priceProof hc (accept_iff.mp ok).1 (accept_iff.mp ok).2

/-- A proof of membership for a whole destination stripe, ordered by group then
source, implies the membership needed for every active group. -/
theorem Closed.of_stripe {stripe : ℕ}
    (h : ∀ i < n*len, item stripe i ∈ S) :
    Closed S n groups (fun j ↦ slice stripe (n*j) n) len := by
  apply Closed.of_all
  intro j hj i hi
  rw [slice_item _ _ hi]
  have lt := Nat.mul_le_mul_left n (show j+1 ≤ len from hj)
  rw [Nat.mul_succ] at lt
  exact h _ (by omega)

theorem series_of_subchecks (geometry : GeometrySound) (priceProof : PriceSound)
    {r : ℕ} (hc : Closed S (r*n) groups dst len)
    (tests : ∀ j < r,
      accept n (slice src (j*n) n) (columns groups (j*n) n) (columns dst (j*n) n) len = true) :
    Series S (r*n) src := by
  apply Series.join
  intro j hj
  have h := Nat.mul_le_mul_right n (show j+1 ≤ r from hj)
  rw [Nat.succ_mul] at h
  exact series_of_accept geometry priceProof (hc.sub h) (tests j hj)

end EdenCap
