import U7Strip

noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 2200000
namespace Marked1329.WestGate
open Signed1329

variable {L R rs : List Row} {r t : Row} {y z : ℤ} {A B C E : Lags}

/-- Each component in the four-row window has an exit. The two
neighbour rows and their outer neighbours may be absent. -/
theorem window_of_slices (hg : Grounded y rs)
    (l₂ : atY y rs (z-2) = L[1]?) (l₁ : atY y rs (z-1) = L[0]?)
    (lc : atY y rs z = some r) (rc : atY y rs (z+1) = some t)
    (r₁ : atY y rs (z+2) = R[0]?) (r₂ : atY y rs (z+3) = R[1]?) :
    Fits r t L R := by
  intro A B C E hl hr lr rl
  obtain ⟨ha,hb,ab,ba,bo⟩ := hl
  obtain ⟨hc,he,ce,ec,eo⟩ := hr
  rw [←lc] at ha ba rl
  rw [←rc] at hc ec lr
  rw [←l₁] at hb ab
  rw [←r₁] at he ce
  rw [←l₂] at bo
  rw [←r₂] at eo
  let DarkSet := shade z A B C E
  have present (p : Point) (h : DarkSet p) : p ∈ sites y rs ∧ p ∉ rays y rs := by
    rcases h with ⟨h,a⟩|⟨h,b⟩|⟨h,c⟩|⟨h,e⟩
    · exact shade_site ha h a
    · exact shade_site hb h b
    · exact shade_site hc h c
    · exact shade_site he h e
  have nbr {p q : Point} (hp : p ∈ full y rs) (hn : near4 p q) (hq : DarkSet q) :
      DarkSet p := by
    have a : p.2 = z → A p.1 → DarkSet p := fun h m ↦ .inl ⟨h,m⟩
    have b : p.2 = z-1 → B p.1 → DarkSet p := fun h m ↦ .inr (.inl ⟨h,m⟩)
    have c : p.2 = z+1 → C p.1 → DarkSet p := fun h m ↦ .inr (.inr (.inl ⟨h,m⟩))
    have e : p.2 = z+2 → E p.1 → DarkSet p := fun h m ↦ .inr (.inr (.inr ⟨h,m⟩))
    rcases hq with ⟨h,m⟩|⟨h,m⟩|⟨h,m⟩|⟨h,m⟩
    · exact shade_one ha lr ab c b a h m hp hn
    · have up : Across B (atY y rs (z-1+1)) A := by rwa [sub_add_cancel]
      have down : Across B (atY y rs (z-1-1)) (fun _ ↦ False) := by
        rw [show z-1-1=z-2 by omega]
        exact bo.forbid _
      exact shade_one hb up down (fun _ ↦ a (by omega)) (fun _ v ↦ v.elim) b h m hp hn
    · have up : Across C (atY y rs (z+1+1)) E := by rwa [show z+1+1=z+2 by omega]
      have down : Across C (atY y rs (z+1-1)) A := by rwa [show z+1-1=z by omega]
      exact shade_one hc up down (fun _ ↦ e (by omega)) (fun _ ↦ a (by omega)) c h m hp hn
    · have up : Across E (atY y rs (z+2+1)) (fun _ ↦ False) := by
        rw [show z+2+1=z+3 by omega]
        exact eo.forbid _
      have down : Across E (atY y rs (z+2-1)) C := by rwa [show z+2-1=z+1 by omega]
      exact shade_one he up down (fun _ v ↦ v.elim) (fun _ ↦ c (by omega)) e h m hp hn
  have absent (p : Point) : ¬DarkSet p := by
    intro h
    exact hg (fun p ↦ ¬ DarkSet p)
      (fun a ha da ↦ (present a da).2 ha)
      (fun _ hp np _ _ hn dq ↦ np (nbr hp hn dq)) p (present p h).1 h
  intro x
  exact ⟨fun h ↦ absent (x,z) (.inl ⟨rfl,h⟩), fun h ↦ absent (x,z-1) (.inr (.inl ⟨rfl,h⟩)),
    fun h ↦ absent (x,z+1) (.inr (.inr (.inl ⟨rfl,h⟩))),
    fun h ↦ absent (x,z+2) (.inr (.inr (.inr ⟨rfl,h⟩)))⟩

theorem window (hg : Grounded y (L.reverse ++ r::t::R)) : Fits r t L R := by
  apply window_of_slices (z := y+L.length) hg
  · simpa only [Nat.cast_one,show y + (L.length:ℤ) - 1 - 1 = y + L.length - 2 by omega]
      using lookup_toLeft L (r::t::R) y 1
  · simpa only [Nat.cast_zero,sub_zero] using lookup_toLeft L (r::t::R) y 0
  · simpa using lookup_toRight L (r::t::R) y 0
  · simpa using lookup_toRight L (r::t::R) y 1
  · simpa using lookup_toRight L (r::t::R) y 2
  · simpa using lookup_toRight L (r::t::R) y 3

#print axioms window
end Marked1329.WestGate
