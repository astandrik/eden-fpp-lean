import Q7TriRate

/-! The exceptional column reader uses the *same* validated basis and
the *same* fitted rows. Only the selected profile is multiplied here. -/
noncomputable section
namespace EdenQuad.Tri
open Paid Gain Cash GridFee Finset
open EdenSeven.Reprice (taps4 localBias localCost Repair checkCols)
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 9000000
set_option exponentiation.threshold 40000000

theorem channel_size (c : Fin 4) (t : ℕ) :
    0 ≤ channel c t ∧ channel c t < 2^(256*154) := by
  have small : ∀ p ∈ prof t, |(if p.2.2 = c then
      (1:ℤ) <<< (256*(9-p.2.1).toNat) else 0)| ≤ 2^(256*23) := by
    intro p hp
    have a := (profile_bound _).2.1 p hp
    split
    · rw [Int.shiftLeft_eq,one_mul,abs_of_nonneg (by positivity)]
      exact pow_le_pow_right₀ (by decide) (by omega)
    simp
  unfold channel
  constructor
  · apply cost_nonneg
    intro _ _
    split
    · rw [Int.shiftLeft_eq]; positivity
    exact le_rfl
  have h := costBound (t:=t) (fun p ↦ if p.2=c then (1:ℤ) <<< (256*(9-p.1).toNat) else 0)
    (show (0:ℤ) ≤ 2^(256*23) by positivity) small
  exact (abs_le.mp h).2.trans_lt (by decide +kernel)

theorem taps_eq (c : Fin 4) {t : ℕ} (ht : t < 416) :
    taps4 t c = channel c t := by
  let g := fun i ↦ (channel c i).toNat
  have bound : ∀ i < 416, g i < 2^(256*154) := by
    intro i _
    have h := (channel_size c i).2
    have k : (g i : ℤ) < 2^(256*154) := by
      rw [show (g i : ℤ) = channel c i from Int.toNat_of_nonneg (channel_size c i).1]
      exact h
    exact_mod_cast k
  have e : EdenSeven.book.bank c = (Carry.packed (2^(256*154)) 416 g : ℤ) := by
    rw [basisRead c,← bank_eq,encode_eq,Carry.packed,Nat.cast_sum]
    apply sum_congr rfl
    intro i _
    rw [Int.natCast_mul,show (g i : ℤ) = _ from Int.toNat_of_nonneg (channel_size c i).1]
    simp only [Int.natCast_pow,Nat.cast_ofNat]
  rw [taps4,EdenSeven.field,e,Int.toNat_natCast,Nat.shiftRight_eq_div_pow,Nat.pow_mul _ _ t,
    Carry.extract (by positivity) g bound _ ht]
  exact Int.toNat_of_nonneg (channel_size c t).1

def Trace (w b : ℤ) (f : ℤ → ℤ) :=
  ∃ a : ℕ → ℤ, w = ∑ k ∈ range 154, a k * radix^k ∧
    (∀ k < 154, |a k| ≤ b) ∧
    ∀ z : ℤ, -54 ≤ z → z ≤ 53 → a (23+(z+54).toNat) = f z

theorem Trace.add {u v b c : ℤ} {f g : ℤ → ℤ} (r : Trace u b f) (s : Trace v c g) :
    Trace (u+v) (b+c) (fun z ↦ f z + g z) := by
  obtain ⟨a,rfl,ha,pa⟩ := r
  obtain ⟨d,rfl,hd,pd⟩ := s
  refine ⟨fun i ↦ a i + d i,?_,fun i hi ↦
    (abs_add_le _ _).trans (add_le_add (ha i hi) (hd i hi)),fun z l h ↦ ?_⟩
  · simp only [add_mul,sum_add_distrib]
  exact congrArg₂ (· + ·) (pa z l h) (pd z l h)

theorem Trace.read {u b : ℤ} {f : ℤ → ℤ} (r : Trace u b f)
    (limit : b < 2^255) {z : ℤ} (lo : -54 ≤ z) (hi : z ≤ 53) :
    (EdenSeven.field 256 (u+localBias).toNat (23+(z+54).toNat) : ℤ) - 2^255 = f z := by
  obtain ⟨a,rfl,ha,pa⟩ := r
  have eq : (∑ k ∈ range 154, a k * radix^k) + (localBias:ℤ) = Carry.signed 256 154 a := by
    change (∑ k ∈ range 154, a k * radix^k) + (rep 256 (1 <<< 255) 154 : ℤ) = _
    rw [rep_eq (by decide) (by decide),place_sum]
    simp only [Carry.signed,add_mul,sum_add_distrib]
    rfl
  have bound : ∀ i < 154, |a i| < 2^(256-1) := fun i h ↦ (ha i h).trans_lt limit
  have k : 23+(z+54).toNat < 154 := by omega
  have pos := neg_le_iff_add_nonneg.mp (abs_le.mp (bound _ k).le).1
  rw [EdenSeven.field,eq,Carry.decode (by decide) _ bound _ k,Int.toNat_of_nonneg pos,
    add_sub_cancel_right,pa _ lo hi]

