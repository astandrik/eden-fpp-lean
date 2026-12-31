import Q7SepMax
import Q7SNumeric

/-! The two universal height-price tables have the same 23-slot padding as the projections. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open Finset

def band (f : ViewFn) (t : ℕ) : ℤ :=
  encode 256 108 (fun k ↦ f t ((k:ℤ)-54)) <<< (256*23)
def headWords (f : ViewFn) := pack16 26 (band f)
def front (f : ViewFn) (s t : ℕ) :=
  if 23 ≤ s ∧ s < 131 then f t ((s:ℤ)-77) else 0

theorem band_eq (f : ViewFn) (t : ℕ) :
    band f t = ∑ i ∈ range 154, front f i t * radix^i := by
  rw [band,encode_eq,Int.shiftLeft_eq,show 154 = 23+108+23 by decide,
    sum_range_add,sum_range_add]
  have a : (∑ i ∈ range 23, front f i t * radix^i) = 0 :=
    sum_eq_zero fun i hi ↦ by
      rw [front,if_neg (by have := mem_range.mp hi;omega),zero_mul]
  have b : (∑ i ∈ range 23, front f (23+108+i) t * radix^(23+108+i)) = 0 :=
    sum_eq_zero fun i _ ↦ by rw [front,if_neg (by omega),zero_mul]
  rw [a,b,zero_add,add_zero,sum_mul]
  apply sum_congr rfl
  intro k hk
  have h := mem_range.mp hk
  rw [front,if_pos (by omega),show ((23+k:ℕ):ℤ)-77 = (k:ℤ)-54 by omega,
    radix,Nat.add_comm 23 k,pow_add,pow_mul,mul_assoc]

theorem all_words (f : ViewFn) : headWords f = plane 416 (front f) := by
  rw [headWords,pack16_eq,core_spec,plane,Series.grid]
  change (∑ i ∈ range 416, band f i * radix^(154*i)) = _
  apply sum_congr rfl
  intro i _
  rw [band_eq,sum_mul]
  apply sum_congr rfl
  intro k _
  rw [mul_assoc,← pow_add,Nat.add_comm]

theorem head_spec (f : ViewFn) (h : ∀ t z, 0 ≤ f t z ∧ f t z ≤ K) :
    Matches (headWords f) K f := by
  refine ⟨_,all_words f,?_,?_⟩
  · intro s _ t _
    unfold front
    split
    · rw [abs_of_nonneg (h _ _).1]
      exact (h _ _).2
    simpa using Kp.le
  intro t _ z a b
  rw [front,if_pos (by omega),show ((23+(z+54).toNat:ℕ):ℤ)-77=z by omega]

def sliceT (f : ViewFn) (g : ℕ) := core 16 (fun k ↦ band f (16*g+k))

theorem fuse_head (data : List ℕ) (f : ViewFn) (len : data.length=26)
    (h : ∀ i : Fin 26, ((data.getD i.val 0 : ℕ) : ℤ) = sliceT f i.val) :
    (EdenSeven.pack (256*154*16) data : ℤ) = headWords f := by
  have pl (w : ℕ) (ds : List ℕ) :
      (EdenSeven.pack w ds:ℤ) = ds.foldr (fun (i : ℕ) (z : ℤ) ↦ (i:ℤ) + (z <<< w)) (0:ℤ) := by
    induction ds with
    | nil => rfl
    | cons n ds ih =>
      rw [EdenSeven.pack,List.foldr_cons,Int.natCast_add,Nat.shiftLeft_eq,
        Int.natCast_mul,ih,Int.natCast_pow,Nat.cast_ofNat,Int.shiftLeft_eq]
  let read := fun i ↦ data.getD i 0
  have eq : (List.range 26).map read = data := by
    apply List.ext_getElem (by simp [len])
    intro i h0 h1
    simp [read,List.getD,List.getElem?_eq_getElem h1]
  rw [pl,← eq,List.foldr_map,headWords,pack16,encode]
  have w : ∀ (ds : List ℕ), (∀ j ∈ ds, j < 26) →
      ds.foldr (fun (i : ℕ) (z : ℤ) ↦ (read i:ℤ)+(z <<< (256*154*16))) (0:ℤ) =
      ds.foldr (fun (i : ℕ) (z : ℤ) ↦ sliceT f i+(z <<< (256*154*16))) (0:ℤ) := by
    intro ds
    induction ds with
    | nil => intro _;rfl
    | cons j ds ih =>
      intro g
      rw [List.foldr_cons,List.foldr_cons,ih (fun x hx ↦ g _ (List.mem_cons_of_mem _ hx))]
      have e : (read j:ℤ) = sliceT f j := h ⟨j,g j (List.mem_cons_self ..)⟩
      rw [e]
  exact w _ (fun _ hp ↦ List.mem_range.mp hp)

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.head_spec
#print axioms EdenQuad.GridFee.fuse_head
