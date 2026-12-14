import CapLocal

/-! Any nonempty finite chart can start from the line of five sites.
Each required cyclic row has a vertical representative within twelve moves.
At the other end any occupied label is within four horizontal moves of the front. -/
namespace EdenCap
open EdenUpper OAI.PlanarFPP Set
noncomputable section
set_option maxHeartbeats 1500000

theorem climb {G : Set Vertex → ℝ} (hg : obeys G) {B : Set Vertex}
    (x y : ℤ) (hb : (x,y) ∈ B) (t : ℕ) :
    G B ≤ t + G (insert (x,y+t) B) := by
  induction t with
  | zero => simp [hb]
  | succ t ih =>
    let a : Move := ⟨(x,y+t),.north⟩
    have step : G (insert (x,y+(t:ℤ)) B) ≤ 1 + G (insert (x,y+(t+1:ℕ)) B) := by
      refine one_move hg a (Set.mem_insert _ _) (insert_nonempty ..) ?_
      have eq : a.dst = (x,y+(t+1:ℕ)) := by simp [a,Move.dst,Step.delta,add_assoc]
      rw [eq]
      exact insert_subset_insert (Set.subset_insert ..)
    rw [Nat.cast_succ]
    linarith only [step,ih]

theorem initial {G : Set Vertex → ℝ} (hg : obeys G) (x y : ℤ) (s : Finset Label) :
    ∃ B, row x y 4 ⊆ B ∧ Holds s (x+4) B ⟨y,false⟩ ∧ within y 12 B ∧
      G (row x y 4) ≤ 12 * (s.card:ℝ) + G B := by
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨row x y 4, Set.Subset.rfl, ?_, ?_, by simp⟩
    · simp [Holds]
    · intro v hv
      simp [hv.2.2]
  | @insert c s hcs ih =>
    obtain ⟨B,hB,rep,hr,he⟩ := ih
    let u : ℤ := x + 4 - c.1.val
    let d := c.2.val
    let v : Vertex := (u,y+d)
    have hd : d ≤ 12 := Nat.le_of_lt_succ (ZMod.val_lt _)
    have hu : (u,y) ∈ B := by
      apply hB
      have := c.1.isLt
      simp only [row,mem_ofPred_eq,Nat.cast_ofNat,u,and_true]
      omega
    refine ⟨insert v B, hB.trans (Set.subset_insert ..), ?_, ?_, ?_⟩
    · intro b hb
      rcases Finset.mem_insert.mp hb with rfl | hs
      · exact ⟨v, Set.mem_insert _ _,
          by simp [located, v, u, d, addr, Frame.act, sub_eq_add_neg]⟩
      · obtain ⟨w,hw,hv⟩ := rep _ hs
        exact ⟨w, Set.mem_insert_of_mem _ hw, hv⟩
    · intro w hw
      rcases hw with rfl | h
      · simp only [v, abs_le, Nat.cast_ofNat]
        omega
      · exact hr _ h
    · have h := climb hg u y hu d
      change G B ≤ d + G (insert v B) at h
      rw [Finset.card_insert_of_notMem hcs,Nat.cast_succ]
      linarith only [he,h,show (d:ℝ) ≤ 12 by exact_mod_cast hd]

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
end EdenCap
