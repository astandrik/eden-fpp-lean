import IntImpulse01

/-! A signed integer witness obtained by clipping. The two end witnesses
need not be primitive inputs: their actual membership is checked separately.
Both half-unit ties are permitted. -/
namespace EdenForty.Packed.Band
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option exponentiation.threshold 1000000

def unitK : ℤ := 2^87 * 5^156

theorem k_pos : 0 < unitK := by decide +kernel

theorem scale_factor : scaleZ01 = 2 * 2^72 * unitK := by
  rw [scaleZ01_eq]
  decide +kernel

def RoundOK (m a : ℤ) : Prop :=
  2 * |2^72 * m - scaleZ01 * a| ≤ scaleZ01

theorem round_iff (m a : ℤ) :
    RoundOK m a ↔ unitK * (2*a-1) ≤ m ∧ m ≤ unitK * (2*a+1) := by
  have two (x : ℤ) : 2 * |x| = |2*x| := by
    rw [abs_mul, abs_of_pos (by decide : (0:ℤ)<2)]
  rw [RoundOK, two, abs_le, scale_factor]
  norm_num [unitK]
  omega

def clipped (l u a : ℤ) : ℤ :=
  if a < l then l else if u < a then u else a

theorem clipped_sound (m c r l u a : ℤ)
    (hl : |2*l-c| ≤ r) (hu : |2*u-c| ≤ r) (ha : RoundOK m a)
    (lo : unitK * (2*l-1) ≤ m) (hi : m ≤ unitK * (2*u+1)) :
    RoundOK m (clipped l u a) ∧ |2 * clipped l u a - c| ≤ r := by
  have near := (round_iff m a).mp ha
  by_cases x : a < l
  · rw [clipped, if_pos x]
    exact ⟨(round_iff m l).mpr ⟨lo, near.2.trans
      (mul_le_mul_of_nonneg_left (by omega) k_pos.le)⟩, hl⟩
  rw [clipped, if_neg x]
  by_cases y : u < a
  · rw [if_pos y]
    exact ⟨(round_iff m u).mpr ⟨le_trans
      (mul_le_mul_of_nonneg_left (by omega) k_pos.le) near.1, hi⟩, hu⟩
  rw [if_neg y]
  refine ⟨ha, ?_⟩
  rw [abs_le] at hl hu ⊢
  omega

theorem any_round (m : ℤ) :
    RoundOK m ((m+unitK)/(2*unitK)) := by
  rw [round_iff]
  norm_num [unitK]
  omega

theorem exists_of_ends (m c r l u : ℤ)
    (hl : |2*l-c| ≤ r) (hu : |2*u-c| ≤ r)
    (lo : unitK * (2*l-1) ≤ m) (hi : m ≤ unitK * (2*u+1)) :
    ∃ a : ℤ, RoundOK m a ∧ |2*a-c| ≤ r :=
  ⟨_,clipped_sound m c r l u _ hl hu (any_round m) lo hi⟩

theorem exists_iff (m c r l u : ℤ) (le : l ≤ u)
    (left : 2*l = c-r) (right : 2*u = c+r) :
    (∃ a : ℤ, RoundOK m a ∧ |2*a-c| ≤ r) ↔
      unitK * (2*l-1) ≤ m ∧ m ≤ unitK * (2*u+1) := by
  constructor
  · rintro ⟨a,h,g⟩
    rw [abs_le] at g
    obtain ⟨low,high⟩ := (round_iff m a).mp h
    exact ⟨le_trans (mul_le_mul_of_nonneg_left (by omega) k_pos.le) low,
      le_trans high (mul_le_mul_of_nonneg_left (by omega) k_pos.le)⟩
  · rintro ⟨lo,hi⟩
    exact exists_of_ends m c r l u (by rw [abs_le]; omega)
      (by rw [abs_le]; omega) lo hi

theorem symmetric_iff (m c r : ℤ) (hr : 0 ≤ r) (even : 2 ∣ c-r) :
    (∃ a : ℤ, RoundOK m a ∧ |2*a-c| ≤ r) ↔
      |m-unitK*c| ≤ unitK*(r+1) := by
  obtain ⟨l,el⟩ := even
  have eu : 2*(l+r) = c+r := by omega
  rw [exists_iff m c r l (l+r) (by omega) el.symm eu,abs_le]
  have e1 : unitK*(2*l-1) = unitK*c-unitK*(r+1) := by rw [← el];ring
  have e2 : unitK*(2*(l+r)+1) = unitK*c+unitK*(r+1) := by rw [eu];ring
  rw [e1,e2]
  omega

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.clipped_sound
#print axioms EdenForty.Packed.Band.exists_iff
#print axioms EdenForty.Packed.Band.symmetric_iff
