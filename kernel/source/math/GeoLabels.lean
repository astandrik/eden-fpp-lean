import GeoBits

/-! Interpretation of bit masks, source codes, leaders and the flat seed. -/
open EdenUpper OAI.PlanarFPP
namespace EdenBits

lemma mem_sites (s : ℕ) (b : Label) :
    b ∈ sites s ↔ ∃ i < 39, s.testBit i = true ∧ label i = b := by
  simp only [sites,Finset.mem_image,Finset.mem_filter,Finset.mem_range]
  exact ⟨fun ⟨i,⟨hi,hb⟩,he⟩ ↦ ⟨i,hi,hb,he⟩,fun ⟨i,hi,hb,he⟩ ↦ ⟨i,⟨hi,hb⟩,he⟩⟩

lemma source_ok (s a : ℕ) (ha : a < 156) (h : present s a = true) :
    (slot a).site ∈ sites s := by
  refine (mem_sites _ _).mpr ⟨a/4,by omega,?_,rfl⟩
  rw [Nat.testBit_eq_decide_div_mod_eq]
  simpa only [present,Nat.shiftRight_eq_div_pow,beq_iff_eq,decide_eq_true_eq] using h

lemma leader_ok (s : ℕ) (h : leader s = true) : ∃ b ∈ sites s, b.1 = 0 := by
  have hn : s % 2^13 ≠ 0 := by simpa [leader] using h
  by_contra bad
  apply hn
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_mod_two_pow]
  by_cases hi : i < 13
  · have off : s.testBit i = false := by
      by_contra! on
      have hm := (mem_sites s (label i)).mpr ⟨i,by omega,by simpa using on,rfl⟩
      exact bad ⟨label i,hm,Fin.ext (by simp [label,Nat.div_eq_of_lt hi])⟩
    simp [off]
  · simp [hi]

lemma flat_ok (s : ℕ) (h : flat s = true) : ∀ b ∈ sites s, b.2 = 0 := by
  intro b hb
  obtain ⟨i,_,hi,rfl⟩ := (mem_sites s b).mp hb
  have eq : (s &&& 67117057) = s := by simpa [flat] using h
  have e := congrArg (fun n : ℕ ↦ n.testBit i) eq
  have shape : (67117057:ℕ) = (2^0 ||| 2^13 ||| 2^26) := by decide
  simp only [shape,Nat.testBit_and,hi,Bool.true_and,Nat.testBit_or,Nat.testBit_two_pow,
    Bool.or_eq_true,decide_eq_true_eq] at e
  have hi' : i % 13 = 0 := by omega
  simp [label,hi']

def dirCode : Step → ℕ
  | .east => 0
  | .west => 1
  | .north => 2
  | .south => 3

lemma dirCode_dir (a : ℕ) : dirCode (direction (a%4)) = a%4 := by
  have h : a%4 < 4 := Nat.mod_lt _ (by decide)
  generalize a%4 = z at *
  interval_cases z <;> rfl

lemma slot_inj {a b : ℕ} (ha : a < 156) (hb : b < 156) (h : slot a = slot b) : a = b := by
  have x := congrArg (fun z : Slot ↦ z.site.1.val) h
  have y := congrArg (fun z : Slot ↦ z.site.2.val) h
  have d := congrArg (fun z : Slot ↦ dirCode z.dir) h
  simp only [slot,label,ZMod.val_natCast,Nat.mod_mod,dirCode_dir] at x y d
  omega

end EdenBits
