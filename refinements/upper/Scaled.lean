import BatchProof

/-! Scale-specific adaptation of the local CapRows through CapGroups.
Use integer prices 4W, advancement credit 4B−1, and unit cost 4S+43.
Original geometric, reflection and affine limit lemmas are imported unchanged. -/
open EdenCap (go drift Decreases go_range paired_decreases initial
  affine_limit remove_penalty vertical_penalty)
set_option maxHeartbeats 2400000

namespace Tight
open EdenUpper

variable {σ γ : Type}

def GroupRow (sites : σ → Finset Label) (W : σ → ℤ) (i : σ) (s : Finset γ)
    (r : γ → ℕ) (dest : γ → σ) (adv : γ → Bool) : Prop :=
  (4000000043 + ∑ j ∈ s, (r j : ℤ) *
    (W (dest j) - (if adv j then 1739813255 else 0) - W i) ≤ 0) ∧
  ∃ a : (j : ↥s) → Fin (r j.val) → Slot,
    (∀ j e, (a j e).site ∈ sites i) ∧
    Function.Injective (fun z : Σ j : ↥s, Fin (r j.val) ↦ a z.1 z.2) ∧
    (∀ j e, Supplied (sites i) (sites (dest j.val)) (if adv j.val then 1 else 0) (a j e))

theorem groupRow_of_targets (sites : σ → Finset Label) (W : σ → ℤ) (i : σ) (s : Finset γ)
    (r : γ → ℕ) (dest : γ → σ) (adv : γ → Bool) (targetAddr : γ → Address)
    (cost : 4000000043 + ∑ j ∈ s, (r j : ℤ) *
      (W (dest j) - (if adv j then 1739813255 else 0) - W i) ≤ 0)
    (targets : Function.Injective (fun j : ↥s ↦ targetAddr j.val))
    (slots : ∀ j ∈ s, ∃ f : Fin (r j) → Slot, Function.Injective f ∧
      (∀ e, (f e).site ∈ sites i) ∧ (∀ e, (f e).target = targetAddr j) ∧
      (∀ e, Supplied (sites i) (sites (dest j)) (if adv j then 1 else 0) (f e))) :
    GroupRow sites W i s r dest adv := by
  choose a inj src eq ok using fun j : ↥s ↦ slots j.val j.property
  refine ⟨cost, a, src, ?_, ok⟩
  rintro ⟨j,e⟩ ⟨k,d⟩ h
  change a j e = a k d at h
  have he : j = k := targets ((eq j e).symm.trans ((congrArg Slot.target h).trans (eq k d)))
  subst k
  rw [inj j h]

/-- Every term is an individual arrow. Repetition of a destination is permitted. -/
def Row (sites : σ → Finset Label) (W : σ → ℤ) (i : σ) : Prop :=
  ∃ (m : ℕ) (a : Fin m → Slot) (dest : Fin m → σ) (adv : Fin m → Bool),
    (4000000043 + ∑ e, (W (dest e) - (if adv e then 1739813255 else 0) - W i) ≤ 0) ∧
    (∀ e, (a e).site ∈ sites i) ∧ Function.Injective a ∧
    (∀ e, Supplied (sites i) (sites (dest e)) (if adv e then 1 else 0) (a e))

theorem GroupRow.row {sites : σ → Finset Label} {W : σ → ℤ} {i : σ} {s : Finset γ}
    {r : γ → ℕ} {dest : γ → σ} {adv : γ → Bool} (h : GroupRow sites W i s r dest adv) :
    Row sites W i := by
  classical
  obtain ⟨cost, a, src, inj, ok⟩ := h
  let E := Σ j : ↥s, Fin (r j.val)
  let e := (Fintype.equivFin E).symm
  let val (j : γ) : ℤ := W (dest j) - (if adv j then 1739813255 else 0) - W i
  refine ⟨Fintype.card E, fun t ↦ a (e t).1 (e t).2, fun t ↦ dest (e t).1.val,
    fun t ↦ adv (e t).1.val, ?_, fun _ ↦ src _ _, inj.comp e.injective, fun _ ↦ ok _ _⟩
  change 4000000043 + ∑ t, val (e t).1.val ≤ 0
  rw [e.sum_comp (fun z : E ↦ val z.1.val), Fintype.sum_sigma]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  have hsum := Finset.sum_finset_coe (fun j ↦ (r j:ℤ)*val j) s
  exact (add_le_add_right hsum.le _).trans cost

