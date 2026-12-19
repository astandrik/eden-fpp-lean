import SepMark

/-! The actual compressed raster retains every required sign position. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open Finset
theorem pack_limit (w n : ℕ) (f : ℕ → ℕ) (h : ∀ k<n, f k < 2^w) :
    EdenSix.pack w ((List.range n).map f) < 2^(w*n) := by
  rw [pack_eq,Carry.packed]
  have eq : (∑ i ∈ range n, f i * ((2:ℕ)^w)^i) = Raw.repr w n f := by
    simp only [Raw.repr,Nat.pow_mul]
  rw [eq]
  exact Raw.repr_bound _ _ _ h

theorem pack_on {w n i j : ℕ} {f : ℕ → ℕ}
    (hs : ∀ k<n, f k < 2^w) (hi : i<n) (hj : j<w)
    (h : (f i).testBit j = true) :
    (EdenSix.pack w ((List.range n).map f)).testBit (w*i+j) = true := by
  rw [pack_eq]
  have eq := congrArg (fun k : ℕ ↦ k.testBit j)
    (Carry.extract (B:=2^w) (by positivity) f hs i hi)
  rw [← Nat.pow_mul,← Nat.shiftRight_eq_div_pow,Nat.testBit_mod_two_pow,
    Nat.testBit_shiftRight,decide_eq_true hj,Bool.true_and] at eq
  exact eq.trans h

def sideMask (d m : ℕ) (f : Bool) := EdenSix.mask d m f

def Contains (i : Row) (f : Bool) (mask : ℕ) : Prop :=
  ∀ t < 312, ∀ z, admiss i f t z → -54 ≤ z ∧ z ≤ 53 ∧ Marks mask t z

theorem side_contains {d : ℕ} (hd : d ≤ 16) (m : ℕ) (u : Bool) :
    Contains (left d m) u (sideMask d m u) := by
  intro t ht z h
  have lo : -54 ≤ z := by have := h.1;dsimp only [left] at this;omega
  have hi := h.2.1
  refine ⟨lo,hi,?_⟩
  have step (i : ℕ) : EdenSix.panelMask d m u i < 2^(160*154*12) :=
    pack_limit _ _ _ fun _ _ ↦ raster_size d m _ u
  unfold Marks addr sideMask EdenSix.mask
  rw [show 160*(154*t+(23+(z+54).toNat))+159 =
    160*154*12*(t/12)+(160*154*(t%12)+(160*(23+(z+54).toNat)+159)) by omega]
  apply pack_on (fun k _ ↦ step k) (by omega) (by omega)
  unfold EdenSix.panelMask
  apply pack_on (fun k _ ↦ raster_size d m _ u) (by omega) (by omega)
  rw [show 12*(t/12)+t%12=t by omega]
  exact raster_bit hd h

theorem right_contains (m : ℕ) (u : Bool) :
    Contains (right m) u (sideMask 0 m u) := by
  simpa [left,right] using side_contains (d:=0) (by decide) m u

end EdenTri.GridFee
#print axioms EdenTri.GridFee.side_contains
#print axioms EdenTri.GridFee.right_contains
