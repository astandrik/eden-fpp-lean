import StripBits
import StripAssumptions

/-! Physical realization of the two-row automaton. In an advance the
old front becomes the rear, and the newly reached site is the only new
front site. Either sign of the desired vertical displacement is allowed. -/
noncomputable section
namespace EdenStrip
open OAI.PlanarFPP EdenUpper Set
set_option maxHeartbeats 3200000
set_option maxRecDepth 8192

variable {n : ℕ} {p q : Slot} {k y σ : ℤ}

def cell (k y σ : ℤ) (r : ℕ) : Vertex :=
  (k + (r%7:ℕ), y + ((r/7:ℕ):ℤ)*σ - σ)

def occupied (k y σ : ℤ) (n : ℕ) : Set Vertex :=
  {u | ∃ r : ℕ, r < 14 ∧ n.testBit r = true ∧ cell k y σ r = u}

def direction (σ : ℤ) (p : Slot) : Step :=
  if p.1 + 1 = p.2 then .east
  else if p.2 + 1 = p.1 then .west
  else if p.1 + 7 = p.2 then (if σ = 1 then .north else .south)
  else if σ = 1 then .south else .north

def move (k y σ : ℤ) (p : Slot) : Move :=
  ⟨cell k y σ p.1, direction σ p⟩

def nextSet (k y σ : ℤ) (n : ℕ) (p : Slot) : Set Vertex :=
  occupied k (if p.2 < 14 then y else y+σ) σ (child n p)

theorem position_inside (k y σ : ℤ) (r : ℕ) : inside k (cell k y σ r) := by
  simp only [inside,cell]
  omega

theorem position_injective (k y : ℤ) (hs : σ = 1 ∨ σ = -1) :
    Function.Injective (cell k y σ) := by
  intro r t e
  rcases hs with rfl|rfl <;> simp [cell,Prod.ext_iff] at e <;> omega

theorem front (k y σ : ℤ) {r : ℕ} (a : 7 ≤ r) (b : r < 14) :
    cell k y σ r = (k + (r%7:ℕ),y) := by
  have eq : r/7 = 1 := by omega
  simp [cell,eq]

theorem translate (k y σ : ℤ) (r : ℕ) :
    cell k (y+σ) σ r = cell k y σ (7+r) := by
  have e : (7+r)%7 = r%7 := by omega
  have f : (7+r)/7 = 1+r/7 := by omega
  simp only [cell,e,f,Nat.cast_add,Nat.cast_one,Prod.mk.injEq,true_and]
  ring

theorem origin_moves : ∀ s : Fin 14, ∀ t : Fin 21, ∀ b : Bool, Legal (s.val,t.val) →
    (move 0 0 (if b then 1 else -1) (s.val,t.val)).dst =
      cell 0 0 (if b then 1 else -1) t.val := by
  decide +kernel

theorem translate_origin (k y σ : ℤ) (r : ℕ) :
    cell k y σ r = (k,y) + cell 0 0 σ r := by
  simp [cell,Prod.ext_iff]
  ring

theorem move_dst (k y : ℤ) (hs : σ = 1 ∨ σ = -1) (legal : Legal p) :
    (move k y σ p).dst = cell k y σ p.2 := by
  have base : (move 0 0 σ p).dst = cell 0 0 σ p.2 := by
    rcases hs with rfl|rfl
    · exact origin_moves ⟨p.1,legal.1⟩ ⟨p.2,legal.2.1⟩ true legal
    · exact origin_moves ⟨p.1,legal.1⟩ ⟨p.2,legal.2.1⟩ false legal
  change cell k y σ p.1 + (direction σ p).delta = cell k y σ p.2
  rw [translate_origin k y,translate_origin k y,add_assoc]
  exact congrArg ((k,y) + ·) base

theorem source_mem (k y σ : ℤ) (h : p ∈ active n) :
    (move k y σ p).src ∈ occupied k y σ n :=
  ⟨p.1,(move_source h).2,(move_source h).1,rfl⟩

theorem different_moves (k y : ℤ) (hs : σ = 1 ∨ σ = -1) (n : ℕ) :
    Set.InjOn (move k y σ) (↑(active n)) := by
  intro p hp q hq e
  have start : cell k y σ p.1 = cell k y σ q.1 := congrArg Move.src e
  have finish := congrArg Move.dst e
  rw [move_dst k y hs (member hp).1,move_dst k y hs (member hq).1] at finish
  exact Prod.ext (position_injective k y hs start) (position_injective k y hs finish)

theorem at_front (k y σ : ℤ) (lo : 128 ≤ n) (hn : n < 16384) :
    ∃ x : ℕ, x ≤ 6 ∧ (k+(x:ℤ),y) ∈ occupied k y σ n := by
  obtain ⟨r,a,b,h⟩ := front_exists lo hn
  exact ⟨r%7,by omega,r,b,h,front k y σ a b⟩

theorem next_nonempty (k y σ : ℤ) (lo : 128 ≤ n) (hn : n < 16384) (h : p ∈ active n) :
    (nextSet k y σ n p).Nonempty := by
  obtain ⟨l,u⟩ := child_bounds h lo hn
  obtain ⟨x,_,mem⟩ := at_front k (if p.2 < 14 then y else y+σ) σ l u
  exact ⟨_,mem⟩

theorem next_keep (k y : ℤ) (hs : σ = 1 ∨ σ = -1) (hn : n < 16384) (h : p ∈ active n) :
    nextSet k y σ n p ⊆ insert (move k y σ p).dst (occupied k y σ n) := by
  rw [move_dst k y hs (member h).1]
  unfold nextSet
  by_cases hi : p.2 < 14
  · rw [if_pos hi]
    rintro u ⟨r,hr,hb,rfl⟩
    rcases (internal_read h hi r).mp hb with e|e
    · exact Or.inl (congrArg (cell k y σ) e.symm)
    · exact Or.inr ⟨r,hr,e,rfl⟩
  · rw [if_neg hi]
    rintro u ⟨r,hr,hb,rfl⟩
    rw [translate]
    rcases (jump_read hn (Nat.not_lt.mp hi) r).mp hb with e|e
    · exact Or.inl (congrArg (cell k y σ) (by omega))
    · have hbit := Nat.ge_two_pow_of_testBit e
      have low : 7+r < 14 := by
        by_contra bad
        have : 2^14 ≤ 2^(7+r) := Nat.pow_le_pow_right (by decide) (by omega)
        omega
      exact Or.inr ⟨7+r,low,e,rfl⟩

theorem start_set (k y σ : ℤ) : occupied k y σ 128 = {(k,y)} := by
  ext u
  constructor
  · rintro ⟨r,hr,hb,rfl⟩
    have e : (7:ℕ) = r := of_decide_eq_true (by rwa [← Nat.testBit_two_pow])
    subst r
    simp [cell]
  · rintro rfl
    exact ⟨7,by decide,by decide,by simp [cell]⟩

end EdenStrip
end

#print axioms EdenStrip.different_moves
#print axioms EdenStrip.next_keep
#print axioms EdenStrip.start_set
