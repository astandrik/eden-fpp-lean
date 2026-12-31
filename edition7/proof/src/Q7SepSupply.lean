import Q7SepMax

/-! The inner charge is recovered from the translated gain image. Direct evaluation of an insertion law is required only once per profile. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

def pointed (i : Row) : Four := fun c ↦ rowStrip c (baseG i)
def lookupGain (x : Four) (p : Pt) : ℤ := Raw.digit (p.1+68).toNat (x p.2).toNat

theorem lookupGain_eq {x : Four} {i : Row} (h : Strips x (baseG i)) (p : Pt)
    (lo : -68 ≤ p.1) (hi : p.1 ≤ 62) : lookupGain x p = baseG i p := by
  let f := signal p.2 (baseG i)
  let r := fun k ↦ (f k).toNat
  have a : ∀ k, 0 ≤ f k := fun k ↦ (baseG_bound i _).1
  have b : ∀ k < 131, r k < 2^256 := by
    intro k _
    have v : f k ≤ 2^94 := baseG_le i _
    unfold r;omega
  have e : x p.2 = (Raw.repr 256 131 r:ℤ) := by
    rw [h p.2,rowStrip,encode_eq,Raw.repr,Nat.cast_sum]
    apply Finset.sum_congr rfl
    intro k _
    rw [Int.natCast_mul,Int.toNat_of_nonneg (a k)]
    simp only [Int.natCast_pow,Nat.cast_ofNat,pow_mul]
    rfl
  rw [lookupGain,e,Int.toNat_natCast,Raw.repr_digit _ _ b _ (by omega)]
  unfold r
  rw [Int.toNat_of_nonneg (a _)]
  unfold f signal
  rw [show ((p.1+68).toNat:ℤ)-68=p.1 by omega]

def boosted (b : Four) (x y : Four) (i : Row) (p : Pt) : ℤ :=
  if 53 < p.1 then 0
  else
    let v := (dot b y + bias).toNat
    let s := addr (key i p.1 p.2) (max p.1 i.h)
    lookupGain x p + ((digit 256 v s:ℤ)-2^255)/K

theorem bonus_far {p : Pt} {i j : Row} (hj : j.h ≤ 0) (hi : i.h ≤ 0) (h : 53 < p.1) :
    bonus i j p = 0 := by
  have a (r : Row) (q : Pt) (w : 13 ≤ q.1-r.h) : baseG r q = 0 := by
    simp only [baseG,Gain.gain,if_pos w,Int.natCast_zero,zero_mul,Int.zero_ediv]
  rw [bonus,a _ _ (by omega),via,push]
  have hzero : cost (key i p.1 p.2)
      (fun q ↦ baseG j (slide (max p.1 i.h) q)) = 0 := by
    refine Eq.trans ?_ (cost_zero (key i p.1 p.2))
    apply cost_eq
    intro q hq
    have l := ((profile_bound _).2.1 q hq).1
    exact a _ _ (by dsimp only [slide];omega)
  rw [hzero,Int.zero_ediv,zero_add]

theorem boosted_eq {b x y : Four} {i j : Row} (valid : Correct b)
    (u : Strips x (baseG i)) (v : Strips y (baseG j))
    (hi : -16 ≤ i.h ∧ i.h ≤ 0) (hj : j.h ≤ 0)
    (p : Pt) (lo : -68 ≤ p.1) (up : p.1 ≤ 62) :
    boosted b x y i p = bonus i j p := by
  unfold boosted
  split
  · next h => exact (bonus_far hj hi.2 h).symm
  next hp =>
    dsimp only
    have r := match_dot valid v Kp.le (fun a _ _ ↦ baseG_abs j a)
    have e := r.reading (by decide +kernel) (key_lt i p.1 p.2)
      (z := max p.1 i.h) (by omega) (by omega)
    rw [lookupGain_eq u _ lo up,e,add_sub_cancel_right]
    rfl

def fund (b x y : Four) (i : Row) : Four := fun c ↦ rowStrip c (boosted b x y i)

theorem fund_ok {b x y : Four} {i j : Row} (valid : Correct b)
    (u : Strips x (baseG i)) (v : Strips y (baseG j))
    (hi : -16 ≤ i.h ∧ i.h ≤ 0) (hj : j.h ≤ 0) :
    Strips (fund b x y i) (bonus i j) := by
  intro c
  rw [fund,rowStrip,rowStrip,encode_eq,encode_eq]
  apply Finset.sum_congr rfl
  intro k hk
  have he := Finset.mem_range.mp hk
  rw [signal,signal,boosted_eq valid u v hi hj _ (by dsimp;omega) (by dsimp;omega)]

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.lookupGain_eq
#print axioms EdenQuad.GridFee.fund_ok
