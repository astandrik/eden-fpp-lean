import Q7RawPrefix

/-! The finite height-difference vector implements all permitted advances.
The dropped coefficients occur strictly above their row's active support. -/
namespace EdenQuad.Raw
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

theorem movedA (d m k : ℕ) (le : k≤d) (x : ℤ) (s : Fin 4) (p : Pt) (h : -2 ≤ p.1) :
    move m k (x+d) s (4*d+idx p.1 p.2) =
      4*10^26*incInt01 ref (lowRow (d-k) (destination m (k-1))) (some (x,s)) (some p) := by
  have eq : 4*d+idx p.1 p.2-4*k = 4*(d-k)+idx p.1 p.2 := by omega
  rw [move,← localA _ _ _ _ p h,← eq,show x+((d-k:ℕ):ℤ) = x+d-k by omega]
  split
  · rfl
  · symm
    exact fieldA_zero (by omega) _ _ _

theorem owns_step (d m n k : ℕ) :
    (highRow n).owns ((lowRow d m).h + k + 1) ↔ taken d n (k+1) := by
  simp only [highRow,Row.owns,lowRow,taken]
  omega

theorem rise_step (d m k : ℕ) (le : k<d) :
    rise (lowRow d m) ((lowRow d m).h+k+1) = lowRow (d-(k+1)) (destination m k) := by
  unfold rise lowRow destination east
  dsimp only
  rw [Row.mk.injEq]
  split_ifs <;> omega

theorem advance_cost (i k : Row) (a b : Atm) :
    incInt01 ref k a b = incInt01 i k a b + incInt01 ref i a b := by
  simp only [incInt01]
  ring

theorem ticks_cost (d m n : ℕ) (x : ℤ) (s : Fin 4) (p : Pt) (h : -2 ≤ p.1)
    (k : ℕ) (le : k≤d) :
    frontSeries d m n (x+d) s k (4*d+idx p.1 p.2) =
      4*10^26*jumps (lowRow d m) (highRow n) (some (x,s)) (some p) k +
        (count d n k:ℤ)*fieldA m (x+d) s (4*d+idx p.1 p.2) := by
  induction k with
  | zero => simp [count,frontSeries,jumps]
  | succ k ih =>
    rw [frontSeries,jumps,ih (by omega),Paid.hit,count]
    by_cases owned : taken d n (k+1)
    · rw [if_pos owned,if_pos ((owns_step _ _ _ _).mpr owned),if_pos owned,
          movedA _ _ _ le x s p h,Nat.add_sub_cancel,rise_step _ _ _ le,
          localA d m x s p h,advance_cost (lowRow d m) (lowRow (d-(k+1)) _)]
      push_cast
      ring
    · simp only [if_neg owned,if_neg (mt (owns_step d m n k).mp owned),add_zero]

theorem charge_local (d m n : ℕ) (x : ℤ) (s : Fin 4) (p : Pt) (h : -2 ≤ p.1) :
    packedFace d m n (x+d) s (4*d+idx p.1 p.2) =
      edgeInt01 (lowRow d m) (some (x,s)) (some p) +
      4*10^26*jumpSum01 (lowRow d m) (highRow n) (some (x,s)) (some p) := by
  have e : (highRow n).h-(lowRow d m).h = (d:ℤ) := by simp [highRow,lowRow]
  have p1 : repair1 (lowRow d m) (highRow n) = 0 := by
    simp [repair1,highRow,lowRow, show ¬ (1:ℤ) < -(d:ℤ) by omega, show ¬ (2:ℤ) < -(d:ℤ) by omega]
  have p2 : repair2 (lowRow d m) (highRow n) = 0 := by
    rw [repair2,if_neg (by simp [highRow,lowRow])]
  rw [packedFace,localE d m x s p h,ticks_cost d m n x s p h d le_rfl,many,
    jumpSum01,e,Int.toNat_natCast,p1,p2]
  ring

end EdenQuad.Raw
#print axioms EdenQuad.Raw.movedA
#print axioms EdenQuad.Raw.ticks_cost
#print axioms EdenQuad.Raw.charge_local
