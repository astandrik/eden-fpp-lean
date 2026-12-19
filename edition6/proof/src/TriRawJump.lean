import TriRawPrefix

/-! The finite height-difference vector implements all permitted advances.
The dropped coefficients occur strictly above their row's active support. -/
namespace EdenTri.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 5000000
set_option exponentiation.threshold 300000

def lowRow (d m : ℕ) : Row := ⟨-(d:ℤ),m⟩
def highRow (n : ℕ) : Row := ⟨0,n⟩

def ref : Row := ⟨-15,0⟩

def shiftedPt (u : ℤ) (p : Pt) : Pt := (p.1+u,p.2)

theorem point_add (d : ℕ) (p : Pt) (h : -2 ≤ p.1) :
    point (4*d+idx p.1 p.2) = shiftedPt d p := by
  unfold point idx shiftedPt
  refine Prod.ext ?_ (Fin.ext ?_) <;> dsimp only <;> omega

theorem place_shift (d : ℕ) (p : Pt) :
    shiftAtm01 d (some p) = some (shiftedPt d p) := by
  simp [shiftAtm01,shiftedPt,add_comm]

theorem relabel (d m : ℕ) :
    Clip.shift d (lowRow d m) = highRow m := by simp [lowRow,highRow,Clip.shift]

theorem localE (d m : ℕ) (x : ℤ) (s : Fin 4) (p : Pt) (h : -2 ≤ p.1) :
    fieldE m (x+d) s (4*d+idx p.1 p.2) =
      edgeInt01 (lowRow d m) (some (x,s)) (some p) := by
  rw [fieldE,point_add d p h,chargeE,← edgeInt_shift d (lowRow d m),place_shift,place_shift,relabel]
  rfl

theorem localA (d m : ℕ) (x : ℤ) (s : Fin 4) (p : Pt) (h : -2 ≤ p.1) :
    fieldA m (x+d) s (4*d+idx p.1 p.2) =
      4*10^26*incInt01 ref (lowRow d m) (some (x,s)) (some p) := by
  let shiftedRef : Row := ⟨-15-d,0⟩
  have eq : Clip.shift d shiftedRef = ref := by simp [Clip.shift,ref,shiftedRef]
  have left : raw shiftedRef (some p) = raw ref (some p) := by
    rw [Clip.raw_high _ _ _ (by dsimp [shiftedRef]; omega),
        Clip.raw_high _ _ _ (by dsimp [ref]; omega)]
  rw [fieldA,point_add d p h,chargeA,
    show incInt01 ref (lowRow d m) (some (x,s)) (some p) =
        incInt01 shiftedRef (lowRow d m) (some (x,s)) (some p) by rw [incInt01,incInt01,left],
    ← Clip.incInt_shift d shiftedRef,eq,relabel,place_shift,place_shift]
  rfl

theorem movedA (d k : ℕ) (le : k≤d) (x : ℤ) (s : Fin 4) (p : Pt) (h : -2 ≤ p.1) :
    move k (x+d) s (4*d+idx p.1 p.2) =
      4*10^26*incInt01 ref (lowRow (d-k) (min (k-1) 2)) (some (x,s)) (some p) := by
  have eq : 4*d+idx p.1 p.2-4*k = 4*(d-k)+idx p.1 p.2 := by omega
  rw [move,← localA _ _ _ _ p h,← eq,show x+((d-k:ℕ):ℤ) = x+d-k by omega]
  split
  · rfl
  · symm
    exact fieldA_zero (by omega) _ _ _

def count (d n k : ℕ) := min k (d-(n+1)) + if 0 < d ∧ d ≤ k then 1 else 0

theorem count_step (d n k : ℕ) (le : k<d) :
    count d n (k+1) = count d n k + if taken d n (k+1) then 1 else 0 := by
  by_cases known : taken d n (k+1)
  · rw [if_pos known]
    unfold count
    unfold taken at known
    split_ifs <;> omega
  · rw [if_neg known]
    unfold count
    unfold taken at known
    split_ifs <;> omega

theorem count_all (d n : ℕ) : count d n d = many d n := by
  unfold count many
  split_ifs <;> omega

theorem owns_step (d m n k : ℕ) :
    (highRow n).owns ((lowRow d m).h + k + 1) ↔ taken d n (k+1) := by
  simp only [highRow,Row.owns,lowRow,taken]
  omega

theorem rise_step (d m k : ℕ) (le : k<d) :
    rise (lowRow d m) ((lowRow d m).h+k+1) = lowRow (d-(k+1)) (min k 2) := by
  unfold rise lowRow
  dsimp only
  rw [Row.mk.injEq]
  split_ifs <;> omega

theorem advance_cost (i k : Row) (a b : Atm) :
    incInt01 ref k a b = incInt01 i k a b + incInt01 ref i a b := by
  simp only [incInt01]
  ring

theorem ticks_cost (d m n : ℕ) (x : ℤ) (s : Fin 4) (p : Pt) (h : -2 ≤ p.1)
    (k : ℕ) (le : k≤d) :
    frontSeries d n (x+d) s k (4*d+idx p.1 p.2) =
      4*10^26*jumps (lowRow d m) (highRow n) (some (x,s)) (some p) k +
        (count d n k:ℤ)*fieldA m (x+d) s (4*d+idx p.1 p.2) := by
  induction k with
  | zero => simp [count,frontSeries,jumps]; omega
  | succ k ih =>
    rw [frontSeries,jumps,ih (by omega),Paid.hit,count_step d n k le]
    by_cases owned : taken d n (k+1)
    · rw [if_pos owned,if_pos ((owns_step _ _ _ _).mpr owned),if_pos owned,
          movedA _ _ le x s p h,Nat.add_sub_cancel,rise_step _ _ _ le,
          localA d m x s p h,advance_cost (lowRow d m) (lowRow (d-(k+1)) _)]
      push_cast
      ring
    · rw [if_neg owned,if_neg (mt (owns_step d m n k).mp owned),
          if_neg owned,add_zero,add_zero,Nat.add_zero]

theorem charge_local (d m n : ℕ) (x : ℤ) (s : Fin 4) (p : Pt) (h : -2 ≤ p.1) :
    packedFace d m n (x+d) s (4*d+idx p.1 p.2) =
      edgeInt01 (lowRow d m) (some (x,s)) (some p) +
      4*10^26*jumpSum01 (lowRow d m) (highRow n) (some (x,s)) (some p) := by
  have e : (highRow n).h-(lowRow d m).h = (d:ℤ) := by simp [highRow,lowRow]
  have p1 : repair1 (lowRow d m) (highRow n) = 0 := by
    rw [repair1,if_pos (Or.inr (by simp [highRow,lowRow]))]
  have p2 : repair2 (lowRow d m) (highRow n) = 0 := by
    rw [repair2,if_neg (by simp [highRow,lowRow])]
  rw [packedFace,localE d m x s p h,ticks_cost d m n x s p h d le_rfl,count_all,
    jumpSum01,e,Int.toNat_natCast,p1,p2]
  ring

end EdenTri.Raw
#print axioms EdenTri.Raw.movedA
#print axioms EdenTri.Raw.ticks_cost
#print axioms EdenTri.Raw.charge_local
