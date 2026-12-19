import TriRawJump
import TriRawLayout

/-! Six distinct reverse orientations suffice: no repair for each of the
three masks, one face with three repairs for mask 1, and the two possible
choices of repairs for mask 2. -/
namespace EdenTri.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 3000000

def backMask (k : ℕ) :=
  if k<3 then k else if k=3 then 1 else 2

def cost1 (k : ℕ) : ℤ := if k<3 then 0 else if k=5 then 2 else 3

def cost2 (k : ℕ) : ℤ := if k=5 then 2 else 0

def charged (k : ℕ) (a : Atm) : Signal := fun b ↦
  let j := highRow (backMask k)
  edgeInt01 j b a +
    4*10^26*(cost1 k * incInt01 j (highRow 0) a b +
              cost2 k * incInt01 j (highRow 1) a b)

def BackTable (k : ℕ) (c : Slice) : Prop :=
  ∀ x t, -18 ≤ x → x ≤ 30 →
    c (4*(x+18).toNat+t.val) = total basis (charged k (some (x,t)))

def GoodV (c : Cache) := ∀ k, k≤5 → BackTable k (c.V k)

theorem mode_correct (d m n : ℕ) (hn : n≤2) :
    let k := mode d n
    let j := highRow n
    let i := lowRow d m
    k ≤ 5 ∧ backMask k = n ∧ cost1 k = repair1 j i ∧ cost2 k = repair2 j i := by
  by_cases a : d ≤ 2
  · interval_cases d <;> interval_cases n <;> norm_num [highRow,lowRow,mode,backMask,
      cost1,cost2,repair1,repair2]
  have big : -(d:ℤ)+2 < 0 := by omega
  have zero : ¬ ((0:ℤ) ≤ -(d:ℤ)+1) := by omega
  have high : ¬ d ≤ 1 := by omega
  have ne : d ≠ 2 := by omega
  interval_cases n <;> simp [highRow,lowRow,mode,backMask,cost1,cost2,repair1,repair2,
    big,zero,high,ne]

theorem reverse_eq (d m n : ℕ) (hn : n≤2) (a b : Atm) :
    charged (mode d n) a b =
    edgeInt01 (highRow n) b a +
      4 * 10^26 * jumpSum01 (highRow n) (lowRow d m) b a := by
  obtain ⟨_,mk,r1,r2⟩ := mode_correct d m n hn
  have e : ((lowRow d m).h - (highRow n).h).toNat = 0 := by simp [lowRow,highRow]
  simp only [charged,mk,r1,r2,jumpSum01,e,jumps,zero_add]
  rw [int_swap _ _ b a,int_swap _ _ b a]
  rfl

theorem charged_zero (k : ℕ) (p : Pt) (h : 31≤p.1) :
    charged k (some p) = fun _ ↦ 0 := by
  let j := highRow (backMask k)
  have no (b : Atm) : edgeInt01 j b (some p) = 0 := by
    have t := Clip.edge_second_high j p.1 p.2 b h
    rw [edge01_eq,div_eq_iff fd01_pos.ne',zero_mul] at t
    exact_mod_cast t
  have vanish (b : Atm) (q : ℕ) : incInt01 j (highRow q) (some p) b = 0 := by
    rw [int_swap,incInt_high_right _ _ _ _ (by simp only [j,highRow]; omega)
      (by simp only [highRow]; omega)]
  funext b
  change edgeInt01 j b (some p) + 4*10^26*(cost1 k * incInt01 j (highRow 0) (some p) b +
    cost2 k * incInt01 j (highRow 1) (some p) b) = 0
  rw [no,vanish,vanish]
  ring

theorem behind_eq {k : ℕ} {v : Slice} (table : BackTable k v) (p : Pt) (h : -18≤p.1) :
    behind v p = total basis (charged k (some p)) := by
  unfold behind
  split
  · exact table _ _ h (by omega)
  · rw [charged_zero k p (by omega),(total_linear _).zero]

theorem score_shift (z : ℤ) (r : Row01) (f : Pt → ℤ) :
    score01 (shiftRow01 z r) f = score01 r (fun p ↦ f (shiftedPt z p)) := by
  induction r with
  | nil => rfl
  | cons p r ih =>
    rw [shiftRow01,List.map_cons,score01,score01,← shiftRow01,ih]
    simp only [shiftedPt,add_comm]

theorem backword_eq {d m n : ℕ} {c : Cache} (good : GoodV c)
    (hd : d≤16) (hn : n≤2) (x : ℤ) (s : Fin 4) :
    backWord (c.V (mode d n)) d m (x+d) s =
      total basis (fun b ↦ partInt01 (highRow n) (lowRow d m) b (some (x,s))) := by
  have t := good _ (mode_correct d m n hn).1
  let i := lowRow d m
  let j := highRow n
  have step : (fun b ↦ partInt01 j i b (some (x,s))) =
      fun b ↦ run i (some (x,s)) (fun p ↦ charged (mode d n) p b) := by
    funext b
    unfold run row partInt01
    exact Join.score_eq _ _ _ fun p _ ↦ (reverse_eq d m n hn (some p.2) b).symm
  rw [step,(total_linear _).exchange _ _ (charged (mode d n)),run,row,raw,raw01,
      score_shift,backWord]
  have key : shiftAtm01 (-i.h) (some (x,s)) = some (x+d,s) := by
    simp [shiftAtm01,i,lowRow,add_comm]
  rw [key]
  have c0 : cls ⟨0,m⟩ = cls i := rfl
  rw [c0]
  refine Join.score_eq _ _ _ ?_
  intro p hp
  have h := Join.minimum (cls i) (some (x+d,s)) p hp
  have eq : (p.2.1 - d,p.2.2) = shiftedPt i.h p.2 := by
    simp [shiftedPt,i,lowRow,sub_eq_add_neg]
  rw [eq]
  exact behind_eq t _ (by simp only [shiftedPt,i,lowRow]; omega)

end EdenTri.Raw
#print axioms EdenTri.Raw.reverse_eq
#print axioms EdenTri.Raw.backword_eq
