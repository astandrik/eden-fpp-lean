import FitWSignal

/-! A finite expectation on integer arguments represents each nonempty row
message. Convolution subtracts a centered step, then restriction takes the
maximum with the current height. -/
noncomputable section
namespace EdenFitted.Initial
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

structure Law where
  E : Signal → ℝ
  fixed : ∀ b : ℝ, E (fun _ => b) = b
  add : ∀ f g : Signal, E (fun x => f x + g x) = E f + E g
  scale : ∀ (b : ℝ) (f : Signal), E (fun x => b * f x) = b * E f
  mono : ∀ {f g : Signal}, (∀ x, f x ≤ g x) → E f ≤ E g
  R : ℤ
  pos : 0 ≤ R
  localize : ∀ {f g : Signal}, (∀ x, -R ≤ x → x ≤ R → f x = g x) → E f = E g

def jump : Law where
  E := avg
  fixed b := by
    have mass : (FittedInt.law.map (fun p => (p.2:ℝ))).sum = den := by
      norm_num [FittedInt.law,den,FittedInt.D]
    unfold avg
    rw [List.sum_map_mul_right FittedInt.law (fun p => (p.2:ℝ)) b, mass]
    have := den_pos
    field_simp
  add f g := by
    simp only [avg, mul_add, List.sum_map_add, add_div]
  scale b f := by
    have e (p : ℤ × ℤ) : (p.2:ℝ) * (b*f p.1) = b*((p.2:ℝ)*f p.1) := by ring
    unfold avg
    simp_rw [e]
    rw [List.sum_map_mul_left, mul_div_assoc]
  mono := by
    intro f g h
    apply div_le_div_of_nonneg_right _ den_pos.le
    apply List.sum_le_sum
    intro p hp
    exact mul_le_mul_of_nonneg_left (h p.1) (by exact_mod_cast (support hp).2.2)
  R := 9
  pos := by norm_num
  localize := by
    intro f g h
    unfold avg
    have eq : FittedInt.law.map (fun a => (a.2:ℝ)*f a.1) =
        FittedInt.law.map (fun a => (a.2:ℝ)*g a.1) := by
      apply List.map_congr_left
      intro p hp
      rw [h p.1 (support hp).1 (support hp).2.1]
    rw [eq]

def idZ : Signal := fun x : ℤ => (x:ℝ)
def sqZ : Signal := fun x : ℤ => (x:ℝ)^2
def variance : ℝ := 167571980391099542 / 100000000000000000

theorem centered : jump.E idZ = 0 := by
  change avg idZ = 0
  norm_num [avg,idZ,FittedInt.law,den,FittedInt.D]

theorem second : jump.E sqZ = variance := by
  change avg sqZ = variance
  norm_num [avg,sqZ,FittedInt.law,den,FittedInt.D,variance]

namespace Law
variable (d : Law)

theorem sub (f g : Signal) : d.E (fun x => f x - g x) = d.E f - d.E g := by
  have e := d.add f (fun x => (-1) * g x)
  rw [d.scale] at e
  simpa only [neg_one_mul,sub_eq_add_neg] using e

theorem sum (s : Finset ℤ) (g : ℤ → Signal) :
    d.E (fun x => ∑ t ∈ s, g t x) = ∑ t ∈ s, d.E (g t) := by
  induction s using Finset.induction_on with
  | empty => simp only [Finset.sum_empty,d.fixed]
  | @insert a s ha ih =>
    simp only [Finset.sum_insert ha, d.add, ih]

def point (i : ℤ) : Law where
  E f := f i
  fixed _ := rfl
  add _ _ := rfl
  scale _ _ := rfl
  mono h := h i
  R := |i|
  pos := abs_nonneg _
  localize h := h i (neg_le_of_abs_le (le_refl _)) (le_abs_self _)

def extend (i : ℤ) : Law where
  E f := jump.E (fun j => d.E (fun x => f (max i (x - j))))
  fixed b := by simp only [d.fixed, jump.fixed]
  add f g := by simp only [d.add, jump.add]
  scale b f := by simp only [d.scale, jump.scale]
  mono h := jump.mono (fun j => d.mono (fun x => h (max i (x-j))))
  R := d.R + jump.R + |i|
  pos := add_nonneg (add_nonneg d.pos jump.pos) (abs_nonneg _)
  localize := by
    intro f g h
    apply jump.localize
    intro j hj hk
    apply d.localize
    intro x hx hy
    have hr := d.pos
    have hp := jump.pos
    have hn := abs_le.mp (le_refl |i|)
    apply h <;> omega

def cdf : Signal := fun t => d.E (fun x => step x t)