/-- A choice of the local witnesses. No rank or dense transition matrix. -/
structure Plan (sites : σ → Finset Label) (W : σ → ℤ) where
  m : σ → ℕ
  a : ∀ i, Fin (m i) → Slot
  dest : ∀ i, Fin (m i) → σ
  adv : ∀ i, Fin (m i) → Bool
  cost : ∀ i, 4000000043 +
    ∑ e, (W (dest i e) - (if adv i e then 1739813255 else 0) - W i) ≤ 0
  src : ∀ i e, (a i e).site ∈ sites i
  inj : ∀ i, Function.Injective (a i)
  ok : ∀ i e, Supplied (sites i) (sites (dest i e)) (if adv i e then 1 else 0) (a i e)

theorem plan_of_rows {sites : σ → Finset Label} {W : σ → ℤ} (h : ∀ i, Row sites W i) :
    Nonempty (Plan sites W) := by
  unfold Row at h
  choose m a dest adv cost src inj ok using h
  exact ⟨⟨m,a,dest,adv,cost,src,inj,ok⟩⟩

end Tight

namespace Tight
open EdenUpper
noncomputable section
set_option maxHeartbeats 1500000

def cap : ℝ := 1739813255 / 4000000043

def change (p q : ℤ) (b : Bool) : ℝ :=
  ((q - (if b then 1739813255 else 0) - p : ℤ) : ℝ) / 4000000043

theorem cap_pos : 0 < cap := by norm_num [cap]

variable {σ : Type} {sites : σ → Finset Label} {W : σ → ℤ}

namespace Plan
variable (p : Plan sites W)

def delta (i : σ) (e : Fin (p.m i)) := change (W i) (W (p.dest i e)) (p.adv i e)

theorem falls (i : σ) : ∑ e, p.delta i e ≤ -1 := by
  have h := p.cost i
  have a : (∑ e, (W (p.dest i e) - (if p.adv i e then (1739813255:ℤ) else 0) - W i)) ≤
      (-4000000043 : ℤ) := by omega
  have b := Int.cast_le (R := ℝ) |>.mpr a
  unfold delta change
  rw [← Finset.sum_div, div_le_iff₀ (by norm_num)]
  norm_num only [Int.cast_sum, Int.cast_neg, Int.cast_ofNat] at b
  linarith only [b]

theorem positive (i : σ) : 0 < p.m i := by
  by_contra! h
  have g : IsEmpty (Fin (p.m i)) :=
    ⟨fun e ↦ by have := e.isLt; omega⟩
  have t := p.falls i
  norm_num at t

/-- All constants are chosen once for the finite table. -/
structure Buffer (p : Plan sites W) where
  low : ℝ
  scale : ℝ
  J : ℝ
  floor : ∀ i, low ≤ (W i : ℝ) / 4000000043
  many : ∀ i, 2 * (p.m i : ℝ) ≤ scale
  nonneg : 0 ≤ J
  jumps : ∀ i e, (1 + scale * p.delta i e)^2 ≤ J

theorem buffer [Finite σ] : Nonempty p.Buffer := by
  obtain ⟨low,hl⟩ := (Set.finite_range (fun i ↦ (W i:ℝ) / 4000000043)).bddBelow
  obtain ⟨scale,hs⟩ := (Set.finite_range (fun i ↦ 2 * (p.m i:ℝ))).bddAbove
  let jump (z : σ × σ × Bool) := (1 + scale * change (W z.1) (W z.2.1) z.2.2)^2
  obtain ⟨J,hj⟩ := (Set.finite_range jump).bddAbove
  exact ⟨⟨low,scale,max 0 J, fun i ↦ hl ⟨i,rfl⟩, fun i ↦ hs ⟨i,rfl⟩,
    le_max_left .., fun i e ↦ (hj ⟨(i,p.dest i e,p.adv i e),rfl⟩).trans (le_max_right ..)⟩⟩

namespace Buffer
variable {p} (b : p.Buffer)

def resource (z x : ℤ) (i : σ) : ℝ :=
  ((z:ℝ) - x) * cap + (W i:ℝ) / 4000000043 - b.low

def weight (z x : ℤ) (i : σ) (r : ℕ) : ℝ :=
  r + b.scale * b.resource z x i + b.J + 1

def bound (z x : ℤ) (i : σ) (r : ℕ) (L ε : ℝ) : ℝ :=
  b.resource z x i + L + ε * b.weight z x i r ^ 2

theorem resource_nonneg {z x : ℤ} (h : x ≤ z) (i : σ) : 0 ≤ b.resource z x i := by
  unfold resource
  have a := mul_nonneg (sub_nonneg.mpr (Int.cast_le.mpr h)) cap_pos.le
  linarith only [a,b.floor i]

