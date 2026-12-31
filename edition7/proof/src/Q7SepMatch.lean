import Q7SepPlane
import Q7SepDigits

/-! Linear operations on a signed plane. Even unused coefficients must obey the bounds. -/
noncomputable section
namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 10000

open Finset

abbrev ViewFn := ℕ → ℤ → ℤ
def size : ℕ := 154*416
def addr (t : ℕ) (z : ℤ) := 154*t + (23+(z+54).toNat)
def ones : ℕ := rep 256 1 size
def bias : ℕ := rep 256 (1 <<< 255) size

def checkMask (mask : ℕ) (p : ℤ) : Bool :=
  ((p+bias).toNat &&& mask) == mask

def Marks (mask t : ℕ) (z : ℤ) : Prop :=
  mask.testBit (256*addr t z + 255) = true

def Matches (w b : ℤ) (f : ViewFn) : Prop :=
  ∃ a, w = plane 416 a ∧ (∀ i < 154, ∀ t < 416, |a i t| ≤ b) ∧
    ∀ t < 416, ∀ z : ℤ, -54 ≤ z → z ≤ 53 → a (23+(z+54).toNat) t = f t z

variable {w v b c : ℤ} {f g : ViewFn} {t mask : ℕ} {z : ℤ}

theorem Matches.add (u : Matches w b f) (r : Matches v c g) :
    Matches (w+v) (b+c) (fun t z ↦ f t z + g t z) := by
  obtain ⟨a,rfl,h,p⟩ := u
  obtain ⟨d,rfl,k,q⟩ := r
  exact ⟨_,plane_add _ a d,fun i hi j hj ↦ (abs_add_le _ _).trans
    (add_le_add (h i hi j hj) (k i hi j hj)),fun i hi x hx hy ↦ by
      rw [p i hi x hx hy,q i hi x hx hy]⟩

theorem Matches.sub (u : Matches w b f) (r : Matches v c g) :
    Matches (w-v) (b+c) (fun t z ↦ f t z - g t z) := by
  obtain ⟨a,rfl,h,p⟩ := u
  obtain ⟨d,rfl,k,q⟩ := r
  exact ⟨_,plane_sub _ a d,fun i hi j hj ↦ (abs_sub _ _).trans
    (add_le_add (h i hi j hj) (k i hi j hj)),fun i hi x hx hy ↦ by
      rw [p i hi x hx hy,q i hi x hx hy]⟩

theorem Matches.mul (u : Matches w b f) (v : ℤ) :
    Matches (v*w) (|v| * b) (fun t z ↦ v * f t z) := by
  obtain ⟨a,rfl,h,p⟩ := u
  exact ⟨_,plane_mul _ a v,fun i hi j hj ↦ by
    rw [abs_mul]; exact mul_le_mul_of_nonneg_left (h i hi j hj) (abs_nonneg _),
    fun i hi x hx hy ↦ by rw [p i hi x hx hy]⟩

theorem Matches.congr (u : Matches w b f) (h : ∀ i < 416, ∀ x : ℤ, -54 ≤ x → x ≤ 53 →
    f i x = g i x) : Matches w b g := by
  obtain ⟨a,h1,h2,h3⟩ := u
  exact ⟨a,h1,h2,fun i hi x hx hy ↦ (h3 i hi x hx hy).trans (h i hi x hx hy)⟩

theorem Matches.mono (u : Matches w b f) (lt : b ≤ c) : Matches w c f := by
  obtain ⟨a,h1,h2,h3⟩ := u
  exact ⟨a,h1,fun i hi t ht ↦ (h2 i hi t ht).trans lt,h3⟩

theorem Matches.zero : Matches 0 0 (fun _ _ ↦ 0) :=
  ⟨fun _ _ ↦ 0,by simp [plane,Series.grid],by simp,by simp⟩

theorem Matches.ones : Matches (GridFee.ones:ℤ) 1 (fun _ _ ↦ 1) := by
  refine ⟨fun _ _ ↦ 1,?_,by simp,by simp⟩
  unfold GridFee.ones size
  rw [rep_eq (by decide) (by decide),place_plane (by decide)]
  rfl

theorem Matches.uniform (x : ℤ) : Matches (x*GridFee.ones) |x| (fun _ _ ↦ x) := by
  simpa only [mul_one] using Matches.ones.mul x

theorem bias_eq : (bias : ℤ) = plane 416 (fun _ _ ↦ 2^255) := by
  unfold bias size
  rw [rep_eq (by decide) (by decide),place_plane (by decide)]
  rfl

theorem Matches.sign (u : Matches w b f) (lt : b < 2^255)
    (ok : checkMask mask w = true)
    (ht : t<416) (lo : -54 ≤ z) (hi : z ≤ 53) (mark : Marks mask t z) : 0 ≤ f t z := by
  obtain ⟨a,rfl,h,g⟩ := u
  let e : Plane.Expansion 256 154 416 (plane 416 a+bias).toNat :=
    Series.expansion _ _ _ _ (by decide) a (fun i l j k ↦ (h i l j k).trans_lt lt)
      (by rw [bias_eq];rfl)
  have hit : (plane 416 a + bias).toNat &&& mask = mask := eq_of_beq ok
  have top := high_bit (i:=addr t z) (by decide : 0 < 256) hit mark
  unfold addr at top
  rw [Nat.mul_add,← Nat.mul_assoc] at top
  have a0 := Plane.transfer (by decide) e (23+(z+54).toNat) t (by omega) ht top
  change 0 ≤ a ((154*t+(23+(z+54).toNat))%154) ((154*t+(23+(z+54).toNat))/154) at a0
  rw [Nat.add_comm (154*t),Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (by omega),
    Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt (by omega :
      23+(z+54).toNat<154),zero_add,g _ ht z lo hi] at a0
  exact a0

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.Matches.sign
#print axioms EdenQuad.GridFee.Matches.sub
#print axioms EdenQuad.GridFee.Matches.uniform
