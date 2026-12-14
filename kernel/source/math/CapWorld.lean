import CapPacked
import WordPages

/-! Exact coverage of the unpadded source table. No assumption about the unused
lanes in the final 2048-word block is required. -/
namespace EdenCap
open WideGeo (item)
open EdenWorld (word block)
open OAI.PlanarFPP

def wordSet : Set ℕ := {w | ∃ n < 13448351, word n = w}

theorem finite_wordSet : wordSet.Finite := by
  apply (Set.finite_range (fun n : Fin 13448351 ↦ word n.val)).subset
  rintro _ ⟨i,hi,rfl⟩
  exact ⟨⟨i,hi⟩,rfl⟩

theorem member {n : ℕ} (h : n < 13448351) : word n ∈ wordSet := ⟨n,h,rfl⟩

/-- This arithmetical statement is independent of the concrete packed data. -/
theorem page_item (page : ℕ → ℕ) {j i : ℕ} (hi : i < 2048) :
    item (slice (page (j/32)) (2048*(j%32)) 2048) i =
    item (page ((j*2048+i)/65536)) ((j*2048+i)%65536) := by
  rw [slice_item _ _ hi,
    show (j*2048+i)/65536 = j/32 by omega,
    show (j*2048+i)%65536 = 2048*(j%32)+i by omega]

theorem slice_offset (x n j : ℕ) :
    (x >>> (640*n*j)) % 2^(640*n) = slice x (n*j) n := by
  rw [slice, Nat.mul_assoc]

set_option exponentiation.threshold 1310720 in
theorem block_slice (j : ℕ) :
    block j = slice (EdenWorld.page (j/32)) (2048*(j%32)) 2048 :=
  slice_offset (EdenWorld.page (j/32)) 2048 (j%32)

theorem block_item (j : ℕ) {i : ℕ} (hi : i < 2048) :
    item (block j) i = word (j*2048+i) := by
  rw [block_slice]
  exact page_item _ hi

theorem block_member (j : ℕ) {i : ℕ} (hi : i < 2048) (h : j*2048+i < 13448351) :
    item (block j) i ∈ wordSet :=
  ⟨j*2048+i,h,(block_item j hi).symm⟩

def BlockOK (j : ℕ) : Prop :=
  ∀ i < 2048, j*2048+i < 13448351 → WordOK wordSet (item (block j) i)

theorem block_of_series {j : ℕ} (h : Series wordSet 2048 (block j)) : BlockOK j :=
  fun i hi _ ↦ h i hi

theorem upper_of_world
    (h : ∀ j < 6567, ∀ i < 2048, j*2048+i < 13448351 →
      WordOK wordSet (item (block j) i)) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 := by
  apply upper_of_words wordSet finite_wordSet ⟨word 0, member (by decide)⟩
  rintro _ ⟨n,hn,rfl⟩
  have eq : n / 2048 * 2048 + n % 2048 = n := by
    rw [Nat.mul_comm, Nat.div_add_mod]
  have hi := Nat.mod_lt n (by decide : 0 < 2048)
  have st := h (n/2048) (by omega) _ hi (by omega)
  rwa [block_item _ hi, eq] at st

/-- Combine arbitrary adjacent proofs over ranges of source blocks. -/
def Region (lo hi : ℕ) : Prop := ∀ j, lo ≤ j → j < hi → BlockOK j

theorem Region.one {j : ℕ} (h : BlockOK j) : Region j (j+1) := by
  intro i hi hl
  rwa [show i = j by omega]

theorem Region.join {lo mid hi : ℕ} (left : Region lo mid) (right : Region mid hi) :
    Region lo hi := by
  intro j hj hu
  rcases Nat.lt_or_ge j mid with h | h
  · exact left j hj h
  · exact right j h hu

theorem Region.upper (h : Region 0 6567) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 :=
  upper_of_world (fun j hj ↦ h j (Nat.zero_le _) hj)

/-- The last group uses exactly the first 1183 words. -/
theorem last_block (h : Series wordSet 1183 (block 6566)) : BlockOK 6566 := by
  intro i _ hi
  exact h i (by omega)

end EdenCap