theorem weight_lower {z x : ℤ} (h : x ≤ z) (i : σ) (r : ℕ) :
    (r:ℝ) + (b.J+1) ≤ b.weight z x i r := by
  have pos : 0 ≤ b.scale := (show 0 ≤ 2 * (p.m i:ℝ) by positivity).trans (b.many i)
  unfold weight
  linarith only [mul_nonneg pos (b.resource_nonneg h i)]

theorem resource_step (z x : ℤ) (i : σ) (e : Fin (p.m i)) :
    b.resource z (x + go (p.adv i e)) (p.dest i e) = b.resource z x i + p.delta i e := by
  unfold resource delta go cap change
  cases p.adv i e <;> simp only [Bool.false_eq_true,if_false,if_true] <;> push_cast <;> ring

theorem step {z x : ℤ} (h : x ≤ z) (i : σ) (r : ℕ) (L ε t : ℝ) (he : 0 < ε) :
    1 + ∑ e, (b.bound z (x + go (p.adv i e)) (p.dest i e) (r+1) L ε + (t+ε)) ≤
      (p.m i:ℝ) * (b.bound z x i r L ε + t) := by
  have hw (e : Fin (p.m i)) :
      b.weight z (x + go (p.adv i e)) (p.dest i e) (r+1) =
        b.weight z x i r + (1 + b.scale * p.delta i e) := by
    rw [weight, b.resource_step, weight, Nat.cast_succ]
    ring
  have ha := b.weight_lower h i r
  simp only [bound, hw, b.resource_step]
  exact drift (p.delta i) _ _ _ _ _ _ _ (b.many i) b.nonneg
    (by linarith only [ha,Nat.cast_nonneg (α := ℝ) r]) (p.falls i) (b.jumps i) he

end Buffer
end Plan
end
end Tight

namespace Tight
open EdenUpper OAI.PlanarFPP Set
noncomputable section
set_option maxHeartbeats 1500000

namespace Plan
variable {σ : Type} {sites : σ → Finset Label} {W : σ → ℤ} {p : Plan sites W}

theorem member (p : Plan sites W) (i : σ) : (sites i).Nonempty :=
  ⟨_,p.src i ⟨0,p.positive i⟩⟩

namespace Buffer
variable (b : p.Buffer)
variable {G : Set Vertex → ℝ} {y z : ℤ} {L ε : ℝ}

theorem grow (hg : obeys G) (mono : Decreases G) (he : 0 < ε)
    (doneAt : ∀ i B f r, Holds (sites i) z B f → within y r B → G B ≤ L + ε*(r:ℝ)^2)
    (j : ℕ) {x : ℤ} (hx : x ≤ z) (i : σ) (B : Set Vertex) (f : Frame) (r : ℕ)
    (h : Holds (sites i) x B f) (hr : within y r B)
    (t : ℝ) (ht : 0 ≤ t) (bad : b.bound z x i r L ε + t < G B) :
    t + (j:ℝ)*ε ≤ G B - L := by
  induction j generalizing x i B f r t with
  | zero =>
    rw [Nat.cast_zero, zero_mul, add_zero]
    unfold bound at bad
    linarith only [bad, b.resource_nonneg hx i,
      mul_nonneg he.le (sq_nonneg (b.weight z x i r))]
  | succ j ih =>
    rcases lt_or_eq_of_le hx with hx'|eq
    · have reps (e : Fin (p.m i)) : ∃ v ∈ B, located x f (addr (p.a i e).site) v :=
        h _ (p.src i e)
      choose v hv loc using reps
      let move (e : Fin (p.m i)) := (p.a i e).lift f (v e)
      let C (e : Fin (p.m i)) := insert (move e).dst B
      have bell := hg _ B move C hv (Slot.lift_injective (p.inj i) loc)
        (fun _ ↦ insert_nonempty _ _) (fun _ ↦ Set.Subset.rfl)
      have pos : 0 < (p.m i:ℝ) := by exact_mod_cast p.positive i
      have step := b.step hx i r L ε t he
      have lt := lt_of_le_of_lt step ((mul_lt_mul_of_pos_left bad pos).trans_le bell)
      have better := Finset.exists_lt_of_sum_lt (lt_of_add_lt_add_left lt)
      obtain ⟨e, _, he'⟩ := better
      obtain ⟨f', h'⟩ := h.transfer (a := p.a i e) (loc e) (p.ok i e)
      have wx : x + go (p.adv i e) ≤ z := by have := go_range (p.adv i e); omega
      have wr : within y (r+1) (C e) := hr.next (a := move e) (hv e) Set.Subset.rfl
      have lower := ih wx (p.dest i e) (C e) f' (r+1) h' wr (t+ε) (add_nonneg ht he.le) he'
      have keep : G (C e) ≤ G B := mono B _ ⟨_,hv e⟩ (Set.subset_insert ..)
      rw [Nat.cast_succ]
      linarith only [lower, keep]
    · subst x
      have w : (r:ℝ) ≤ b.weight z z i r := by
        linarith only [b.weight_lower (le_refl z) i r, b.nonneg]
      have sq := mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (Nat.cast_nonneg _) w 2) he.le
      unfold bound at bad
      linarith only [bad, doneAt i B f r h hr, ht, sq, b.resource_nonneg (le_refl z) i]

