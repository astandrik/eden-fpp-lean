import WideProof

/-! Masking with 47 one-bits in each 80-bit lane checks the entire representation,
including any unused high bits. A single second comparison suffices for the floor. -/
namespace LatticeNums
open Wide

def Bounded (n x : Nat) : Prop :=
  x < 2^(80*n) ∧ ∀ i < n, lane x i < 2^47

def boundsTest (n x : Nat) : Bool := (x &&& splat n (2^47-1)) == x

def floorTest (n x : Nat) (z : Int) : Bool :=
  leAll n (splat n (z + 2^46).toNat) x

theorem bounded_of_test {n x : Nat} (h : boundsTest n x = true) : Bounded n x := by
  have he : x &&& splat n (2^47-1) = x := eq_of_beq h
  have hm : 2^47-1 < (2:Nat)^80 := by decide
  refine ⟨?_, ?_⟩
  · have hs := (Rep.const n hm).small
    have hl : x &&& splat n (2^47-1) ≤ splat n (2^47-1) := Nat.and_le_right
    rw [he] at hl
    exact Nat.lt_of_le_of_lt hl hs
  · intro i hi
    have e := congrArg (fun y ↦ lane y i) he
    change lane (x &&& splat n (2^47-1)) i = lane x i at e
    rw [lane_and, lane_splat hm hi] at e
    have hl : lane x i &&& (2^47-1) ≤ 2^47-1 := Nat.and_le_right
    omega

theorem lower_of_test {n x : Nat} {z : Int} (hx : Bounded n x)
    (hz : z < 2^46) (h : floorTest n x z = true) :
    ∀ i < n, z ≤ (lane x i : Int) - 2^46 := by
  let c := (z + 2^46).toNat
  have hc : c < 2^79 := by dsimp [c]; omega
  have h80 : c < 2^80 := by omega
  have left : fits n (splat n c) = true := (Rep.const n h80).fits_iff.mpr fun _ _ ↦ hc
  have right : fits n x = true :=
    (Wide.fits_iff n x).mpr fun j hj ↦ Nat.lt_trans (hx.2 j hj) (by decide)
  intro j hj
  have v := leAll_sound left right h j hj
  rw [lane_splat h80 hj] at v
  dsimp [c] at v
  omega

theorem upper_of_test {n x : Nat} {z : Int} (hx : Bounded n x)
    (hz : 0 ≤ z ∧ z < 2^46)
    (h : leAll n x (splat n (z + 2^46).toNat) = true) :
    ∀ i < n, (lane x i : Int) - 2^46 ≤ z := by
  let c := (z + 2^46).toNat
  have hc : c < 2^79 := by dsimp [c]; omega
  have h80 : c < 2^80 := by omega
  have right : fits n (splat n c) = true := (Rep.const n h80).fits_iff.mpr fun _ _ ↦ hc
  have left : fits n x = true :=
    (Wide.fits_iff n x).mpr fun j hj ↦ Nat.lt_trans (hx.2 j hj) (by decide)
  intro j hj
  have v := leAll_sound left right h j hj
  rw [lane_splat h80 hj] at v
  dsimp [c] at v
  omega

theorem signed_of_bound {n x : Nat} (hx : Bounded n x) :
    ∀ i < n, -(2^46:Int) ≤ (lane x i : Int) - 2^46 ∧ (lane x i : Int) - 2^46 < 2^46 := by
  intro i hi
  have := hx.2 i hi
  omega

theorem zero_bound (n : Nat) : Bounded n (splat n (2^46)) :=
  ⟨(Rep.const n (by decide : 2^46 < (2:Nat)^80)).small,
   fun i hi ↦ by rw [lane_splat (by decide) hi]; decide⟩

theorem bound_controls :
    boundsTest 3 (splat 3 (2^47-1)) = true ∧
    boundsTest 3 (splat 3 (2^47-1) + (1 <<< 80)) = false ∧
    boundsTest 3 (1 <<< 240) = false ∧
    floorTest 3 (splat 3 (2^46-144)) (-144) = true ∧
    floorTest 3 (splat 3 (2^46-144) - (1 <<< 80)) (-144) = false := by
  decide +kernel

end LatticeNums
