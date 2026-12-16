import PriceBridge
import SpreadBlock01

/-! A signed doubled center plus a nonnegative radius matrix covers several gaps. -/
namespace EdenPrice.Lanes
open EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 1900000
set_option maxRecDepth 12000

def unsigned (b : CellWord) (c j : ℕ) : ℤ := |signal b true c j|

theorem unsigned_ok (b : CellWord) : Allowed (unsigned b) := by
  intro i hi
  obtain ⟨bound,zero⟩ := allowed b true i hi
  constructor
  · intro k
    rw [unsigned,abs_abs]
    exact bound k
  · intro k hk
    rw [unsigned,zero k hk,abs_zero]

def unsignedRight (b : CellWord) : Triple :=
  let s := make b true
  ⟨absPacket 156 s.x,absPacket 156 s.y,absPacket 156 s.z⟩

theorem unsigned_eq (b : CellWord) : unsignedRight b = signals (unsigned b) := by
  have mag (j : ℕ) (hj : j<3) : ∀ t<156, |signal b true j t| < (2:ℤ)^254 :=
    fun t _ ↦ lt_of_le_of_lt ((allowed b true j hj).1 t) (by decide)
  unfold unsignedRight
  rw [make_eq]
  dsimp only [signals]
  rw [abs_series _ _ (mag 0 (by decide)),abs_series _ _ (mag 1 (by decide)),
      abs_series _ _ (mag 2 (by decide))]
  rfl

variable (N : ℕ) (C Δ : ℕ → ℕ → ℤ) (m r : ℕ → ℤ) (b : CellWord)

def weight (i : ℕ) : ℤ := |m i| + r i

def extra (k : ℕ) : ℤ :=
  let u := leftProduct N Δ (weight m r)
  inner u (aligned (unsigned b) k) + inner u (aligned (signal b false) k)

def evalExtra (p : ℕ → Triple) : ℤ :=
  let t := combine N p (weight m r)
  convolution t (unsignedRight b) + convolution t (make b false)

theorem weight_bound (hN : N ≤ 512) (hΔ : ∀ i<N, ∀ j<399, |Δ i j| ≤ (2:ℤ)^59)
    (hm : ∀ i<N, |m i| ≤ (2:ℤ)^64) (hr : ∀ i<N, |r i| ≤ (2:ℤ)^64) :
    ∀ j<399, |leftProduct N Δ (weight m r) j| ≤ (2:ℤ)^133 := by
  intro j hj
  have w := leftProduct_bound N hN Δ (fun i ↦ |m i|) hΔ
    (fun i hi ↦ by rw [abs_abs]; exact hm i hi) j hj
  have v := leftProduct_bound N hN Δ r hΔ hr j hj
  have e : leftProduct N Δ (weight m r) j =
      leftProduct N Δ (fun i ↦ |m i|) j + leftProduct N Δ r j := by
    simp only [leftProduct,weight,add_mul,Finset.sum_add_distrib]
  rw [e]
  exact le_trans (abs_add_le _ _) (le_trans (add_le_add w v) (by decide))

theorem extra_bound (hN : N ≤ 512) (hΔ : ∀ i<N, ∀ j<399, |Δ i j| ≤ (2:ℤ)^59)
    (hm : ∀ i<N, |m i| ≤ (2:ℤ)^64) (hr : ∀ i<N, |r i| ≤ (2:ℤ)^64) (k : ℕ) :
    |extra N Δ m r b k| ≤ (2:ℤ)^207 := by
  have h := weight_bound N Δ m r hN hΔ hm hr
  have u := bound_inner _ _ k 133 h (unsigned_ok b)
  have v := bound_inner _ _ k 133 h (allowed b false)
  exact le_trans (abs_add_le _ _) (le_trans (add_le_add u v) (by decide))

theorem evalExtra_eq (p : ℕ → Triple)
    (hN : N ≤ 512) (hΔ : ∀ i<N, ∀ j<399, |Δ i j| ≤ (2:ℤ)^59)
    (hm : ∀ i<N, |m i| ≤ (2:ℤ)^64) (hr : ∀ i<N, |r i| ≤ (2:ℤ)^64)
    (hp : ∀ i<N, p i = coefficients (Δ i)) :
    evalExtra N m r b p = series 156 (extra N Δ m r b) := by
  have h : ∀ j<399, |leftProduct N Δ (weight m r) j| ≤ (2:ℤ)^140 :=
    fun j hj ↦ le_trans (weight_bound N Δ m r hN hΔ hm hr j hj) (by decide)
  unfold evalExtra
  dsimp only
  rw [combine_eq N p (weight m r) Δ hp,unsigned_eq,make_eq,
    convolution_eq _ _ h (unsigned_ok b),convolution_eq _ _ h (allowed b false)]
  unfold series extra
  simp only [add_mul,Finset.sum_add_distrib]

theorem extra_eq (k u : ℕ) :
    extra N Δ m r (nodeWord01 u) k =
      contact (Finset.range N) (Finset.range 399) Δ (weight m r)
        (fun j ↦ |placed g01Nodes.mid scaleT (-61) ((k:ℤ)-70) u j| +
          placed g01Nodes.rad 0 (-61) ((k:ℤ)-70) u j) := by
  rw [contact_left]
  unfold extra inner
  dsimp only
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j hj ↦ ?_
  have t := Finset.mem_range.mp hj
  rw [← mul_add]
  change _ * (|aligned (signal (nodeWord01 u) true) k j| + _) = _
  rw [right_eq k u true j t,right_eq k u false j t]
  rfl

