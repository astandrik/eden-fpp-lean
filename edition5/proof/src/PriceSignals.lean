import PriceCells
import PriceAbs

/-! Right-moving stencils for all 156 positions of a G01 box. -/
namespace EdenPrice.Lanes
open EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 700000
set_option maxRecDepth 10000

def top (mid : Bool) (c : ℕ) : ℤ := if mid && c == 0 then scaleT else 0

def field (b : CellWord) (mid : Bool) (i : ℕ) : ℤ :=
  if mid then (b.get i).1 else (b.get i).2

def signal (b : CellWord) (mid : Bool) (c z : ℕ) : ℤ :=
  if z < 133 then top mid c else
    if z < 156 then field b mid (3*(155-z)+c) else 0

def leftAt (b : CellWord) (mid : Bool) (h i : ℕ) : ℤ :=
  if i/3+23 < h then 0 else
    if h ≤ i/3 then top mid (i%3) else field b mid (3*(i/3+23-h)+i%3)

theorem top_bound (mid : Bool) (c : ℕ) : |top mid c| ≤ (2:ℤ)^64 := by
  unfold top
  split <;> decide

theorem field_bound (b : CellWord) (mid : Bool) (i : ℕ) :
    |field b mid i| ≤ (2:ℤ)^64 := by
  have hu (x : ℕ) := Nat.mod_lt x (by decide : 0 < (2:ℕ)^64)
  have l := hu (b.mid >>> (i*64))
  have r := hu (b.rad >>> (i*64))
  unfold field CellWord.get
  rw [abs_le]
  split <;> omega

theorem left_bound (b : CellWord) (mid : Bool) (h i : ℕ) :
    |leftAt b mid h i| ≤ (2:ℤ)^64 := by
  unfold leftAt
  split
  · decide
  split
  · apply top_bound
  · apply field_bound

theorem allowed (b : CellWord) (mid : Bool) : Allowed (signal b mid) := by
  intro c _
  constructor
  · intro i
    unfold signal
    split
    · apply top_bound
    split
    · apply field_bound
    · decide
  · intro i hi
    rw [signal,if_neg (by omega),if_neg (by omega)]

def localField (mid : Bool) : ℕ → ℕ → ℤ :=
  if mid then g01Nodes.mid else g01Nodes.rad

theorem left_eq (lo : ℤ) (h a : ℕ) (mid : Bool) (i : ℕ) :
    leftAt (nodeWord01 a) mid h i =
      placed (localField mid) (if mid then scaleT else 0) lo (lo-9+h) a i := by
  unfold leftAt placed
  dsimp only
  by_cases small : i/3+23 < h
  · rw [if_pos small,if_pos (by omega)]
  rw [if_neg small,if_neg (show ¬ lo + ↑(i/3) - (lo-9+h) < -14 by omega)]
  by_cases large : h ≤ i/3
  · rw [if_pos large,if_pos (by omega)]
    cases mid <;> simp [top]
  rw [if_neg large,if_neg (by omega)]
  have e : (lo + ↑(i/3) - (lo-9+h)+14).toNat = i/3+23-h := by omega
  rw [e]
  cases mid <;> rfl

theorem right_eq (k b : ℕ) (mid : Bool) (j : ℕ) (hj : j<399) :
    aligned (signal (nodeWord01 b) mid) k j =
      placed (localField mid) (if mid then scaleT else 0) (-61) ((k:ℤ)-70) b j := by
  unfold aligned signal placed
  dsimp only
  by_cases small : 132-j/3+k < 133
  · rw [if_pos small,if_neg (by omega),if_pos (by omega)]
    cases mid <;> simp [top]
  rw [if_neg small]
  by_cases large : 156 ≤ 132-j/3+k
  · rw [if_neg (by omega),if_pos (by omega)]
  rw [if_pos (by omega),if_neg (by omega),if_neg (by omega)]
  have e : ((-61:ℤ) + ↑(j/3) - ((k:ℤ)-70)+14).toNat = 155-(132-j/3+k) := by omega
  rw [e]
  cases mid <;> rfl

/-- Executable list of little-endian coefficients. -/
def seriesRec : ℕ → (ℕ → ℤ) → ℤ
  | 0, _ => 0
  | n+1, f => f 0 + (2:ℤ)^256 * seriesRec n (fun i ↦ f (i+1))

theorem seriesRec_eq (n : ℕ) (f : ℕ → ℤ) : seriesRec n f = series n f := by
  induction n generalizing f with
  | zero => simp [seriesRec,series]
  | succ n ih =>
    rw [seriesRec,ih]
    exact (packet01_head 256 n f).symm

def st (b : CellWord) (mid : Bool) (c : ℕ) : ℤ :=
  top mid c * FittedInt.repeated 133 +
    (((1:ℕ) <<< (256*133) : ℕ) : ℤ) * seriesRec 23 (fun i ↦ field b mid (3*(22-i)+c))

def make (b : CellWord) (mid : Bool) : Triple :=
  ⟨st b mid 0,st b mid 1,st b mid 2⟩

theorem st_eq (b : CellWord) (mid : Bool) (c : ℕ) :
    st b mid c = series 156 (signal b mid c) := by
  have low : series 133 (signal b mid c) = top mid c * FittedInt.repeated 133 := by
    rw [repeated_series]
    unfold series
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun j hj ↦ ?_
    rw [signal,if_pos (Finset.mem_range.mp hj),one_mul]
  have high : series 23 (fun j ↦ signal b mid c (133+j)) =
      series 23 (fun i ↦ field b mid (3*(22-i)+c)) := by
    unfold series
    refine Finset.sum_congr rfl fun j hj ↦ ?_
    dsimp only
    have hj' := Finset.mem_range.mp hj
    rw [signal,if_neg (by omega),if_pos (by omega),
      show 155-(133+j)=22-j by omega]
  rw [st,seriesRec_eq,series_cut 133 23,low,high]
  have two : (((1 : ℕ) <<< (256*133) : ℕ) : ℤ) = radix^133 := by decide +kernel
  rw [two]

theorem make_eq (b : CellWord) (mid : Bool) :
    make b mid = signals (signal b mid) := by
  unfold make signals
  rw [st_eq,st_eq,st_eq]

end EdenPrice.Lanes
#print axioms EdenPrice.Lanes.make_eq
