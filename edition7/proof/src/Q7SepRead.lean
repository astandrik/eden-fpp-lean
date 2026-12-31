import Q7SepPad
import Q7SNumeric

/-! Untrusted rays may contain arbitrary words. Only the masked components enter the linear certificate. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open Finset

open EdenSeven (Cut Chart)

def ray (d : ℕ) (r : Cut) : Ray :=
  ⟨EdenSeven.col d r, EdenSeven.small r, EdenSeven.big r, field 1 r.sel⟩

def rays (d : ℕ) (rs : List Cut) := rs.map (ray d)

theorem small_lt (r : Cut) :
    0 ≤ EdenSeven.small r ∧ EdenSeven.small r < 2^95 := by
  unfold EdenSeven.small
  omega

theorem big_lt (r : Cut) :
    0 ≤ EdenSeven.big r ∧ EdenSeven.big r < 2^95 := by
  unfold EdenSeven.big
  omega

theorem cost_cap (d : ℕ) (r : Cut) (i : ℕ) (hi : i < cols d) :
    |EdenSeven.col d r i| ≤ 2^95 := by
  have h : i / 4 < 69+d := by unfold cols at hi;omega
  have q : digit 256 (EdenSeven.caps d r (Raw.tag i)) (i/4) ≤ 2^96-1 :=
    masked_digit (by decide : 0 < 256) (by decide : (2:ℕ)^96-1 < 2^256)
      (r.row (Raw.tag i)) h
  change |(digit 256 (EdenSeven.caps d r (Raw.tag i)) (i/4):ℤ)-2^95| ≤ _
  rw [abs_le]
  omega

theorem ray_shape (d : ℕ) (r : Cut) :
    Shape d (2^95) (EdenSeven.caps d r) (EdenSeven.col d r) := by
  apply shape_of_bits
  · intro c
    exact masked_size (by decide : 0 < 256) (by decide : (2:ℕ)^96-1 < 2^256)
      (69+d) (r.row c)
  intro c k _
  have eq : Raw.tag (4*k+c.val) = c := Fin.ext (by dsimp [Raw.tag];omega)
  change _ = ((Raw.digit ((4*k+c.val)/4)
    (EdenSeven.caps d r (Raw.tag (4*k+c.val)))):ℤ) - 2^95 + 2^95
  rw [sub_add_cancel,eq,show (4*k+c.val)/4=k by omega]

theorem ray_limit (d : ℕ) (r : Cut) (p : Pt) :
    |extend d (EdenSeven.col d r) p| ≤ 2^95 := by
  unfold extend
  split
  · simp
  next h => exact cost_cap _ _ _ (col_lt (lt_of_not_ge h))

theorem marks_ok (d : ℕ) (r : Cut) : Matches (EdenSeven.marks r) 2 (ray d r).select :=
  take_matches 1 r.sel (by decide)

theorem marks_pos (d : ℕ) (rs : List Cut) (t : ℕ) (z : ℤ) :
    ∀ r ∈ rays d rs, 0 ≤ r.select t z := by
  intro r hr
  obtain ⟨a,_,rfl⟩ := List.mem_map.mp hr
  exact Int.natCast_nonneg _

theorem mix_ok {d : ℕ} (rs : List Cut) {f : Cut → ℤ} (g : Ray → ℤ)
    (cap : ∀ r, |f r| ≤ 2^95)
    (spec : ∀ r, g (ray d r) = f r) :
    Matches (EdenSeven.combine rs f) (rs.length * 2^96)
      (fun t z ↦ mix (rays d rs) t z g) := by
  induction rs with
  | nil => simpa [EdenSeven.combine,mix,rays] using Matches.zero
  | cons r rs ih =>
    have a := ((marks_ok d r).mul (f r)).add ih
    rw [List.length_cons,Int.natCast_add,Int.natCast_one]
    have h : |f r| * 2 + (rs.length:ℤ) * 2^96 ≤ (rs.length+1:ℤ) * 2^96 := by
      linarith only [cap r]
    have step : EdenSeven.combine (r::rs) f = f r * EdenSeven.marks r + EdenSeven.combine rs f := by
      simp [EdenSeven.combine]
    rw [step]
    refine (a.mono h).congr ?_
    intro t _ z _ _
    rw [show rays d (r::rs)=ray d r :: rays d rs from rfl,mix_cons,spec,mul_comm (f r)]

theorem mix_price (d : ℕ) (rs : List Cut) (n : rs.length ≤ 256) :
    Matches (EdenSeven.combine rs EdenSeven.small) (2^104)
      (fun t z ↦ mix (rays d rs) t z Ray.alpha) ∧
    Matches (EdenSeven.combine rs EdenSeven.big) (2^104)
      (fun t z ↦ mix (rays d rs) t z Ray.delta) := by
  constructor
  · exact (mix_ok (f:=EdenSeven.small) rs Ray.alpha (fun r ↦ by rw [abs_le];have := small_lt r;omega)
      (fun _ ↦ rfl)).mono (by omega)
  exact (mix_ok (f:=EdenSeven.big) rs Ray.delta (fun r ↦ by rw [abs_le];have := big_lt r;omega)
      (fun _ ↦ rfl)).mono (by omega)

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.ray_shape
#print axioms EdenQuad.GridFee.mix_ok
#print axioms EdenQuad.GridFee.mix_price
