import TriRawLayout
import TriRawCache

/-! Recover a chosen mark from a 276-lane packed word. The permutation uses
three 23-element residue classes within each mark. -/
namespace EdenTri.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 22000
set_option maxHeartbeats 6000000
set_option exponentiation.threshold 350000

def tag (k : ℕ) : Fin 4 := ⟨k%4,by omega⟩

def place (k : ℕ) : ℕ := 3*(k%23)+(k/23)%3
def atPlace (k : ℕ) : Pt := ((place k:ℤ)-29,tag (k/69))

theorem place_range (k : ℕ) : place k < 69 := by unfold place; omega

theorem place_right (k : ℕ) (t : Fin 4) (hk : k<69) :
    atPlace (packPos k t) = ((k:ℤ)-29,t) := by
  have eq : ∀ (i : Fin 69) (j : Fin 4), atPlace (packPos i.val j) =
      ((i.val:ℤ)-29,j) := by decide +kernel
  exact eq ⟨k,hk⟩ t

theorem place_left (k : ℕ) (hk : k<276) :
    packPos (place k) (tag (k/69)) = k := by
  have eq : ∀ i : Fin 276, packPos (place i.val) (tag (i.val/69)) = i.val := by decide +kernel
  exact eq ⟨k,hk⟩

theorem perm (k : ℕ) (t : Fin 4) (hk : k<69) : packPos k t < 276 := by
  unfold packPos
  omega

theorem pos_right (k : ℕ) (t : Fin 4) (r : Fin 3) (hk : k<23) :
    atPlace (69*t.val+23*r.val+k) = (((3*k+r.val:ℕ):ℤ)-29,t) := by
  have e : packPos (3*k+r.val) t = 69*t.val + 23*r.val+k := by
    unfold packPos
    omega
  rw [← e,place_right _ _ (by omega)]

