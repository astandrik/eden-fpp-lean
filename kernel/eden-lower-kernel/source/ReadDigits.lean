import ReadCompact
import WideProof

/-! Address vectors for independent digit transforms. The index of the
least significant input digit is 0. No power-of-two restriction on the base. -/
namespace EdenReads

theorem lane_wide (x i : Nat) : lane x i = Wide.lane x i := rfl

/-- Concatenation of low and high blocks, with no trailing garbage. -/
theorem join_small {x y n k : Nat} (hy : y < 2^(80*k)) :
    join n x y < 2^(80*(n+k)) := by
  apply Nat.or_lt_two_pow
  · rw [Nat.shiftLeft_eq, Nat.one_mul]
    exact Nat.lt_of_lt_of_le (Nat.mod_lt _ (Nat.two_pow_pos _))
      (Nat.pow_le_pow_right (by decide) (by omega))
  · rw [Nat.shiftLeft_eq, Nat.mul_add, Nat.add_comm (80*n), Nat.pow_add]
    exact Nat.mul_lt_mul_of_pos_right hy (Nat.two_pow_pos _)

/-- Concatenate s copies of the packed input after adding a separate
constant to each copy. Only s iterations are needed for n*s outputs. -/
def fan (n x : Nat) (t : Nat → Nat) : Nat → Nat
  | 0 => 0
  | s+1 => join (n*s) (fan n x t s) (x + Wide.splat n (t s))

theorem fan_rep {n x s : Nat} {f t : Nat → Nat} (hn : 0 < n) (rep : Wide.Rep n x f)
    (bound : ∀ a < s, ∀ b < n, f b + t a < 2^80) :
    Wide.Rep (n*s) (fan n x t s) (fun i ↦ f (i%n) + t (i/n)) := by
  induction s with
  | zero =>
    constructor
    · simp [fan]
    · intro i hi
      simp at hi
  | succ s ih =>
    have bt := bound s (by omega)
    have small : t s < 2^80 := Nat.lt_of_le_of_lt (Nat.le_add_left _ _) (bt 0 hn)
    have up := rep.add (Wide.Rep.splat n small) bt
    have low := ih (fun a ha ↦ bound a (by omega))
    rw [Nat.mul_succ,fan]
    refine ⟨join_small up.small,?_⟩
    intro i hi
    by_cases h : i < n*s
    · exact (join_left _ _ h).trans (low.atLane i h)
    · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_gt h)
      have hj : j < n := by omega
      change lane _ (n*s+j) = _
      rw [join_right,lane_wide,up.atLane _ hj,Nat.mul_add_mod,Nat.mod_eq_of_lt hj,
        Nat.mul_add_div hn,Nat.div_eq_of_lt hj, Nat.add_zero]

def tagsMap (B : Nat) : Nat → (Nat → Nat → Nat) → Nat
  | 0, _ => 0
  | w+1, t => fan (B^w) (tagsMap B w t) (t w) B

def mapAddr (B : Nat) : Nat → (Nat → Nat → Nat) → Nat → Nat
  | 0, _, _ => 0
  | w+1, t, i => mapAddr B w t (i % B^w) + t w (i / B^w)

theorem tagsMap_rep {B w : Nat} {t : Nat → Nat → Nat} (hB : 0 < B)
    (bound : ∀ i < B^w, mapAddr B w t i < 2^80) :
    Wide.Rep (B^w) (tagsMap B w t) (mapAddr B w t) := by
  induction w with
  | zero =>
    constructor
    · simp [tagsMap]
    · intro i hi
      simp [tagsMap,Wide.lane,mapAddr]
  | succ w ih =>
    have hn : 0 < B^w := Nat.pow_pos hB
    rw [Nat.pow_succ] at bound ⊢
    have guard (a : Nat) (ha : a < B) (b : Nat) (hb : b < B^w) :
        mapAddr B w t b + t w a < 2^80 := by
      have h := Nat.mul_le_mul_left (B^w) (show a+1 ≤ B by omega)
      rw [Nat.mul_succ] at h
      have z := bound (B^w*a+b) (by omega)
      rw [mapAddr,Nat.mul_add_mod,Nat.mod_eq_of_lt hb,Nat.mul_add_div hn,
        Nat.div_eq_of_lt hb,Nat.add_zero] at z
      exact z
    have prev := ih fun i hi ↦ Nat.lt_of_le_of_lt (Nat.le_add_right _ _) (guard 0 hB i hi)
    exact (fan_rep hn prev guard).congr fun i _ ↦ by rw [mapAddr]

def revDigits (B w i : Nat) :=
  mapAddr B w (fun k d ↦ d * B^(w-1-k)) i

def tagsRev (B w : Nat) :=
  tagsMap B w (fun k d ↦ d * B^(w-1-k))

private theorem scale_rev (B w i a : Nat) (ha : a ≤ w) :
    mapAddr B a (fun k d ↦ d * B^(w+1-1-k)) i =
      mapAddr B a (fun k d ↦ d * B^(w-1-k)) i * B := by
  induction a generalizing i with
  | zero => simp [mapAddr]
  | succ a ih =>
    rw [mapAddr,mapAddr,ih _ (by omega),Nat.add_mul,
        show w+1-1-a = w-1-a+1 by omega,Nat.pow_succ,Nat.mul_assoc]

theorem revDigits_step (B w i : Nat) :
    revDigits B (w+1) i = revDigits B w (i % B^w) * B + i / B^w := by
  unfold revDigits
  rw [mapAddr, scale_rev _ _ _ _ (Nat.le_refl w)]
  simp

theorem revDigits_lt {B w i : Nat} (hB : 0 < B) (hi : i < B^w) :
    revDigits B w i < B^w := by
  induction w generalizing i with
  | zero => simp [revDigits,mapAddr]
  | succ w ih =>
    rw [revDigits_step,Nat.pow_succ]
    rw [Nat.pow_succ] at hi
    have e := Nat.mul_le_mul_right B (ih (Nat.mod_lt i (Nat.pow_pos hB)))
    rw [Nat.succ_mul] at e
    have q : i/B^w < B := (Nat.div_lt_iff_lt_mul (Nat.pow_pos hB)).mpr
      (by rw [Nat.mul_comm]; exact hi)
    omega

theorem tagsRev_rep {B w : Nat} (hB : 0 < B) (bound : B^w ≤ 2^80) :
    Wide.Rep (B^w) (tagsRev B w) (revDigits B w) :=
  tagsMap_rep hB fun _ hi ↦ Nat.lt_of_lt_of_le (revDigits_lt hB hi) bound

theorem lane_tagsRev {B w i : Nat} (hB : 0 < B) (bound : B^w ≤ 2^80) (hi : i < B^w) :
    lane (tagsRev B w) i = revDigits B w i :=
  (tagsRev_rep hB bound).atLane i hi

end EdenReads
#check EdenReads.tagsMap_rep
#check EdenReads.lane_tagsRev
#print axioms EdenReads.tagsMap_rep
#print axioms EdenReads.lane_tagsRev
