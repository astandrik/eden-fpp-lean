import SepPad
import S6Numeric

/-! Untrusted rays may contain arbitrary words. Only the masked components enter the linear certificate. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open Finset

open EdenSix (Cut Chart)

def ray (d : ℕ) (r : Cut) : Ray :=
  ⟨EdenSix.col d r, EdenSix.small r, EdenSix.big r, field 1 r.sel⟩

def rays (d : ℕ) (rs : List Cut) := rs.map (ray d)

theorem small_lt (r : Cut) :
    0 ≤ EdenSix.small r ∧ EdenSix.small r < 2^61 := by
  unfold EdenSix.small
  omega

theorem big_lt (r : Cut) :
    0 ≤ EdenSix.big r ∧ EdenSix.big r < 2^61 := by
  unfold EdenSix.big
  omega

theorem cost_cap (d : ℕ) (r : Cut) (i : ℕ) (hi : i < cols d) :
    |EdenSix.col d r i| ≤ 2^63 := by
  have h : i / 4 < 69+d := by unfold cols at hi;omega
  have q : digit 160 (EdenSix.caps d r (Raw.tag i)) (i/4) ≤ 2^64-1 :=
    masked_digit (by decide : 0 < 160) (by decide : (2:ℕ)^64-1 < 2^160)
      (r.row (Raw.tag i)) h
  change |(digit 160 (EdenSix.caps d r (Raw.tag i)) (i/4):ℤ)-2^63| ≤ _
  rw [abs_le]
  omega

theorem ray_shape (d : ℕ) (r : Cut) :
    Shape d (2^63) (EdenSix.caps d r) (EdenSix.col d r) := by
  apply shape_of_bits
  · intro c
    exact masked_size (by decide : 0 < 160) (by decide : (2:ℕ)^64-1 < 2^160)
      (69+d) (r.row c)
  intro c k _
  have eq : Raw.tag (4*k+c.val) = c := Fin.ext (by dsimp [Raw.tag];omega)
  change _ = ((Raw.digit ((4*k+c.val)/4)
    (EdenSix.caps d r (Raw.tag (4*k+c.val)))):ℤ) - 2^63 + 2^63
  rw [sub_add_cancel,eq,show (4*k+c.val)/4=k by omega]

theorem ray_limit (d : ℕ) (r : Cut) (p : Pt) :
    |extend d (EdenSix.col d r) p| ≤ 2^63 := by
  unfold extend
  split
  · simp
  next h => exact cost_cap _ _ _ (col_lt (lt_of_not_ge h))

theorem marks_ok (d : ℕ) (r : Cut) : Matches (EdenSix.marks r) 2 (ray d r).select :=
  take_matches 1 r.sel (by decide)

theorem marks_pos (d : ℕ) (rs : List Cut) (t : ℕ) (z : ℤ) :
    ∀ r ∈ rays d rs, 0 ≤ r.select t z := by
  intro r hr
  obtain ⟨a,_,rfl⟩ := List.mem_map.mp hr
  exact Int.natCast_nonneg _

theorem mix_ok {d : ℕ} (rs : List Cut) {f : Cut → ℤ} (g : Ray → ℤ)
    (cap : ∀ r, |f r| ≤ 2^63)
    (spec : ∀ r, g (ray d r) = f r) :
    Matches (EdenSix.combine rs f) (rs.length * 2^64)
      (fun t z ↦ mix (rays d rs) t z g) := by
  induction rs with
  | nil => simpa [EdenSix.combine,mix,rays] using Matches.zero
  | cons r rs ih =>
    have a := ((marks_ok d r).mul (f r)).add ih
    rw [List.length_cons,Int.natCast_add,Int.natCast_one]
    have h : |f r| * 2 + (rs.length:ℤ) * 2^64 ≤ (rs.length+1:ℤ) * 2^64 := by
      linarith only [cap r]
    have step : EdenSix.combine (r::rs) f = f r * EdenSix.marks r + EdenSix.combine rs f := by
      simp [EdenSix.combine]
    rw [step]
    refine (a.mono h).congr ?_
    intro t _ z _ _
    rw [show rays d (r::rs)=ray d r :: rays d rs from rfl,mix_cons,spec,mul_comm (f r)]

theorem mix_price (d : ℕ) (rs : List Cut) (n : rs.length ≤ 256) :
    Matches (EdenSix.combine rs EdenSix.small) (2^72)
      (fun t z ↦ mix (rays d rs) t z Ray.alpha) ∧
    Matches (EdenSix.combine rs EdenSix.big) (2^72)
      (fun t z ↦ mix (rays d rs) t z Ray.delta) := by
  constructor
  · exact (mix_ok (f:=EdenSix.small) rs Ray.alpha (fun r ↦ by rw [abs_le];have := small_lt r;omega)
      (fun _ ↦ rfl)).mono (by omega)
  exact (mix_ok (f:=EdenSix.big) rs Ray.delta (fun r ↦ by rw [abs_le];have := big_lt r;omega)
      (fun _ ↦ rfl)).mono (by omega)

end EdenTri.GridFee
#print axioms EdenTri.GridFee.ray_shape
#print axioms EdenTri.GridFee.mix_ok
#print axioms EdenTri.GridFee.mix_price
