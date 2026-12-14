import WideTraceProof

/-! Localize a trace to a contiguous slice. The coverage proof does not read the
data again. This lets several small kernel checks replace one large reduction. -/
namespace Wide.Trace
open Wide.Scale Wide.Affine

def part (t : Band) (first len : Nat) : Band where
  size := len
  initial := slice len first t.initial
  first := slice len first t.first
  active := slice len first t.active
  raised m := slice len first (t.raised m)
  other m := slice len first (t.other m)
  cap m := slice len first (t.cap m)
  reserve := t.reserve

def Done (t : Band) (m : Nat) : Prop :=
  ∀ i < t.size, lane t.active i = 2^80 - 1 → ∀ j, 0 < j → j ≤ m →
    (scalar t i j).2 + value (t.other j) i + t.reserve j ≤ value (t.cap j) i

variable {t s : Band} {m i len first : Nat}

theorem done_of_run (h : (run t m).ok = true) : Done t m :=
  fun _ hi act _ hp hj ↦ sound_all h hp hj hi act

theorem scalar_part (first : Nat) (hi : i < len) (t : Band) (m : Nat) :
    scalar (part t first len) i m = scalar t (first+i) m := by
  induction m with
  | zero => simp only [scalar,part,signedValue,lane_slice _ _ hi]
  | succ m ih =>
    rw [scalar,scalar,ih]
    simp only [part,signedValue,lane_slice _ _ hi]

theorem done_of_parts {p count : Nat} (hp : 0 < p) (cover : t.size ≤ p*count)
    (blocks : ∀ b < count, (run (part t (p*b) p) m).ok = true) : Done t m := by
  intro i hi act j hpj hj
  have bi : i/p < count := (Nat.div_lt_iff_lt_mul hp).mpr
    (by rw [Nat.mul_comm]; exact hi.trans_le cover)
  have ix := Nat.mod_lt i hp
  have h := blocks (i/p) bi
  have mask : lane (part t (p*(i/p)) p).active (i%p) = 2^80-1 := by
    rw [part,lane_slice _ _ ix,Nat.div_add_mod]
    exact act
  have test := sound_all h hpj hj ix mask
  rw [scalar_part _ ix] at test
  simpa only [part,value,lane_slice _ _ ix,Nat.div_add_mod] using test

/-- Cache the input fields independently at each step. Only relevant positions
and steps are compared. The initial operands and mask must also match. -/
structure Same (t s : Band) (m : Nat) : Prop where
  size : t.size = s.size
  initial : t.initial = s.initial
  first : t.first = s.first
  active : t.active = s.active
  raised : ∀ j, 0 < j → j ≤ m → t.raised j = s.raised j
  other : ∀ j, 0 < j → j ≤ m → t.other j = s.other j
  cap : ∀ j, 0 < j → j ≤ m → t.cap j = s.cap j
  reserve : ∀ j, 0 < j → j ≤ m → t.reserve j = s.reserve j

theorem Same.scalar_eq (h : Same t s m) {j : Nat} (hj : j ≤ m) (i : Nat) :
    scalar t i j = scalar s i j := by
  induction j with
  | zero => rw [scalar,scalar,h.initial,h.first]
  | succ j ih => rw [scalar,scalar,ih (by omega),h.raised (j+1) (by omega) hj]

theorem Same.done (h : Same t s m) (ok : Done s m) : Done t m := by
  intro i hi ha j hp hj
  rw [h.size] at hi
  rw [h.active] at ha
  rw [h.scalar_eq hj,h.other j hp hj,h.cap j hp hj,h.reserve j hp hj]
  exact ok i hi ha j hp hj

end Wide.Trace