theorem extend_cdf (i : ℤ) : (d.extend i).cdf = row i d.cdf := by
  funext t
  change jump.E (fun j => d.E (fun x => step (max i (x-j)) t)) =
    if i ≤ t then jump.E (fun j => d.E (fun x => step x (t+j))) else 0
  split
  · rename_i ht
    apply jump.localize
    intro j _ _
    apply d.localize
    intro x _ _
    simp only [step, max_le_iff, ht, true_and, sub_le_iff_le_add]
  · rename_i ht
    simp only [step,max_le_iff,ht,false_and,if_false,d.fixed,jump.fixed]

theorem range_cdf : Function.support (fun t => step 0 t - d.cdf t) ⊆
    ↑(Finset.Ico (-d.R) d.R) := by
  intro t ht
  by_contra hn
  change t ∉ Finset.Ico (-d.R) d.R at hn
  rw [Finset.mem_Ico] at hn
  apply (Function.mem_support.mp ht)
  apply sub_eq_zero.mpr
  unfold cdf
  nth_rw 1 [← d.fixed (step 0 t)]
  apply d.localize
  intro x hx hy
  have := d.pos
  simp only [step]
  split <;> split <;> first | rfl | omega

theorem step_sum {lo hi x : ℤ} (h1 : lo ≤ x) (h2 : x ≤ hi) :
    (∑ t ∈ Finset.Ico lo hi, step x t) = (hi:ℝ) - x := by
  have e : (Finset.Ico lo hi).filter (fun t => x ≤ t) = Finset.Ico x hi := by
    ext t
    simp only [Finset.mem_filter, Finset.mem_Ico]
    omega
  unfold step
  rw [← Finset.sum_filter, e, Finset.sum_const, nsmul_eq_mul, Int.card_Ico,
    mul_one, ← Int.cast_natCast, Int.toNat_sub_of_le h2, Int.cast_sub]

theorem mass : (∑ᶠ t, (step 0 t - d.cdf t)) = d.E idZ := by
  have z := d.pos
  have expr : d.E (fun x => ∑ t ∈ Finset.Ico (-d.R) d.R, step x t) =
      d.E (fun x => (d.R:ℝ) - idZ x) := by
    apply d.localize
    intro x hx hy
    exact step_sum hx hy
  rw [finsum_eq_sum_of_support_subset _ d.range_cdf, Finset.sum_sub_distrib,
    step_sum (neg_nonpos.mpr z) z]
  unfold cdf
  rw [← d.sum (Finset.Ico (-d.R) d.R) (fun t x => step x t), expr,
    d.sub (fun _ => (d.R:ℝ)) idZ, d.fixed]
  simp

theorem head_le (i : ℤ) : (i:ℝ) ≤ (d.extend i).E idZ := by
  change (i:ℝ) ≤ jump.E (fun j => d.E (fun x => idZ (max i (x-j))))
  rw [← jump.fixed (i:ℝ)]
  apply jump.mono
  intro j
  rw [← d.fixed (i:ℝ)]
  apply d.mono
  intro x
  unfold idZ
  exact_mod_cast le_max_left i (x-j)

theorem tail_le (i : ℤ) : d.E idZ ≤ (d.extend i).E idZ := by
  have first : jump.E (fun j => d.E (fun x => idZ x - idZ j)) = d.E idZ := by
    have e (j : ℤ) : d.E (fun x => idZ x - idZ j) = d.E idZ - idZ j := by
      rw [d.sub idZ (fun _ => idZ j),d.fixed]
    simp_rw [e]
    rw [jump.sub (fun _ => d.E idZ) idZ, jump.fixed, centered, sub_zero]
  change d.E idZ ≤ jump.E (fun j => d.E (fun x => idZ (max i (x-j))))
  rw [← first]
  apply jump.mono
  intro j
  apply d.mono
  intro x
  unfold idZ
  rw [← Int.cast_sub]
  exact_mod_cast le_max_right i (x-j)

theorem extend_sq :
    (d.extend 0).E sqZ ≤ d.E sqZ + variance := by
  have expand (j : ℤ) : d.E (fun x => sqZ x + sqZ j - (2*idZ j)*idZ x) =
      d.E sqZ + sqZ j - (2*d.E idZ)*idZ j := by
    rw [d.sub (fun x => sqZ x + sqZ j) (fun x => (2*idZ j)*idZ x),
      d.add sqZ (fun _ => sqZ j), d.fixed, d.scale (2*idZ j) idZ]
    ring
  have eq : jump.E (fun j => d.E (fun x => sqZ x + sqZ j - (2*idZ j)*idZ x)) =
      d.E sqZ + variance := by
    simp_rw [expand]
    rw [jump.sub (fun j => d.E sqZ + sqZ j) (fun j => (2*d.E idZ)*idZ j),
      jump.add (fun _ => d.E sqZ) sqZ, jump.fixed, jump.scale (2*d.E idZ) idZ,
      centered, second, mul_zero, sub_zero]
  rw [← eq]
  change jump.E (fun j => d.E (fun x => sqZ (max 0 (x-j)))) ≤ _
  apply jump.mono
  intro j
  apply d.mono
  intro x
  unfold idZ sqZ
  rw [Int.cast_max,Int.cast_zero,Int.cast_sub]
  rcases le_total 0 ((x:ℝ)-j) with h|h
  · rw [max_eq_right h]
    exact le_of_eq (by ring)
  · rw [max_eq_left h]
    linarith only [sq_nonneg ((x:ℝ)-j)]

