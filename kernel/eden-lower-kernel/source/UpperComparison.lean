import UpperEnvelope

/-! A local lift of the counted arrows suffices for the literal finite block
comparison on the original exponential field. No coupling assumption is used. -/
open Set MeasureTheory OAI.PlanarFPP EdenAxis EdenInternal EdenCesaro EdenFinal
noncomputable section
namespace EdenUpper

lemma time_singleton (q v : Vertex) (w : Sample) :
    time q {v} w = passageTime (weights w) v q := by
  refine le_antisymm (time_le q (Set.mem_singleton v) w)
    (le_time q (Set.singleton_nonempty v) w _ ?_)
  rintro x hx ds hd
  obtain rfl := Set.mem_singleton_iff.mp hx
  exact passageTime_le_cost _ (fun _ ↦ le_max_left _ _) _ _ ds hd

lemma value_walk (q v : Vertex) (ds : List Step) (hd : v + displacement ds = q) :
    value q {v} ≤ ds.length := by
  induction ds generalizing v with
  | nil =>
    simp only [displacement_nil,add_zero] at hd
    subst q
    have hz (w : Sample) : time v {v} w = 0 :=
      (time_singleton ..).trans (passageTime_self _ (fun _ ↦ le_max_left _ _) _)
    simp [value,hz]
  | cons s ds ih =>
    rw [displacement_cons,← add_assoc] at hd
    have step := one_move (value_obeys q) (B := {v}) (C := {v + s.delta}) ⟨v,s⟩
      (Set.mem_singleton _) (Set.singleton_nonempty _) (Set.singleton_subset_iff.mpr
        (Set.mem_insert _ _))
    refine step.trans ((add_le_add_right (ih _ hd) _).trans ?_)
    rw [List.length_cons,Nat.cast_succ,add_comm]

lemma value_vertical (x y : ℤ) : value (x,0) {(x,y)} ≤ |(y:ℝ)| := by
  have h := value_walk (x,0) (x,y) (vertical (-y)) (by simp [displacement_vertical])
  refine h.trans ?_
  unfold vertical
  split
  next h =>
    rw [List.length_replicate,← Int.cast_natCast,Int.toNat_of_nonneg h,
      Int.cast_neg]
    exact neg_le_abs _
  next h =>
    rw [neg_neg,List.length_replicate,← Int.cast_natCast,Int.toNat_of_nonneg (by omega)]
    exact le_abs_self _

variable {σ S : Type} [Fintype σ] [Fintype S] [DecidableEq σ] [DecidableEq S]
  {N : Network σ S} {start : S → σ} {seed : S} {good : ℤ → σ → Set Vertex → Prop}

theorem Lift.repeat_blocks (l : Lift N start seed good) (n b : ℕ) (x y : ℤ) :
    value (x+(b:ℤ)*(n+4),0) {(x,y)} ≤
      (b:ℝ) * (4 + total (transition (N.P start)) (N.g start 1) seed n) +
      envelope ((n:ℝ)*107586808) b y := by
  induction b generalizing x y with
  | zero =>
    simp only [Nat.cast_zero,zero_mul,add_zero,zero_add,envelope_zero]
    exact value_vertical x y
  | succ b ih =>
    let F := total (transition (N.P start)) (N.g start 1) seed n
    let H := (n:ℝ)*107586808
    let q : Vertex := (x+((b+1:ℕ):ℤ)*(n+4),0)
    have hq : q = (x+(n+4)+(b:ℤ)*(n+4),0) := by
      unfold q
      push_cast
      congr 1
      ring
    let L := (b:ℝ)*(4+F) + envelope H (b+1) y
    have finish (d : ℤ) (hd : |d| ≤ ((n*107586808:ℕ):ℤ)) :
        (value q {(x+(n+4),y+d)} + value q {(x+(n+4),y-d)}) / 2 ≤ L := by
      rw [hq]
      have h := add_le_add (ih (x+(n+4)) (y+d)) (ih (x+(n+4)) (y-d))
      have ht : |(d:ℝ)| ≤ H := by unfold H; exact_mod_cast hd
      have hc := envelope_pair H y d ht b
      rw [Int.cast_add,Int.cast_sub] at h
      unfold L H F at *
      linarith only [h,hc]
    refine (l.block q x y n L finish).trans ?_
    change 4 + F + ((b:ℝ)*(4+F) + envelope H (b+1) y) ≤ ((b+1:ℕ):ℝ)*(4+F) +
      envelope H (b+1) y
    rw [Nat.cast_succ]
    exact le_of_eq (by ring)

/-- The singleton distribution witnesses the deterministic convex envelope.
It does not assert that the policy takes a fixed vertical displacement. -/
theorem Lift.comparison (l : Lift N start seed good) :
    FiniteBlockComparison (total (transition (N.P start)) (N.g start 1) seed) := by
  intro n j _
  let H := (n:ℝ)*107586808
  refine ⟨1,fun _ ↦ 1,fun _ _ ↦ H,fun _ ↦ zero_le_one,by simp,?_,?_⟩
  · intro _ _
    exact (abs_of_nonneg (show 0 ≤ H by unfold H; positivity)).le
  · have h := l.repeat_blocks n (j^2) 0 0
    rw [Int.cast_zero,envelope_repair,zero_add] at h
    have he : value (((j^2:ℕ):ℤ)*(n+4),0) {(0,0)} =
        ∫ w, point (j^2*(n+4)) w ∂law := by
      unfold value point
      simp only [time_singleton,axis_scale,Nat.cast_mul,Nat.cast_add,Nat.cast_ofNat]
      rfl
    rw [he,Nat.cast_pow] at h
    simpa only [Fin.sum_univ_one,one_mul,H] using h

end EdenUpper
end
