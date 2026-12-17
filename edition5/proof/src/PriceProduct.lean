import PriceSignals

/-! Build a signed row and two absolute majorants in the same packed representation. -/
namespace EdenPrice.Lanes
open EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 1200000
set_option maxRecDepth 12000

def rowAt (p : Triple) (j : ℕ) : ℤ := limb 133 67 (j / 3) (p.atC (j%3))

def Valid (p : Triple) : Prop :=
  small 133 67 p.x = true ∧ small 133 67 p.y = true ∧ small 133 67 p.z = true

theorem row_decoded (p : Triple) (hp : Valid p) :
    p = coefficients (rowAt p) ∧ ∀ j<399, |rowAt p j| ≤ (2:ℤ)^67 := by
  have px := small_decode 133 67 p.x (by decide) hp.1
  have py := small_decode 133 67 p.y (by decide) hp.2.1
  have pz := small_decode 133 67 p.z (by decide) hp.2.2
  have dig (i u : ℕ) (hu : u<3) :
      rowAt p (3*i+u) = limb 133 67 i (p.atC u) := by
    rw [rowAt,show (3*i+u)/3=i by omega,show (3*i+u)%3=u by omega]
  constructor
  · have x (i : ℕ) : rowAt p (3*i) = limb 133 67 i p.x := dig i 0 (by decide)
    have y (i : ℕ) : rowAt p (3*i+1) = limb 133 67 i p.y := dig i 1 (by decide)
    have z (i : ℕ) : rowAt p (3*i+2) = limb 133 67 i p.z := dig i 2 (by decide)
    unfold coefficients
    simp only [x,y,z]
    rw [← px.1,← py.1,← pz.1]
  · intro j hj
    have lim : j/3 < 133 := by omega
    unfold rowAt
    rcases (by omega : j%3=0 ∨ j%3=1 ∨ j%3=2) with h|h|h
    · rw [h]
      exact px.2 _ lim
    · rw [h]
      exact py.2 _ lim
    · rw [h]
      exact pz.2 _ lim

def rowAbs (p : Triple) : Triple :=
  ⟨absPacket 133 p.x,absPacket 133 p.y,absPacket 133 p.z⟩

theorem rowAbs_eq (v : ℕ → ℤ) (h : ∀ j<399, |v j| ≤ (2:ℤ)^148) :
    rowAbs (coefficients v) = coefficients (fun j ↦ |v j|) := by
  have hs (a : ℕ) (ha : a<3) :
      ∀ j<133, |v (3*j+a)| < (2:ℤ)^254 :=
    fun j hj ↦ lt_of_le_of_lt (h _ (by omega)) (by decide)
  unfold rowAbs coefficients
  dsimp only
  rw [abs_series 133 (fun i ↦ v (3*i)) (hs 0 (by decide)),abs_series _ _ (hs 1 (by decide)),
    abs_series _ _ (hs 2 (by decide))]

def rowAdd (a b : Triple) : Triple := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩

theorem rowAdd_eq (f g : ℕ → ℤ) :
    rowAdd (coefficients f) (coefficients g) = coefficients (fun i ↦ f i + g i) := by
  unfold rowAdd coefficients series
  simp only [add_mul,Finset.sum_add_distrib]

def subtotal : ℕ → (ℕ → ℤ) → ℤ
  | 0, _ => 0
  | n+1, f => subtotal n f + f n

theorem subtotal_eq (n : ℕ) (f : ℕ → ℤ) :
    subtotal n f = ∑ i ∈ Finset.range n, f i := by
  induction n with
  | zero => simp [subtotal]
  | succ n ih => rw [subtotal,Finset.sum_range_succ,ih]

def combine (N : ℕ) (p : ℕ → Triple) (w : ℕ → ℤ) : Triple :=
  let f (c : ℕ) := subtotal N (fun i ↦
    if w i == 0 then 0 else w i * (p i).atC c)
  ⟨f 0,f 1,f 2⟩

def leftProduct (N : ℕ) (A : ℕ → ℕ → ℤ) (w : ℕ → ℤ) (j : ℕ) : ℤ :=
  ∑ i ∈ Finset.range N, w i * A i j

theorem combine_eq (N : ℕ) (p : ℕ → Triple) (w : ℕ → ℤ) (A : ℕ → ℕ → ℤ)
    (h : ∀ i<N, p i = coefficients (A i)) :
    combine N p w = coefficients (leftProduct N A w) := by
  have axis (c : ℕ) (hc : c<3) :
      subtotal N (fun i ↦ if w i == 0 then 0 else w i * (p i).atC c) =
        series 133 (fun t ↦ leftProduct N A w (3*t+c)) := by
    rw [subtotal_eq]
    unfold leftProduct
    rw [series_linear 133 (Finset.range N) w (fun t i ↦ A i (3*t+c))]
    refine Finset.sum_congr rfl fun i hi ↦ ?_
    rw [h i (Finset.mem_range.mp hi)]
    by_cases zero : w i = 0
    · simp [zero]
    rw [if_neg (by simpa only [beq_iff_eq] using zero)]
    rcases (by omega : c=0 ∨ c=1 ∨ c=2) with e|e|e <;> rw [e] <;> rfl
  unfold combine coefficients
  dsimp only
  rw [axis 0 (by decide),axis 1 (by decide),axis 2 (by decide)]
  rfl

theorem leftProduct_bound (N : ℕ) (hN : N ≤ 512) (A : ℕ → ℕ → ℤ) (w : ℕ → ℤ)
    (hA : ∀ i<N, ∀ j<399, |A i j| ≤ (2:ℤ)^67)
    (hw : ∀ i<N, |w i| ≤ (2:ℤ)^64) :
    ∀ j<399, |leftProduct N A w j| ≤ (2:ℤ)^140 := by
  intro j hj
  refine le_trans (Finset.abs_sum_le_sum_abs _ _) ?_
  calc
    _ ≤ ∑ _i ∈ Finset.range N, (2:ℤ)^64 * 2^67 := by
      refine Finset.sum_le_sum fun i hi ↦ ?_
      rw [abs_mul]
      exact mul_le_mul (hw i (Finset.mem_range.mp hi)) (hA i (Finset.mem_range.mp hi) j hj)
        (abs_nonneg _) (by decide)
    _ = (N:ℤ) * ((2:ℤ)^64 * 2^67) := by simp
    _ ≤ _ := by omega

end EdenPrice.Lanes
#print axioms EdenPrice.Lanes.combine_eq
#print axioms EdenPrice.Lanes.row_decoded