theorem local_bound (hg : obeys G) (mono : Decreases G) (he : 0 < ε)
    (doneAt : ∀ i B f r, Holds (sites i) z B f → within y r B → G B ≤ L + ε*(r:ℝ)^2)
    {x : ℤ} (hx : x ≤ z) (i : σ) (B : Set Vertex) (f : Frame) (r : ℕ)
    (h : Holds (sites i) x B f) (hr : within y r B) :
    G B ≤ b.bound z x i r L ε := by
  by_contra! contra
  obtain ⟨j, hj⟩ := exists_nat_gt ((G B-L)/ε)
  have lower := b.grow hg mono he doneAt j hx i B f r h hr 0 le_rfl (by simpa using contra)
  rw [zero_add] at lower
  exact not_lt.mpr lower ((div_lt_iff₀ he).mp hj)

end Buffer
end Plan
end
end Tight

namespace Tight
open EdenUpper OAI.PlanarFPP Set
noncomputable section
set_option maxHeartbeats 1500000

theorem finish {σ : Type} {sites : σ → Finset Label} {W : σ → ℤ}
    (p : Plan sites W) (q : Vertex) (y z : ℤ) (L ε : ℝ) (he : 0 < ε)
    (endValue : ∀ d : ℤ,
      (value q {(z,y+d)} + value q {(z,y-d)}) / 2 ≤ L + ε*(d:ℝ)^2)
    (i : σ) (B : Set Vertex) (f : Frame) (r : ℕ) (h : Holds (sites i) z B f)
    (hr : within y r B) : paired q y B ≤ (4+L) + ε*(r:ℝ)^2 := by
  obtain ⟨c,hc⟩ := p.member i
  obtain ⟨⟨u,v⟩,hv,hpos⟩ := h c hc
  have hx : u = z - c.1.val := by simpa [addr,sub_eq_add_neg] using hpos.1
  have reach : (z,v) ∈ row u v c.1.val := by
    simp only [row,mem_ofPred_eq,and_true]
    omega
  have d : |((v-y:ℤ):ℝ)| ≤ r := by exact_mod_cast hr (u,v) hv
  have sq := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) d 2) he.le
  rw [sq_abs] at sq
  have stop := (paired_end q y (Set.mem_singleton (z,v)))
  have final := endValue (v-y)
  rw [show y+(v-y) = v by omega, show y-(v-y) = y+y-v by omega] at final
  unfold mirror at stop
  have m := paired_decreases q y
  have a := m _ _ (Set.singleton_nonempty (u,v)) (Set.singleton_subset_iff.mpr hv)
  have b := warmup (paired_obeys q y) u v c.1.val
  have e := m _ _ (Set.singleton_nonempty (z,v)) (Set.singleton_subset_iff.mpr reach)
  have b4 : (c.1.val:ℝ) ≤ 4 := by exact_mod_cast Nat.le_of_lt_succ c.1.isLt
  linarith only [a,b,e,b4,stop,final,sq]

end
end Tight

namespace Tight
open EdenUpper EdenAxis OAI.PlanarFPP MeasureTheory
noncomputable section
set_option maxHeartbeats 1500000

namespace Plan.Buffer
variable {σ : Type} {sites : σ → Finset Label} {W : σ → ℤ}
  {p : Plan sites W} (b : p.Buffer)

def overhead (i : σ) : ℝ := 8 + 12 * ((sites i).card:ℝ) + b.resource 0 0 i

def penalty (i : σ) (n : ℕ) : ℝ := b.weight n 0 i 12 ^ 2

def charge (i : σ) (n : ℕ) (ε : ℝ) : ℝ :=
  (n:ℝ) * cap + b.overhead i + ε * b.penalty i n

