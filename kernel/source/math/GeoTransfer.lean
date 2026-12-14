import GeoAddress

/-! A true transfer check certifies inclusion under the declared common frame. -/
open EdenUpper
namespace EdenBits

lemma mask_subset {A B : ℕ} (h : (A &&& B) = A) (i : ℕ) (hi : A.testBit i = true) :
    B.testBit i = true := by
  have e := congrArg (fun z : ℕ ↦ z.testBit i) h
  simpa only [Nat.testBit_and,hi,Bool.true_and] using e

lemma previous_or_new (s a j : ℕ)
    (h : (((s % 549755813888) <<< 13) ||| (1 <<< arrival a)).testBit j = true) :
    address j = (slot a).target ∨ ∃ c ∈ sites s, address j = addr c := by
  rw [Nat.testBit_or,Bool.or_eq_true] at h
  rcases h with old | new
  · rw [Nat.testBit_shiftLeft,show 549755813888 = (2:ℕ)^39 by decide,
      Nat.testBit_mod_two_pow,Bool.and_eq_true,Bool.and_eq_true,decide_eq_true_eq,
      decide_eq_true_eq] at old
    refine .inr ⟨label (j-13),(mem_sites _ _).mpr ⟨j-13,old.2.1,old.2.2,rfl⟩,?_⟩
    have e := old_address (j-13) old.2.1
    rwa [show 13+(j-13) = j by omega] at e
  · rw [show (1:ℕ) <<< arrival a = 2^(arrival a) by simp [Nat.shiftLeft_eq],
      Nat.testBit_two_pow,decide_eq_true_eq] at new
    exact .inl (new ▸ arrival_address a)

theorem transfer_ok (s t d a v : ℕ) (h : transfer s t d a v = true) :
    ∀ b ∈ sites t, rebase (d:ℤ) (frame v) b = (slot a).target ∨
      ∃ c ∈ sites s, rebase (d:ℤ) (frame v) b = addr c := by
  intro b hb
  obtain ⟨i,hi,on,rfl⟩ := (mem_sites t b).mp hb
  have bit : (aligned t v <<< 13).testBit (13+oriented i v) = true := by
    rw [Nat.testBit_shiftLeft]
    simp [aligned_ok t i v hi on]
  unfold transfer at h
  have hm := mask_subset (beq_iff_eq.mp h) _ bit
  rw [Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq] at hm
  rw [← oriented_address i v d hi hm.1]
  exact previous_or_new s a _ hm.2

end EdenBits
