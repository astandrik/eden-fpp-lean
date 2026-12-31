import U7Lookup

/-! Local predicates on absolute horizontal coordinates. The marked
sets are arbitrary predicates, with no assumption about a search algorithm. -/
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 1000000
namespace Marked1329
open Signed1329
namespace WestGate

def Dark (r : Option Row) (P : Lags) : Prop :=
  ∀ x, P x → ∃ t, r = some t ∧ t.h-4 < x ∧
    Arithmetic1329.occupied t.u (t.h-x) = true ∧
    ∀ x', |x'-x| = 1 → has r x' → P x'

def Across (P : Lags) (s : Option Row) (Q : Lags) : Prop :=
  ∀ x, P x → has s x → Q x

def ExitBlocked (P : Lags) (s : Option Row) : Prop :=
  ∀ x, P x → ∀ q, s = some q → q.h < x

structure Half (r : Row) (L : List Row) (P Q : Lags) : Prop where
  main : Dark (some r) P
  next : Dark L[0]? Q
  outer : Across P L[0]? Q
  inner : Across Q (some r) P
  far : ExitBlocked Q L[1]?

def Fits (r t : Row) (L R : List Row) : Prop :=
  ∀ A B C E, Half r L A B → Half t R C E →
    Across A (some t) C → Across C (some r) A →
    ∀ x, ¬ A x ∧ ¬ B x ∧ ¬ C x ∧ ¬ E x

variable {L R rs : List Row} {r t : Row} {y z : ℤ} {P Q : Lags}

theorem Fits.swap (h : Fits r t L R) : Fits t r R L := by
  intro A B C E l q a b k
  obtain ⟨nc,ne,na,nb⟩ := h C E A B q l b a k
  exact ⟨na,nb,nc,ne⟩

def shade (z : ℤ) (A B C E : Lags) (p : Point) : Prop :=
  (p.2 = z ∧ A p.1) ∨ (p.2 = z-1 ∧ B p.1) ∨
    (p.2 = z+1 ∧ C p.1) ∨ (p.2 = z+2 ∧ E p.1)

theorem ExitBlocked.forbid {s : Option Row} (e : ExitBlocked P s) (Q : Lags) :
    Across P s Q := by
  rintro x hp ⟨t,ht,he⟩
  exact False.elim ((e x hp t ht).not_ge (has_height (has_some.mpr he)))

theorem near_cases {p q : Point} (h : near4 p q) :
    (p.2 = q.2 ∧ |p.1-q.1| = 1) ∨
    (p.1 = q.1 ∧ p.2 = q.2-1) ∨ (p.1 = q.1 ∧ p.2 = q.2+1) := by
  rw [near4,abs_sub_comm q.1,abs_sub_comm q.2,abs_eq_max_neg,abs_eq_max_neg] at h
  rw [abs_eq_max_neg]
  omega

/-- A single dark row, with two vertical transfer implications. -/
theorem shade_one {p q : Point} {B : Point → Prop} {D F : Lags}
    (main : Dark (atY y rs z) P) (above : Across P (atY y rs (z+1)) D)
    (below : Across P (atY y rs (z-1)) F)
    (d : p.2 = z+1 → D p.1 → B p) (f : p.2 = z-1 → F p.1 → B p)
    (a : p.2 = z → P p.1 → B p)
    (hq : q.2 = z) (qx : P q.1) (hp : p ∈ full y rs) (hn : near4 p q) : B p := by
  rw [full_lookup] at hp
  rcases near_cases hn with ⟨hy,hx⟩|⟨hx,hy⟩|⟨hx,hy⟩
  · obtain ⟨_,_,_,_,h⟩ := main _ qx
    rw [hy,hq] at hp
    exact a (by omega) (h _ hx hp)
  · rw [hy,hq] at hp
    exact f (by omega) (below _ (hx.symm ▸ qx) hp)
  · rw [hy,hq] at hp
    exact d (by omega) (above _ (hx.symm ▸ qx) hp)

theorem shade_site {p : Point} (main : Dark (atY y rs z) P)
    (hp : p.2 = z) (px : P p.1) :
    p ∈ sites y rs ∧ p ∉ rays y rs := by
  obtain ⟨a,ha,hx,hs,_⟩ := main _ px
  rw [singleton_lookup,ray_lookup,hp,ha]
  exact ⟨⟨_,rfl,hs⟩,fun ⟨_,h,g⟩ ↦ by cases h;omega⟩

end WestGate
end Marked1329