def rowSpread (d : ℕ) (p z : ℕ → Triple) (j : Job) : Bool :=
  let a := nodeWord01 j.2.1
  let b := nodeWord01 j.2.2.1
  let m := leftAt a true j.1
  let r := leftAt a false j.1
  FittedInt.good 156
    (seriesRec 156 (fun k ↦ 2*allowance d j.2.2.2 k) -
      (evaluate (3*(133+d)) m r b p + evalExtra (3*(133+d)) m r b z))

theorem rowSpread_sound (d : ℕ) (hd : d ≤ 16) (p z : ℕ → Triple)
    (hp : ∀ i<3*(133+d), Valid (p i)) (hz : ∀ i<3*(133+d), Valid (z i))
    (j : Job) (ok : rowSpread d p z j = true) :
    ∀ k < 156, j.2.2.2.testBit k = true →
      SpreadBlock d (fun i ↦ rowAt (p i)) (fun i ↦ rowAt (z i)) j.1 j.2.1 k j.2.2.1 := by
  let N := 3*(133+d)
  let A := fun i ↦ rowAt (p i)
  let E := fun i ↦ rowAt (z i)
  let m := leftAt (nodeWord01 j.2.1) true j.1
  let r := leftAt (nodeWord01 j.2.1) false j.1
  let b := nodeWord01 j.2.2.1
  let L := fun k ↦ 2*allowance d j.2.2.2 k
  have hN : N ≤ 512 := by unfold N; omega
  have hA : ∀ i<N, ∀ j<399, |A i j| ≤ (2:ℤ)^59 := fun i hi ↦ (row_decoded _ (hp i hi)).2
  have hE : ∀ i<N, ∀ j<399, |E i j| ≤ (2:ℤ)^59 := fun i hi ↦ (row_decoded _ (hz i hi)).2
  have hm : ∀ i<N, |m i| ≤ (2:ℤ)^64 := fun _ _ ↦ left_bound _ _ _ _
  have hr : ∀ i<N, |r i| ≤ (2:ℤ)^64 := fun _ _ ↦ left_bound _ _ _ _
  have bound : ∀ k<156, |L k-(total N A m r b k + extra N E m r b k)| < (2:ℤ)^255 := by
    intro k _
    have b1 : |L k| ≤ (2:ℤ)^225 := by
      unfold L
      rw [abs_mul,abs_of_pos (by decide : (0:ℤ)<2)]
      exact le_trans (mul_le_mul_of_nonneg_left (allowance_bound _ _ _ hd)
        (by decide)) (by decide)
    have b2 := total_bound N A m r b hN hA hm hr k
    have b3 := extra_bound N E m r b hN hE hm hr k
    exact lt_of_le_of_lt (le_trans (abs_sub _ _)
      (add_le_add b1 (le_trans (abs_add_le _ _) (add_le_add b2 b3)))) (by decide)
  have eq : seriesRec 156 L - (evaluate N m r b p + evalExtra N m r b z) =
      series 156 (fun k ↦ L k-(total N A m r b k + extra N E m r b k)) := by
    rw [seriesRec_eq,evaluate_eq N A m r b p hN hA hm hr
      (fun i hi ↦ (row_decoded _ (hp i hi)).1),
      evalExtra_eq N E m r b z hN hE hm hr (fun i hi ↦ (row_decoded _ (hz i hi)).1)]
    simp only [series,sub_mul,add_mul,Finset.sum_sub_distrib,Finset.sum_add_distrib]
  change FittedInt.good 156
    (seriesRec 156 L - (evaluate N m r b p + evalExtra N m r b z)) = true at ok
  rw [eq] at ok
  intro k hk test
  have paid : L k = 2*cap d := by simp [L,allowance,test]
  have got := sub_nonneg.mp (series_nonneg _ bound ok k hk)
  rw [paid,expand] at got
  have calc1 := envelope_eq_on N A m r _ _ _ _ (right_eq k j.2.2.1 true) (right_eq k j.2.2.1 false)
  rw [calc1,extra_eq] at got
  unfold m r at got
  rw [atAnchor d j.1 j.2.1 true,atAnchor d j.1 j.2.1 false] at got
  exact got

def spreadCheck (d : ℕ) (center delta : List Triple) (plan : List Job) : Bool :=
  plan.all (rowSpread d (fromRows center) (fromRows delta))

theorem spread_sound (d : ℕ) (hd : d ≤ 16) (center delta : List Triple)
    (hc : center.length = 3*(133+d)) (hδ : delta.length = 3*(133+d))
    (vc : rowsOK center = true) (vδ : rowsOK delta = true) (plan : List Job)
    (ok : spreadCheck d center delta plan = true) :
    ∀ j ∈ plan, ∀ k < 156, j.2.2.2.testBit k = true →
      SpreadBlock d (fun i ↦ rowAt (fromRows center i)) (fun i ↦ rowAt (fromRows delta i))
        j.1 j.2.1 k j.2.2.1 :=
  fun j hj ↦ rowSpread_sound d hd _ _ (fun i hi ↦ valid_rows center vc i (by omega))
    (fun i hi ↦ valid_rows delta vδ i (by omega)) j (List.all_eq_true.mp ok j hj)

end EdenPrice.Lanes
#check EdenPrice.Lanes.spread_sound
#print axioms EdenPrice.Lanes.spread_sound
