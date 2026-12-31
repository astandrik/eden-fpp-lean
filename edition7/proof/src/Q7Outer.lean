import Q7Potential

/-! Conditioning at a fixed end. Only atoms with strictly positive mass
are subject to the support lower bound. No physical move updates the
two outside rows used in the formal sum. -/
noncomputable section
namespace EdenQuad.Phys
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 18000

variable {T L : ℕ} {f : Field} {G : Rule} {I : Two} {E : Row → Two}

theorem act_on_support (w : Weights) (pos : ∀ t ∈ w, 0 ≤ t.1) {φ ψ : Atm → ℝ}
    (test : ∀ t ∈ w, 0 < t.1 → φ (some t.2) ≤ ψ (some t.2)) :
    act w φ ≤ act w ψ := by
  induction w with
  | nil => exact le_rfl
  | cons p w ih =>
    have hp : p.1 * φ (some p.2) ≤ p.1 * ψ (some p.2) := by
      rcases (pos p (List.mem_cons_self ..)).eq_or_lt with z|h
      · rw [← z,zero_mul,zero_mul]
      exact mul_le_mul_of_nonneg_left (test p (List.mem_cons_self ..) h) h.le
    have hw := ih (fun t ht ↦ pos t (List.mem_cons_of_mem _ ht))
      (fun t ht ↦ test t (List.mem_cons_of_mem _ ht))
    simpa only [act,List.map_cons,List.sum_cons] using add_le_add hp hw

theorem ev_supported (growth : Growth G) (sf : SupportFloor G) {i : Row} (hi : i.m ≤ 3)
    (l : List Row) {φ ψ : Atm → ℝ}
    (test : ∀ p : Pt, i.h-2 ≤ p.1 → φ (some p) ≤ ψ (some p)) :
    ev G (i::l) φ ≤ ev G (i::l) ψ := by
  rw [ev,ev]
  refine ev_mono growth _ (fun a ↦ act_on_support _ (growth.positive i a) ?_)
  exact fun t ht pos ↦ test t.2 (sf i hi a t ht pos)

/-- The stopping row need not have mask zero. -/
theorem finish_row (growth : Growth G) (sf : SupportFloor G)
    (h : List Row) (i : Row) (hi : i.m ≤ 3) (mem : i ∈ h) : (i.h : ℝ) ≤ price G h := by
  induction h with
  | nil => contradiction
  | cons j l ih =>
    rcases List.mem_cons.mp mem with rfl|inside
    · have emin := ev_supported growth sf hi l (φ:=fun _ ↦ (i.h:ℝ)-2) (ψ:=ht)
        (by intro p hp; change (i.h:ℝ)-2 ≤ (p.1:ℝ); exact_mod_cast hp)
      rw [ev_const growth] at emin
      unfold price
      linarith only [emin]
    · have ne : l ≠ [] := by intro he; subst l; contradiction
      have rise := ev_nonempty growth l ne (f := ht)
        (g := fun a ↦ act (G j a) ht) (growth.rises j)
      exact (ih inside).trans (add_le_add_left rise 2)

theorem exterior_gain (growth : Growth G) (sf : SupportFloor G) (glue : Glue G I)
    (edges : OuterLaw G E) {i : Row} (hi : Fit L i) (l : List Row) (k : Row) :
    0 ≤ both G [] (i::l) (inc G I exterior k) := by
  change 0 ≤ ev G (i::l) (inc G I exterior k none)
  rw [← ev_zero G (i::l)]
  refine ev_supported growth sf hi.2.2.1 l ?_
  intro p hp
  change 0 ≤ act (G k (some p)) (I none) - act (G exterior (some p)) (I none)
  rw [show I none = ht from funext glue.blank,edges.mean p (by have := hi.1; omega)]
  exact sub_nonneg.mpr (growth.rises k p)

theorem exterior_zero (growth : Growth G) (sf : SupportFloor G)
    (edges : OuterLaw G E) {i : Row} (hi : Fit L i) (l : List Row) :
    both G (i::l) [] (E exterior) = 0 := by
  change ev G (i::l) (fun a ↦ E exterior a none) = 0
  rw [← ev_zero G (i::l)]
  have h (p : Pt) (hp : i.h-2 ≤ p.1) : E exterior (some p) none = 0 :=
    edges.zero p (by have := hi.1; omega)
  exact le_antisymm (ev_supported growth sf hi.2.2.1 l (fun p hp ↦ (h p hp).le))
    (ev_supported growth sf hi.2.2.1 l (fun p hp ↦ (h p hp).ge))

theorem at_left (ok : Valid T L f) : f (pos (T+1) 0) = exterior :=
  ok.fixed _ (by unfold pos inside; omega)

theorem at_right (ok : Valid T L f) : f (pos (T+1) (2*(T+1))) = exterior :=
  ok.fixed _ (by unfold pos inside; omega)

theorem first_inside (ok : Valid T L f) :
    Fit L (f (pos (T+1) 1)) := ok.fit _ (by unfold pos inside; omega)

theorem last_inside (ok : Valid T L f) :
    Fit L (f (pos (T+1) (2*T+1))) := ok.fit _ (by unfold pos inside; omega)

theorem west_rev (T : ℕ) (f : Field) :
    (west (T+1) f (2*(T+1))).reverse =
      f (pos (T+1) (2*T+1)) :: (west (T+1) f (2*T+1)).reverse := by
  rw [show 2*(T+1)=2*T+1+1 by omega,west_succ,List.reverse_append,
    List.reverse_singleton,List.singleton_append]

theorem zero_ends (growth : Growth G) (sf : SupportFloor G) (edges : OuterLaw G E)
    (ok : Valid T L f) :
    leftEdge G E (T+1) f (2*(T+1)) = 0 ∧ rightEdge G E (T+1) f 0 = 0 := by
  constructor
  · rw [leftEdge,rest,Nat.sub_self,seg_nil,west_rev,at_right ok]
    exact exterior_zero growth sf edges (last_inside ok) _
  · rw [rightEdge,at_left ok,rest_cons f (show 0+1 ≤ 2*(T+1) by omega)]
    exact exterior_zero growth sf edges (first_inside ok) _

theorem outer_nonneg (growth : Growth G) (sf : SupportFloor G) (glue : Glue G I)
    (edges : OuterLaw G E) (ok : Valid T L f)
    (y : ℤ) (inn : inside (T+1) y) (out : ¬ inside T y) (k : Row) :
    0 ≤ increment (potential G (T+1)) f y k := by
  have h : y = pos (T+1) 0 ∨ y = pos (T+1) (2*(T+1)) := by
    unfold pos
    unfold inside at inn out
    omega
  rcases h with e|e
  · rw [e,gain_at glue f (Nat.zero_le _),at_left ok,
      rest_cons f (show 0+1 ≤ 2*(T+1) by omega)]
    exact exterior_gain growth sf glue edges (first_inside ok) _ k
  · rw [e,gain_at glue f le_rfl,at_right ok,inc_swap glue,rest,Nat.sub_self,seg_nil,west_rev]
    exact exterior_gain growth sf glue edges (last_inside ok) _ k

end EdenQuad.Phys
#print axioms EdenQuad.Phys.finish_row
#print axioms EdenQuad.Phys.outer_nonneg
#print axioms EdenQuad.Phys.zero_ends