theorem one_trace (c : Fin 4) (f : Pt → ℤ) {t : ℕ} (ht : t < 416)
    (bound : ∀ p, |f p| ≤ M) :
    Trace (taps4 t c * rowStrip c f) (K*M) (fun z ↦ push t z (filterTag c f)) := by
  rw [taps_eq c ht,channel_eq,rowStrip,encode_eq]
  refine ⟨_,layer (taps c t) (signal c f),?_,?_⟩
  · intro k _
    change |∑ j ∈ range 24, taps c t j * slice k (signal c f) j| ≤ _
    rw [scatter]
    apply costBound _ Mp.le
    intro p _
    dsimp only [slice,signal]
    split
    · split
      · exact bound _
      simpa using Mp.le
    simpa using Mp.le
  intro z l h
  rw [at_shift _ _ _ _ (by omega),scatter c t (fun k ↦ signal c f ((z+54).toNat+k))]
  apply cost_eq
  intro p hp
  have a := (profile_bound t).2.1 p hp
  unfold signal filterTag GridFee.slide
  dsimp only
  rw [show (((z+54).toNat+(p.2.1+14).toNat:ℕ):ℤ)-68=z+p.2.1 by omega]
  split
  · next eq => rw [eq]
  · rfl

variable {d m n t i : ℕ} {z : ℤ} {xs : List EdenSeven.Atlas}

theorem projection (fit : Raw.Fitted d m n xs) (hi : i < xs.length) (ht : t < 416)
    (lo : -54 ≤ z) (up : z ≤ 53) :
    localCost t (z+54).toNat xs[i] = project d m n i t z := by
  let f := extend 0 (C d m n i)
  have bounded : ∀ p, |f p| ≤ M := by
    intro p
    unfold f extend
    split
    · simpa using Mp.le
    next k =>
      exact boxSize fit i (by rw [fit.length] at hi; exact hi) _ (col_lt (lt_of_not_ge k))
  have good := padded (by decide) (fits fit hi)
  have sound (c : Fin 4) :
      Trace (taps4 t c * EdenSeven.panel 0 (2^95) xs[i] c) (K*M)
        (fun z ↦ push t z (filterTag c f)) := by
    rw [marks_as,good c]
    exact one_trace c f ht bounded
  have out := ((sound 0).add (sound 1)).add ((sound 2).add (sound 3))
  exact (out.read (by decide +kernel) lo up).trans (sum_tags t z f)

theorem check_at {k : ℕ} {v : Repair} (test : checkCols d v k xs = true)
    (j : ℕ) (hj : j < xs.length) :
    localCost v.t v.k xs[j] ≤ K * (E + EdenSeven.col d v.ray (k+j)) := by
  induction xs generalizing k j with
  | nil => simp only [List.length_nil,Nat.not_lt_zero] at hj
  | cons x xs ih =>
    rw [checkCols,Bool.and_eq_true,decide_eq_true_eq] at test
    cases j with
    | zero =>
      rw [Nat.add_zero,List.getElem_cons_zero]
      exact test.1
    | succ j =>
      rw [List.getElem_cons_succ,show k+j.succ=k+1+j by omega]
      exact ih test.2 j (by simpa using hj)

theorem direct {v : Repair} (fit : Raw.Fitted d m n xs)
    (test : checkCols d v 0 xs = true) (ht : v.t<416)
    (lo : -54 ≤ z) (up : z ≤ 53) (w : v.k = (z+54).toNat)
    (i : ℕ) (hi : i < cols d) :
    project d m n i v.t z ≤ K * (E + EdenSeven.col d v.ray i) := by
  have a : i < xs.length := fit.length.symm ▸ hi
  have b := check_at test i a
  rw [Nat.zero_add,w,projection fit a ht lo up] at b
  exact b

end EdenQuad.Tri
#print axioms EdenQuad.Tri.taps_eq
#print axioms EdenQuad.Tri.projection
#print axioms EdenQuad.Tri.direct

