import ReadRegular
import LowWire

/-! Address semantics for the exact scanner used in the five-level lower bound. -/
namespace EdenReads
open EdenBaseFast

theorem pack_congr (B w : Nat) (x y : Nat → Nat) (same : ∀ j < w, x j = y j) :
    packDigits B x w = packDigits B y w := by
  induction w with
  | zero => rfl
  | succ w ih =>
    rw [packDigits,packDigits,ih (fun j hj ↦ same j (by omega)),same w (by omega)]

theorem digit_mod {B w j : Nat} (i : Nat) (hj : j < w) :
    (i % B^w)/B^j % B = i/B^j % B := by
  have e : B^w = B^j*B^(w-j) := by rw [← Nat.pow_add, Nat.add_sub_of_le (by omega)]
  rw [e,Nat.mod_mul_right_div_self,Nat.mod_mod_of_dvd _ (show B ∣ B^(w-j) by simpa using Nat.pow_dvd_pow B (show 1 ≤ w-j by omega))]

theorem revDigits_eq_pack {B w i : Nat} (hB : 0 < B) (hi : i < B^w) :
    revDigits B w i = packDigits B (fun j ↦ i/B^j % B) w := by
  induction w generalizing i with
  | zero => rfl
  | succ w ih =>
    have hn := Nat.pow_pos (n := w) hB
    have q : i/B^w < B := (Nat.div_lt_iff_lt_mul hn).mpr (by rwa [Nat.mul_comm,← Nat.pow_succ])
    rw [revDigits_step,ih (Nat.mod_lt i hn),packDigits,
      pack_congr B w _ (fun j ↦ i/B^j % B) (fun j hj ↦ digit_mod i hj),Nat.mod_eq_of_lt q]

theorem mirror_eq {k i : Nat} (hi : i < count k) :
    EdenLowWire.mirror k i = revDigits (cut k+1) (6+k) i := by
  rw [revDigits_eq_pack (by omega) hi]
  unfold EdenLowWire.mirror encode
  apply pack_congr
  intro j hj
  simp only [digit,stride,show 5+k-(5+k-j) = j by omega]

theorem revDigits_low {B : Nat} (hB : 0 < B) (w i : Nat) (hi : i < B^(w+1)) :
    revDigits B (w+1) i = (i%B)*B^w + revDigits B w (i/B) := by
  induction w generalizing i with
  | zero =>
    rw [revDigits_step]
    simp [revDigits,mapAddr,Nat.mod_eq_of_lt (show i < B by simpa using hi)]
  | succ w ih =>
    rw [revDigits_step,ih _ (Nat.mod_lt _ (Nat.pow_pos hB)),revDigits_step B w (i/B)]
    rw [Nat.pow_succ',Nat.mod_mod_of_dvd i (Nat.dvd_mul_right _ _),
      Nat.mod_mul_right_div_self,Nat.div_div_eq_div_mul]
    ring

/-- Decompose n into an outer digit, a middle block and a last digit. -/
theorem revDigits_outer {B w i : Nat} (hB : 0 < B) (hi : i < B^(w+1)) (a : Nat) :
    revDigits B (w+2) (B^(w+1)*a+i) =
      B^(w+1)*(i%B) + (revDigits B w (i/B)*B + a) := by
  rw [revDigits_step,Nat.mul_add_mod,Nat.mod_eq_of_lt hi,
    Nat.mul_add_div (Nat.pow_pos hB),Nat.div_eq_of_lt hi,Nat.add_zero,revDigits_low hB _ _ hi,
    Nat.pow_succ]
  ring

/-- Keep the least significant digit and reverse the higher w digits. -/
def midTerm (B w : Nat) : Nat → Nat → Nat
  | 0,d => d
  | j+1,d => (d * B^(w-1-j)) * B

def midTags (B w : Nat) := tagsMap B (w+1) (midTerm B w)

theorem mid_addr {B : Nat} (hB : 0 < B) (w j i : Nat) (hi : i < B^(j+1)) :
    mapAddr B (j+1) (midTerm B w) i =
      mapAddr B j (fun k d ↦ d * B^(w-1-k)) (i/B) * B + i%B := by
  induction j generalizing i with
  | zero =>
    simp [mapAddr,midTerm,Nat.mod_eq_of_lt (show i < B by simpa using hi)]
  | succ j ih =>
    rw [mapAddr,ih _ (Nat.mod_lt _ (Nat.pow_pos hB)),mapAddr,midTerm]
    rw [Nat.pow_succ',Nat.mod_mod_of_dvd i (Nat.dvd_mul_right _ _),
      Nat.mod_mul_right_div_self,Nat.div_div_eq_div_mul]
    ring

theorem midTags_rep {B w : Nat} (hB : 0 < B) (bound : B^(w+1) ≤ 2^80) :
    Wide.Rep (B^(w+1)) (midTags B w)
      (fun i ↦ revDigits B w (i/B)*B + i%B) := by
  have h (i : Nat) (hi : i < B^(w+1)) :
      mapAddr B (w+1) (midTerm B w) i < 2^80 := by
    apply Nat.lt_of_lt_of_le _ bound
    rw [mid_addr hB _ _ _ hi,Nat.pow_succ]
    have q : i/B < B^w := (Nat.div_lt_iff_lt_mul hB).mpr (by rwa [← Nat.pow_succ])
    have e := Nat.mul_le_mul_right B (revDigits_lt hB q)
    rw [Nat.succ_mul] at e
    unfold revDigits at e
    have := Nat.mod_lt i hB
    omega
  exact (tagsMap_rep hB h).congr fun i hi ↦ mid_addr hB _ _ _ hi

def midOps (B w : Nat) : List Hop :=
  (List.range (w/2)).flatMap fun a ↦ swapDigits B (w+1) (a+1) (w-a)

def midCheck (B w p : Nat) :=
  mapsTo p (B^(w+1)) (midTags B w) (midOps B w)

theorem mid_rep {B w p : Nat} (hB : 0 < B) (ok : midCheck B w p = true) (x : Nat) :
    Wide.Rep (B^(w+1)) (trim (B^(w+1)) (route (midOps B w) x))
      (fun i ↦ Wide.lane x (revDigits B w (i/B)*B + i%B)) := by
  have bound : B^(w+1) ≤ 2^80 := by
    have h := ok
    simp only [midCheck,mapsTo,Bool.and_eq_true,decide_eq_true_eq] at h
    exact Nat.le_trans h.1.1.2 (Nat.pow_le_pow_right (by decide) h.1.1.1)
  exact mapsTo_rep ok (midTags_rep hB bound) x

end EdenReads
#print axioms EdenReads.mirror_eq
#print axioms EdenReads.mid_rep
