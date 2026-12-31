import PortSide7

/-! Evaluate contacts after pooling the two independent mixtures. The
operators are the same ones used for the proof of the physical signs. -/
namespace Port7
open Signed1329 Arithmetic1329 Fast1329 Finset Packed1329
set_option autoImplicit false
set_option maxHeartbeats 5500000
set_option maxRecDepth 40000

def roll (y : List ℤ) (f : Signed1329.Vec) (i : ℤ) :=
  if i%3=0 then oscillate 4 y f i else 0

def taps (x : List ℤ) (u : ℕ) (f : Signed1329.Vec) (i : ℤ) :=
  oscillate 8 x (forceK u f) i - site u (force (oscillate 8 x f)) i

def bothTaps (y : List ℤ) (u : ℕ) (f : Signed1329.Vec) (i : ℤ) :=
  roll y (forceP (forceK u f)) i - site u (forceP (roll y f)) i

def faster (x y : List ℤ) (u : ℕ) (f : Signed1329.Vec) (i : ℤ) :=
  (b*(2*along u f i + 4*lin (X u) skew f i) - taps x u f i)*stepUnit - bothTaps y u f i

theorem tap_total (x : List ℤ) : taps x = forward x := by
  funext u f i
  simp only [taps,forceK,force_eq,unchanged,forward,seqVal,oscillate,tot_span]
  have e : oscillate 8 x f = fun j => ∑ k ∈ Ico (1:ℤ) (1+(8:ℕ)),
      x.getD (k-1).toNat 0 * Signed1329.translate k f j := by
    funext j; rw [oscillate,tot_span]
  rw [e,site_distrib,← sum_sub_distrib]
  exact sum_congr rfl fun _ _ => by ring

theorem roll_at (y : List ℤ) (f : Signed1329.Vec) (i : ℤ) :
    roll y f i = ∑ k ∈ Ico (1:ℤ) (1+(4:ℕ)), y.getD (k-1).toNat 0 *
      Signed1329.scalar k f i := by
  by_cases h : i%3 = 0 <;> simp [roll,oscillate,Signed1329.scalar,h,tot_span]

theorem rim_total (y : List ℤ) : bothTaps y = rim y := by
  funext u f i
  simp only [bothTaps,forceP,forceK,force_eq,unchanged,rim,seqVal,tot_span]
  have e : roll y f = fun j => ∑ k ∈ Ico (1:ℤ) (1+(4:ℕ)),
      y.getD (k-1).toNat 0 * Signed1329.scalar k f j := funext (roll_at y f)
  rw [e,roll_at]
  have h : kernel (fun j => ∑ k ∈ Ico (1:ℤ) (1+(4:ℕ)),y.getD (k-1).toNat 0 *
      Signed1329.scalar k f j) = fun j => ∑ k ∈ Ico (1:ℤ) (1+(4:ℕ)),
      y.getD (k-1).toNat 0 * kernel (Signed1329.scalar k f) j := by
    funext j; exact k_distrib _ _ _ _
  rw [h,site_distrib,← sum_sub_distrib]
  exact sum_congr rfl fun _ _ => by ring

theorem accelerate (x y : List ℤ) (u v : ℕ) (d : ℤ) (f : Signed1329.Vec) (i : ℤ) :
    op x y u v d f i = faster x y u f i + (4*b*stepUnit)*across u v d f i := by
  rw [faster,tap_total,rim_total,op]
  ring

def early (n : ℕ) := force (rawIn n)
def compact (x y : List ℤ) (u v : ℕ) (d : ℤ) (l r : ℕ) : ℤ :=
  let a := forceP (early l)
  let w := early l
  let g := forceK v (forceP (early r))
  let p := forceP g
  let g' := force fun i => g (i - 3*d)
  let z := force fun i => p (i - 3*d)
  let h := forceK u z
  let t := forceK u a
  tot (span (-42) (3*((max 17 (d+6)).toNat+15))) fun i =>
    a i * (faster x y u z i + (4*b*stepUnit)*across u v d z i) +
    b*stepUnit^3 * w i * sparse (Z u) raw g' i -
    stepUnit^2 * (w i * auxAt h i + g' i * auxAt t i)

def contact (x y : List ℤ) (d u v l r : ℕ) : ℤ :=
  compact x y u v d l r + compact x y v u (-(d:ℤ)) r l

theorem compact_eq (x y : List ℤ) (u v : ℕ) (d : ℤ) (l r : ℕ) :
    compact x y u v d l r =
      sideAt x y u v d (kernel (rawIn l)) (rawIn l) (kernel (rawIn r)) := by
  simp only [compact,sideAt,early,forceK,forceP,force_eq,unchanged,accelerate,sparse_eq]

#print axioms tap_total
#print axioms rim_total
#print axioms compact_eq
end Port7
