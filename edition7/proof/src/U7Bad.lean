import U7Window

/-! Translation between a closed component in lags and a closed component
in the physical strip. Only the forward implication is needed. -/
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 1800000
namespace Marked1329.WestGate
open Signed1329
variable {r t s : Row} {L R : List Row} {A B C E : Lags} {h g x : ℤ} {u w : ℕ}

def pos (h : ℤ) (A : Lags) : Lags := fun x ↦ A (h-x)

theorem toDark (a : NoExit.row r.u A) : Dark (some r) (pos r.h A) := by
  intro x hx
  obtain ⟨lo,hi,occ,pr,nx⟩ := a (r.h-x) hx
  refine ⟨r,rfl, by omega,occ,?_⟩
  intro z hz hc
  rw [abs_eq_max_neg] at hz
  rcases has_some.mp hc with h|h
  · omega
  unfold pos
  rcases (show r.h-z = r.h-x-1 ∨ r.h-z = r.h-x+1 by omega) with he|he
  · rw [he] at h ⊢; exact pr h
  rw [he] at h ⊢; exact nx h

theorem toAcross (link : NoExit.link (t.h-h) t.u A B) :
    Across (pos h A) (some t) (pos t.h B) := by
  intro x hx hs
  obtain ⟨lo,oc⟩ := link (h-x) hx
  rw [show h-x+(t.h-h)=t.h-x by omega] at lo oc
  exact oc ((has_some.mp hs).resolve_left (by omega))

theorem dense_empty (a : NoExit.row 0 A) (k : ℤ) : ¬ A k := by
  have last (h : A 2) : False :=
    (by have := (a 3 ((a 2 h).2.2.2.2 (by decide))).2.1; omega)
  have mid (h : A 1) : False := last ((a 1 h).2.2.2.2 (by decide))
  have fst (h : A 0) : False := mid ((a 0 h).2.2.2.2 (by decide))
  intro h
  obtain ⟨l,u,_⟩ := a k h
  rcases (show k = 0 ∨ k = 1 ∨ k = 2 by omega) with rfl|rfl|rfl
  · exact fst h
  · exact mid h
  exact last h

theorem dense_no_dark (hu : r.u = 0) (a : Dark (some r) A) (x : ℤ) : ¬ A x := by
  have h : NoExit.row 0 (pos r.h A) := by
    intro k hk
    have hk' : A (r.h-k) := hk
    obtain ⟨_,e,lo,ha,grow⟩ := a _ hk'
    cases e
    rw [sub_sub_cancel] at ha
    have h0 := (occ_range ha).1
    have lt : k < 3 := by
      by_contra hbad
      have eq : k = 3 := by omega
      obtain ⟨_,he,hh,_⟩ := a (r.h-4) (grow _ (by rw [abs_eq_max_neg];omega)
        (has_some.mpr (.inl le_rfl)))
      cases he; omega
    rw [←hu]
    refine ⟨h0,lt,ha,fun he ↦ grow _ ?_ ?_, fun he ↦ grow _ ?_ ?_⟩
    all_goals first | (rw [abs_eq_max_neg]; omega) | (apply has_some.mpr; right; rwa [sub_sub_cancel])
  intro ha
  exact dense_empty h (r.h-x) (by change A _; rwa [sub_sub_cancel])

theorem dense_has (hu : r.u = 0) {x : ℤ} (hh : x ≤ r.h) : has (some r) x := by
  apply has_some.mpr
  by_cases h : x ≤ r.h-4
  · exact Or.inl h
  right
  rw [hu]
  rcases (show r.h-x = 0 ∨ r.h-x = 1 ∨ r.h-x = 2 ∨ r.h-x = 3 by omega) with h|h|h|h <;>
    rw [h] <;> decide

/-- The physical test imposed by the current central row and its neighbour. -/
def OK (r : Row) (L : List Row) (w : ℕ) (h x : ℤ) : Prop :=
  ∀ A B, NoExit.side r.u w h x A B → Half r L (pos r.h A) (pos (r.h+h) B)

theorem actual (r s : Row) (L : List Row)
    (far : ∀ B, NoExit.row s.u B → (∀ k, B k → -k > x+3) →
      ∀ k, B k → ∀ q, L[0]? = some q → q.h < s.h-k) :
    OK r (s::L) s.u (s.h-r.h) x := by
  intro A B h
  rw [show r.h+(s.h-r.h) = s.h by omega]
  obtain ⟨a,b,ab,ba,hx⟩ := h
  rw [show -(s.h-r.h)=r.h-s.h by omega] at ba
  refine ⟨toDark a,toDark b,toAcross ab,toAcross ba,?_⟩
  intro i hi q eq
  have := far B b hx (s.h-i) hi q eq
  omega

end Marked1329.WestGate
