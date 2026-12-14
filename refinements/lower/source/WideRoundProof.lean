import WideRoundOps
import WideAffineProof

/-! Exact Euclidean rounding follows from paired inequalities on the shifted data.
The input range checks and the data-dependent equalities have separate proofs. -/
namespace Wide.Affine

variable {n x y i g c h r p : Nat} {offset a b : Int}

def value (x i : Nat) : Int := (lane x i : Int) - 2^46

theorem allLanes_full (hi : i < n) : lane (allLanes n) i = 2^80-1 :=
  lane_splat (by decide) hi

theorem pair_sound (hx : bounded n x = true) (hy : bounded n y = true)
    (ok : pair n offset a x b y = true) (hi : i < n) :
    offset + a * value x i + b * value y i ≤ 0 := by
  have hb : Bounded n [(a,x),(b,y)] := by
    rw [← inputs_iff]
    simp [inputs,hx,hy]
  have v := sound (D := offset) (active := allLanes n) hb ok hi (allLanes_full hi)
  simpa only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,Int.add_zero,
    Int.add_assoc,value,K,Int.ofNat_eq_natCast] using v

theorem floor_eq (bg : bounded n g = true) (bc : bounded n c = true)
    (lo : floorLo n g c = true) (up : floorHi n g c = true) (hi : i < n) :
    value c i = 13728492 * value g i / 10000000 := by
  unfold floorLo at lo
  unfold floorHi at up
  have := pair_sound bc bg lo hi
  have := pair_sound bg bc up hi
  omega

theorem rise_eq (bg : bounded n g = true) (bh : bounded n h = true)
    (lo : riseLo n g h = true) (up : riseHi n g h = true) (hi : i < n) :
    value h i = (100 * value g i + 58) / 59 := by
  unfold riseLo at lo
  unfold riseHi at up
  have := pair_sound bg bh lo hi
  have := pair_sound bh bg up hi
  omega

theorem half_eq (br : bounded n r = true) (bp : bounded n p = true)
    (lo : halfLo n r p = true) (up : halfHi n r p = true) (hi : i < n) :
    value p i = (value r i + 1) / 2 := by
  unfold halfLo at lo
  unfold halfHi at up
  have := pair_sound br bp lo hi
  have := pair_sound bp br up hi
  omega

end Wide.Affine