theorem square_mean : (d.E idZ)^2 ≤ d.E sqZ := by
  have b : d.E (fun x => (2*d.E idZ)*idZ x) ≤ d.E (fun x => sqZ x + (d.E idZ)^2) := by
    apply d.mono
    intro x
    change (2*d.E idZ)*idZ x ≤ (idZ x)^2 + (d.E idZ)^2
    linarith only [sq_nonneg (idZ x - d.E idZ)]
  rw [d.scale (2*d.E idZ) idZ, d.add sqZ (fun _ => (d.E idZ)^2),d.fixed] at b
  linarith only [b]

end Law

def walk : List ℤ → Law
  | [] => Law.point 0
  | [i] => Law.point i
  | i::j::js => (walk (j::js)).extend i

theorem representation (hs : List ℤ) (hn : hs ≠ []) : message hs = (walk hs).cdf := by
  induction hs with
  | nil => contradiction
  | cons i is ih =>
    cases is with
    | nil =>
      rw [walk, message, message]
      funext t
      change (if i ≤ t then jump.E (fun _ => 1) else 0) = step i t
      rw [jump.fixed]
      rfl
    | cons j js =>
      rw [message,ih (by simp),walk,Law.extend_cdf]

theorem price_walk (hs : List ℤ) (hn : hs ≠ []) : price hs = (walk hs).E idZ := by
  unfold price
  rw [representation hs hn]
  exact (walk hs).mass

theorem walk_ge (hs : List ℤ) (x : ℤ) (hx : x ∈ hs) : (x:ℝ) ≤ (walk hs).E idZ := by
  induction hs with
  | nil => contradiction
  | cons i is ih =>
    cases is with
    | nil =>
      have e := List.mem_singleton.mp hx
      subst x
      rw [walk]
      exact le_rfl
    | cons j js =>
      rw [walk]
      rcases List.mem_cons.mp hx with rfl|ht
      · exact Law.head_le _ _
      · exact (ih ht).trans (Law.tail_le _ _)

theorem flat_second (n : ℕ) :
    (walk (List.replicate (n+1) 0)).E sqZ ≤ (n:ℝ) * variance := by
  induction n with
  | zero =>
    change ((0:ℤ):ℝ)^2 ≤ ((0:ℕ):ℝ) * variance
    norm_num
  | succ n ih =>
    rw [List.replicate_succ, List.replicate_succ,walk]
    rw [List.replicate_succ] at ih
    refine (Law.extend_sq _).trans ?_
    rw [Nat.cast_succ, add_mul,one_mul]
    exact add_le_add_left ih _

theorem flat_sq (n : ℕ) :
    price (List.replicate (n+1) (0:ℤ)) ^ 2 ≤ (n:ℝ) * variance := by
  rw [price_walk _ (by simp)]
  exact (Law.square_mean _).trans (flat_second n)

end EdenFitted.Initial

namespace EdenFitted
open Initial
set_option autoImplicit false

theorem dominates (hs : List ℤ) (x : ℤ) (hx : x ∈ hs) : (x:ℝ) ≤ price hs := by
  rw [price_walk hs (List.ne_nil_of_mem hx)]
  exact walk_ge hs x hx

theorem initial (n a : ℕ) (ha : 0 < a) (hb : n * (1919031:ℝ) / 1000000 ≤ (a:ℝ)^2) :
    price (List.replicate (n+1) (0:ℤ)) ≤ (a:ℝ) := by
  have v : variance ≤ 1919031 / 1000000 := by norm_num [variance]
  apply le_of_sq_le_sq _ (by exact_mod_cast ha.le)
  refine (flat_sq n).trans (le_trans ?_ hb)
  rw [mul_div_assoc]
  exact mul_le_mul_of_nonneg_left v (Nat.cast_nonneg n)

end EdenFitted
#check EdenFitted.dominates
#check EdenFitted.initial
#print axioms EdenFitted.Initial.second
#print axioms EdenFitted.Initial.Law.mass
#print axioms EdenFitted.Initial.flat_sq
#print axioms EdenFitted.dominates
#print axioms EdenFitted.initial
