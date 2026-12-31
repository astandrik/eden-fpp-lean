import Q7Degree

/-! Regroup the physical clock sum into one regular advance per row and both
directional contacts, including repairs charged to the fixed exterior rows. -/
noncomputable section
open OAI.PlanarFPP EdenRect Finset
namespace EdenQuad.Phys
open scoped Classical
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000

variable {T L : ℕ} {f : Field} {x y z : ℤ}

theorem along {x : ℤ} : x ∈ coord T (4*T) ↔ -(T:ℤ) ≤ x ∧ x ≤ 3*(T:ℤ) := by
  rw [mem_coord]
  omega

theorem across {y : ℤ} : y ∈ coord T (2*T) ↔ inside T y := by
  rw [mem_coord,inside]
  omega

theorem horizontal_mem (len : L ≤ 2*T) (ok : Valid T L f)
    (hy : inside T y) (xp : 0 ≤ x) :
    ((x,y) ∈ sites T f ↔ occupied T f y x) := by
  refine ⟨fun h ↦ (mem_sites.mp h).2,fun h ↦ mem_sites.mpr ⟨mem_nodes.mpr ?_,h⟩⟩
  have le := h.1
  have t := (ok.fit y hy).2.1
  exact ⟨by simp only; omega,by simp only; omega,hy⟩

theorem vertical_mem (hx : x ∈ coord T (4*T)) :
    (x,y) ∈ sites T f ↔ inside T y ∧ occupied T f y x := by
  rw [mem_sites,mem_nodes]
  have v := along.mp hx
  exact ⟨fun h ↦ ⟨h.1.2.2,h.2⟩,fun h ↦ ⟨⟨v.1,v.2,h.1⟩,h.2⟩⟩

theorem sum_dirs (len : L ≤ 2*T) (ok : Valid T L f) (hy : inside T y)
    (hx : x ∈ coord T (4*T)) (b : ℝ) :
    (∑ d ∈ dirs, if Incoming (sites T f) (x,y) d then b else 0) =
      receives T f y x * b := by
  by_cases hit0 : occupied T f y x
  · have m := (vertical_mem hx).mpr ⟨hy,hit0⟩
    rw [receives,if_pos hit0,zero_mul]
    exact sum_eq_zero fun i _ ↦ if_neg (fun h ↦ h.1 m)
  · have miss : (x,y) ∉ sites T f := fun h ↦ hit0 ((vertical_mem hx).mp h).2
    have pos : 0 < x := lt_of_not_ge (fun h ↦ hit0 (valid_zero ok hy h))
    have scale (p : Prop) [Decidable p] : (if p then b else 0) = hit p*b := by
      by_cases q : p
      · rw [if_pos q,hit_yes q,one_mul]
      · rw [if_neg q,hit_no q,zero_mul]
    rw [receives,if_neg hit0]
    simp only [dirs,sum_insert,mem_insert,mem_singleton,
      reduceCtorEq,or_self,not_false_eq_true,sum_singleton,Incoming,miss,not_false_eq_true,
      true_and,Step.delta,Prod.mk_add_mk,add_zero,← sub_eq_add_neg]
    rw [scale,scale,scale,scale]
    rw [hit_same (horizontal_mem len ok hy (show 0 ≤ x-1 by omega)),
        hit_same (horizontal_mem len ok hy (show 0 ≤ x+1 by omega)),
        hit_same (vertical_mem (y:=y-1) (f:=f) hx),
        hit_same (vertical_mem (y:=y+1) (f:=f) hx)]
    ring

theorem directed_sum (len : L ≤ 2*T) (ok : Valid T L f) (hy : inside T y)
    (z : ℤ) (g : Row → ℝ) :
    (∑ x ∈ coord T (4*T), directed (f y) (f z) x * g (amend (f y) x)) =
      vertical (f y) (f z) g := by
  obtain ⟨non,hi,bm,positive,tall⟩ := ok.fit y hy
  have hj : (f z).h ≤ (L:ℤ) := by
    by_cases hz : inside T z
    · exact (ok.fit z hz).2.1
    rw [ok.fixed z hz]
    change -100 ≤ (L:ℤ)
    omega
  simp only [directed,add_mul,sum_add_distrib]
  unfold vertical
  congr 1
  · congr 1
    · symm
      have inc : Ioc (f y).h (f z).h ⊆ coord T (4*T) := by
        intro x hx
        obtain ⟨hx,hz'⟩ := mem_Ioc.mp hx
        apply along.mpr
        omega
      refine sum_congr rfl ?_ |>.trans (sum_subset inc ?_)
      · intro x hx
        have lift := (mem_Ioc.mp hx).1
        simp [hit,amend,lift]
      · intro x _ no
        rw [hit_no (show ¬ ((f y).h < x ∧ (f z).owns x) from
          fun h ↦ no (mem_Ioc.mpr ⟨h.1,own_le h.2⟩)),zero_mul]
    · let x0 := slot (f y)
      have eq : ∀ x : ℤ, hit (x=x0) * frontPay (f y) (f z) * g (amend (f y) x) =
          if x=x0 then frontPay (f y) (f z)*g (repaired (f y)) else 0 := by
        intro x
        by_cases q : x=x0
        · have k : x ≤ (f y).h ∧ ¬(x=(f y).h-2 ∧ (f y).m=2) := by
            unfold x0 slot at q
            split at q <;> omega
          rw [if_pos q,hit_yes q,one_mul,amend,if_neg k.1.not_gt,if_neg k.2]
        · rw [if_neg q,hit_no q,zero_mul,zero_mul]
      dsimp only [x0] at eq
      simp_rw [eq]
      rw [sum_ite_eq']
      by_cases m : (f y).m = 0
      · simp [frontPay,m]
      · have h := positive m
        have mem : x0 ∈ coord T (4*T) := by
          apply along.mpr
          unfold x0 slot
          split <;> omega
        rw [if_pos mem]
  · by_cases m : (f y).m = 2
    · let x0 := (f y).h-2
      have eq : ∀ x : ℤ, hit (x=x0) * backPay (f y) (f z) * g (amend (f y) x) =
          if x=x0 then backPay (f y) (f z)*g ⟨(f y).h,1⟩ else 0 := by
        intro x
        by_cases q : x=x0
        · rw [if_pos q,hit_yes q,one_mul,amend,if_neg (by unfold x0 at q; omega),
            if_pos ⟨q,m⟩]
        · rw [if_neg q,hit_no q,zero_mul,zero_mul]
      dsimp only [x0] at eq
      simp_rw [eq]
      rw [sum_ite_eq']
      have ht := tall (Or.inl m)
      rw [if_pos (along.mpr (by omega))]
    · simp [backPay,m]

end EdenQuad.Phys
#print axioms EdenQuad.Phys.sum_dirs
#print axioms EdenQuad.Phys.directed_sum
