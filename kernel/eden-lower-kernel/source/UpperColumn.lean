import UpperLift

/-! Composition along the two levels of the strategy. Rank decreases inside a
column. Each advance moves to a new start label exactly one column farther. -/
open Set OAI.PlanarFPP EdenInternal EdenCesaro
noncomputable section
namespace EdenUpper
variable {σ S : Type} [Fintype σ] [Fintype S] [DecidableEq σ] [DecidableEq S]
  {N : Network σ S} {start : S → σ} {seed : S} {good : ℤ → σ → Set Vertex → Prop}
  {G : Set Vertex → ℝ}

theorem Lift.column (l : Lift N start seed good) (hg : obeys G)
    (x y : ℤ) (cap : ℕ) (g : S → ℝ) (L : ℝ)
    (end_bound : ∀ s C, good (x+1) (start s) C → within y cap C → G C ≤ g s + L)
    (i : σ) (B : Set Vertex) (k : ℕ) (h : good x i B) (w : within y k B)
    (budget : k + N.rank i + 1 ≤ cap) :
    G B ≤ N.H 1 g i + L := by
  induction i using (measure N.rank).wf.induction generalizing B k with
  | h i ih =>
    obtain ⟨m,a,C,tag,src,inj,keep,c,child⟩ := l.step x i B h
    have nonempty (e : Fin m) : (C e).Nonempty := by
      have hh := child e
      cases he : tag e with
      | inl j =>
        rw [he] at hh
        obtain ⟨v,hv,_⟩ := l.leader x j (C e) hh
        exact ⟨v,hv⟩
      | inr s =>
        rw [he] at hh
        obtain ⟨v,hv,_⟩ := l.leader (x+1) (start s) (C e) hh
        exact ⟨v,hv⟩
    have pos : 0 < (m:ℝ) := c.degree.symm ▸ N.d_pos i
    apply le_of_mul_le_mul_left _ pos
    rw [← c.cost]
    refine (hg m B a C src inj nonempty keep).trans (add_le_add_right
      (Finset.sum_le_sum fun e _ ↦ ?_) _)
    have ww := w.next (src e) (keep e)
    have hh := child e
    cases he : tag e with
    | inl j =>
      rw [he] at hh
      have hj := c.earlier e j he
      exact ih j hj (C e) (k+1) hh ww (by omega)
    | inr s =>
      rw [he] at hh
      exact end_bound s (C e) hh (ww.mono (by omega))

theorem Lift.columns (l : Lift N start seed good) (hg : obeys G)
    (y : ℤ) (L : ℝ) (n k : ℕ) (x : ℤ)
    (finish : ∀ s C, good (x+n) (start s) C → within y (k + n*107586808) C → G C ≤ L)
    (s : S) (B : Set Vertex) (h : good x (start s) B) (w : within y k B) :
    G B ≤ total (transition (N.P start)) (N.g start 1) s n + L := by
  induction n generalizing k x s B with
  | zero =>
    simp only [total,Finset.range_zero,Finset.sum_empty,zero_add]
    exact finish s B (by simpa using h) (by simpa using w)
  | succ n ih =>
    rw [total_first]
    refine l.column hg x y (k+107586808) _ L ?_ (start s) B k h w ?_
    · intro t C hc wc
      apply ih (k+107586808) (x+1) _ t C hc wc
      intro r D hd wd
      apply finish r D
      · rwa [show x+((n+1:ℕ):ℤ) = x+1+n by omega]
      · exact wd.mono (by omega)
    · have hrank := l.rank (start s)
      omega

/-- All displacements are bounded simultaneously. This statement imposes no
independence between duration and displacement within a block. -/
theorem Lift.block (l : Lift N start seed good) (q : Vertex) (x y : ℤ) (n : ℕ) (L : ℝ)
    (finish : ∀ d : ℤ, |d| ≤ ((n*107586808:ℕ):ℤ) →
      (value q {(x+(n+4),y+d)} + value q {(x+(n+4),y-d)}) / 2 ≤ L) :
    value q {(x,y)} ≤
      4 + total (transition (N.P start)) (N.g start 1) seed n + L := by
  rw [add_assoc]
  refine (paired_start q x y).trans (add_le_add_right ?_ _)
  have init : within y 0 (row x y 4) := by
    intro v hv
    simp [hv.2.2]
  refine l.columns (paired_obeys q y) y L n 0 (x+4) ?_ seed _ (l.init x y) init
  intro s C hc wc
  obtain ⟨⟨u,v⟩,hv,hx⟩ := l.leader _ _ _ hc
  change u = x + 4 + n at hx
  have hw : |v-y| ≤ ((n*107586808:ℕ):ℤ) := by simpa using wc (u,v) hv
  refine (paired_end q y hv).trans ?_
  have eq := finish (v-y) hw
  rw [show x+((n:ℤ)+4) = u by omega,show y+(v-y) = v by omega,
    show y-(v-y) = y+y-v by omega] at eq
  exact eq

end EdenUpper
end