theorem basis_total (F : Signal) :
    total basis F = wide 276 (fun k ↦ F (some (atPlace k))) := by
  have sum_flat (n : ℕ) :
      total ((List.range n).flatMap heads) F =
      ∑ k ∈ range n, ∑ t : Fin 4,
        F (some (((k:ℤ)-29),t)) * (2:ℤ)^(768*packPos k t) := by
    have shift (k : ℕ) (t : Fin 4) :
        (item k t).2 = (2:ℤ)^(768*packPos k t) := by simp [item,Nat.shiftLeft_eq]
    have append (x y : Terms) : total (x++y) F = total x F + total y F := by
      induction x with
      | nil => simp [total]
      | cons a x ih => simp only [List.cons_append,total,ih,add_assoc]
    induction n with
    | zero => simp [total]
    | succ n ih =>
      rw [List.range_succ,List.flatMap_append,append,sum_range_succ,ih]
      congr 1
      have four : (Finset.univ : Finset (Fin 4)) = {0,1,2,3} := by decide +kernel
      rw [four]
      simp only [List.flatMap_cons,List.flatMap_nil,List.append_nil,heads,total,shift,
        sum_insert (by decide : (0 : Fin 4) ∉ ({1,2,3} : Finset _)),
        sum_insert (by decide : (1 : Fin 4) ∉ ({2,3} : Finset _)),
        sum_insert (by decide : (2 : Fin 4) ∉ ({3} : Finset _)),sum_singleton]
      simp only [item]
      ring
  rw [basis,sum_flat,← sum_product',wide]
  apply sum_bij (fun kt _ ↦ packPos kt.1 kt.2)
  · rintro ⟨k,t⟩ h
    exact mem_range.mpr (perm _ _ (mem_range.mp (mem_product.mp h).1))
  · rintro ⟨k,t⟩ h ⟨l,u⟩ r eq
    have a := place_right k t (mem_range.mp (mem_product.mp h).1)
    have b := place_right l u (mem_range.mp (mem_product.mp r).1)
    change packPos k t = packPos l u at eq
    rw [eq,b] at a
    simp only [Prod.mk.injEq] at a
    exact Prod.ext (by dsimp only; omega) a.2.symm
  · intro k hk
    exact ⟨(place k,tag (k/69)),mem_product.mpr
      ⟨mem_range.mpr (place_range _),mem_univ _⟩,place_left k (mem_range.mp hk)⟩
  · rintro ⟨k,t⟩ h
    dsimp only
    rw [place_right k t (mem_range.mp (mem_product.mp h).1)]

theorem wide_bound {n : ℕ} (p : ℕ → ℤ)
    (h : ∀ k<n, 0 ≤ p k ∧ p k < 2^768) :
    0 ≤ wide n p ∧ wide n p < 2^(768*n) := by
  induction n with
  | zero => simp [wide]
  | succ n ih =>
    obtain ⟨non,lt⟩ := ih (fun k hk ↦ h k (by omega))
    rw [wide,sum_range_succ,Nat.mul_succ,pow_add]
    have hm := h n (by omega)
    have inc := mul_nonneg hm.1 (show 0 ≤ (2:ℤ)^(768*n) by positivity)
    have hi := mul_le_mul_of_nonneg_right (show p n ≤ 2^768-1 by omega)
      (show 0 ≤ (2:ℤ)^(768*n) by positivity)
    unfold wide at non lt
    constructor
    · exact add_nonneg non inc
    · linarith only [hi,lt]

theorem wide_join (a b : ℕ) (p : ℕ → ℤ) :
    wide (a+b) p = wide a p + 2^(768*a)*wide b (fun k ↦ p (a+k)) := by
  unfold wide
  rw [sum_range_add,mul_sum]
  congr 1
  apply sum_congr rfl
  intro k _
  rw [Nat.mul_add,pow_add]
  ring

theorem whole_slice (p : ℕ → ℤ) (N a b : ℕ) (len : a+b ≤ N)
    (h : ∀ k<N, 0 ≤ p k ∧ p k < 2^768) :
    (((wide N p).toNat >>> (768*a)) % (2^(768*b)) : ℕ) =
      (wide b (fun k ↦ p (a+k))).toNat := by
  have uv := wide_bound (n:=a) p (fun k hk ↦ h k (by omega))
  have vu := wide_bound (n:=N-a) (fun k ↦ p (a+k)) (fun k hk ↦ h _ (by omega))
  have xy := wide_bound (n:=b) (fun k ↦ p (a+k)) (fun k hk ↦ h _ (by omega))
  have yx := wide_bound (n:=N-a-b) (fun k ↦ p (a+(b+k))) (fun k hk ↦ h _ (by omega))
  have top : wide N p = wide a p + 2^(768*a)*wide (N-a) (fun k ↦ p (a+k)) := by
    simpa only [Nat.add_sub_of_le (show a≤N by omega)] using wide_join a (N-a) p
  have body : wide (N-a) (fun k ↦ p (a+k)) = wide b (fun k ↦ p (a+k)) +
      2^(768*b)*wide (N-a-b) (fun k ↦ p (a+(b+k))) := by
    simpa only [Nat.add_sub_of_le (show b≤N-a by omega)] using
      wide_join b (N-a-b) (fun k ↦ p (a+k))
  have lt_nat {v : ℤ} {n : ℕ} (g : 0 ≤ v ∧ v < (2:ℤ)^n) : v.toNat < (2:ℕ)^n := by
    have e : v < ((2^n : ℕ):ℤ) := by exact_mod_cast g.2
    omega
  rw [top,Int.toNat_add uv.1 (mul_nonneg (by positivity) vu.1),
    Int.toNat_mul (by positivity) vu.1,Nat.shiftRight_eq_div_pow]
  have cast (r : ℕ) : ((2:ℤ)^r).toNat = (2:ℕ)^r := by
    rw [show (2:ℤ)^r=((2^r:ℕ):ℤ) by norm_cast,Int.toNat_natCast]
  rw [cast]
  rw [Nat.add_mul_div_left _ _ (by positivity),Nat.div_eq_of_lt (lt_nat uv),zero_add,
      body,Int.toNat_add xy.1 (mul_nonneg (by positivity) yx.1),
      Int.toNat_mul (by positivity) yx.1]
  rw [cast,
    Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (lt_nat xy)]

end EdenTri.Raw
#print axioms EdenTri.Raw.basis_total
#print axioms EdenTri.Raw.whole_slice