theorem block (q : Vertex) (x y : ℤ) (i : σ) (n : ℕ) (L ε : ℝ) (he : 0 < ε)
    (endValue : ∀ d : ℤ, (value q {(x+(n+4),y+d)} + value q {(x+(n+4),y-d)}) / 2 ≤
      L + ε*(d:ℝ)^2) :
    value q {(x,y)} ≤ b.charge i n ε + L := by
  obtain ⟨B,_,h,w,cost⟩ := initial (paired_obeys q y) x y (sites i)
  have le : x+4 ≤ x+((n:ℤ)+4) := by omega
  have hB := b.local_bound (paired_obeys q y) (paired_decreases q y) he
    (finish p q y _ L ε he endValue) le i B _ 12 h w
  have ht := (paired_start q x y).trans
    (add_le_add_right (cost.trans (add_le_add_right hB _)) _)
  apply ht.trans
  unfold bound charge overhead penalty weight resource
  push_cast
  exact le_of_eq (by ring)

theorem repeat_blocks (i : σ) (n : ℕ) (ε : ℝ) (he : 0 < ε)
    (j : ℕ) (x y : ℤ) :
    value (x+(j:ℤ)*(n+4),0) {(x,y)} ≤
      (j:ℝ) * b.charge i n ε + 1/ε + ε*(y:ℝ)^2 := by
  induction j generalizing x y with
  | zero =>
    simp only [Nat.cast_zero, zero_mul, add_zero, zero_add]
    exact (value_vertical x y).trans (vertical_penalty _ _ he)
  | succ j ih =>
    let q : Vertex := (x+((j+1:ℕ):ℤ)*(n+4),0)
    have hq : q = (x+(n+4)+(j:ℤ)*(n+4),0) := by
      unfold q
      push_cast
      congr 1
      ring
    let L := (j:ℝ) * b.charge i n ε + 1/ε + ε*(y:ℝ)^2
    have doneAt (d : ℤ) :
        (value q {(x+(n+4),y+d)} + value q {(x+(n+4),y-d)}) / 2 ≤ L + ε*(d:ℝ)^2 := by
      rw [hq]
      have h := add_le_add (ih (x+(n+4)) (y+d)) (ih (x+(n+4)) (y-d))
      rw [Int.cast_add,Int.cast_sub] at h
      unfold L
      linarith only [h]
    refine (b.block q x y i n L ε he doneAt).trans ?_
    unfold L
    rw [Nat.cast_succ]
    exact le_of_eq (by ring)

theorem unit_bound (i : σ) (n : ℕ) (ε : ℝ) (he : 0 < ε) :
    mu * ((n:ℝ)+4) ≤ b.charge i n ε := by
  apply affine_limit _ _ (1/ε)
  intro j
  have h := b.repeat_blocks i n ε he j 0 0
  simp only [Int.cast_zero, zero_add, zero_pow (by decide : 2 ≠ 0), mul_zero, add_zero] at h
  have eq : value ((j:ℤ)*(n+4),0) {(0,0)} =
      ∫ w, point (j*(n+4)) w ∂law := by
    unfold value point
    simp only [time_singleton, axis_scale, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat]
    rfl
  have key := (mu_le_mean (j*(n+4))).trans (eq.symm.le.trans h)
  push_cast at key
  linarith only [key]

include b in
theorem upper (i : σ) : mu ≤ cap := by
  apply affine_limit _ _ (b.overhead i - 4*mu)
  intro n
  have h := remove_penalty (mu * ((n:ℝ)+4)) ((n:ℝ)*cap + b.overhead i)
    (b.penalty i n) (b.unit_bound i n)
  linarith only [h]

end Plan.Buffer
end
end Tight

namespace Tight
open EdenUpper OAI.PlanarFPP

variable {σ γ : Type} [Finite σ] [Nonempty σ]

theorem upper_of_rows (sites : σ → Finset Label) (W : σ → ℤ)
    (h : ∀ i, Row sites W i) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 1739813255/4000000043 := by
  obtain ⟨p⟩ := plan_of_rows h
  obtain ⟨b⟩ := p.buffer
  obtain ⟨i⟩ := ‹Nonempty σ›
  exact b.upper i

theorem upper_of_groups (sites : σ → Finset Label) (W : σ → ℤ)
    (h : ∀ i, ∃ (s : Finset γ) (r : γ → ℕ) (dest : γ → σ) (adv : γ → Bool),
      GroupRow sites W i s r dest adv) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 1739813255/4000000043 := by
  apply upper_of_rows sites W
  intro i
  obtain ⟨_,_,_,_,ok⟩ := h i
  exact ok.row

end Tight

#print axioms Tight.Plan.falls
#print axioms Tight.Plan.Buffer.upper
#print axioms Tight.upper_of_groups
