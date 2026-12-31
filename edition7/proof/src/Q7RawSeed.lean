import Q7RawSound

/-! Auxiliary exact transition kernels. These arrays are shared by all
gaps and all pairs. The lower grid uses the 33 levels from −2 to 30. -/
namespace EdenQuad.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 4500000
set_option exponentiation.threshold 350000

def groundTerm (k : ℕ) : Term := (point k, ((1:ℕ) <<< (384*k):ℕ))
def footing : Terms := (List.range 132).map groundTerm

theorem total_append (xs ys : Terms) (f : Signal) :
    total (xs++ys) f = total xs f + total ys f := by
  induction xs with
  | nil => exact (zero_add _).symm
  | cons x xs ih => simp only [List.cons_append,total,ih,add_assoc]

theorem footing_value (f : Signal) :
    total footing f = narrow 132 (fun k ↦ f (some (point k))) := by
  suffices many : ∀ n, total ((List.range n).map groundTerm) f =
      narrow n (fun k ↦ f (some (point k))) from many 132
  intro n
  induction n with
  | zero => simp [narrow,total]
  | succ n ih =>
    unfold narrow at *
    rw [List.range_succ,List.map_append,List.map_singleton,total_append,
      sum_range_succ,ih,total,total]
    simp only [groundTerm,Nat.shiftLeft_eq,one_mul,Nat.cast_pow,Nat.cast_ofNat,mul_comm,add_zero]

def atSeed (z : ℤ) (s : Slice) : Signal
  | none => 0
  | some p => s (4*(p.1-z).toNat+p.2.val)

def Seed (z : ℤ) (s : Slice) (f : Signal) : Prop :=
  ∀ x t, z ≤ x → x ≤ 39 → atSeed z s (some (x,t)) = f (some (x,t))

def probe (z : ℤ) (s : Slice) (f : Signal) (i : ℕ) : Bool :=
  let p : Atm := some (z + ((i/4 : ℕ):ℤ),tag i)
  atSeed z s p == f p

def gridCheck (z : ℤ) (s : Slice) (f : Signal) (a b : ℕ) :=
  (List.range' a b).all (probe z s f)

theorem grid_append {z : ℤ} {s : Slice} {f : Signal} {k x y : ℕ}
    (left : gridCheck z s f k x = true)
    (right : gridCheck z s f (k+x) y = true) :
    gridCheck z s f k (x+y) = true := by
  rw [gridCheck,← List.range'_append,List.all_append,Bool.and_eq_true,one_mul]
  exact ⟨left,right⟩

theorem grid_done {z : ℤ} {s : Slice} {f : Signal} {n : ℕ}
    (g : gridCheck z s f 0 n = true) (count : n=4*(40-z).toNat) :
    Seed z s f := by
  intro x t lo hi
  let i := 4*(x-z).toNat + t.val
  have mem : i ∈ List.range' 0 n := by
    rw [List.mem_range']
    exact ⟨i,by unfold i; omega,by omega⟩
  have eq := List.all_eq_true.mp g i mem
  have key : tag i=t := by
    apply Fin.ext
    dsimp [tag,i]
    omega
  have pos : z+((i/4:ℕ):ℤ)=x := by unfold i; omega
  rw [probe] at eq
  rw [beq_iff_eq,key,pos] at eq
  exact eq

theorem score_comparisons (i : Row) (x : ℤ) (s : Fin 4)
    (hi : i.h ≤ 1) (hx : x ≤ 30) {z : ℤ} (lo : z ≤ i.h-2)
    {p : Slice} {f : Signal} (agreement : Seed z p f) :
    run i (some (x,s)) (atSeed z p) = run i (some (x,s)) f := by
  unfold run row
  refine Join.score_eq _ _ _ ?_
  intro q hq
  have u : ((q.1:ℝ)/den01,q.2) ∈ G i (some (x,s)) := List.mem_map.mpr ⟨q,hq,rfl⟩
  have low : i.h-2 ≤ q.2.1 := Clip.min_level i _ _ u
  have top : q.2.1 ≤ max i.h x + 9 := Clip.upper_support i x s _ u
  exact agreement q.2.1 q.2.2 (by omega) (by omega)

theorem delta_seed (i k : Row) (x : ℤ) (s : Fin 4)
    (hi : i.h ≤ 1) (hk : k.h ≤ 1) (hx : x ≤ 30)
    {z : ℤ} (lo : z ≤ i.h-2) (more : z ≤ k.h-2)
    {p : Slice} {f : Signal} (agreement : Seed z p f) :
    delta (atSeed z p) i k (some (x,s)) = delta f i k (some (x,s)) := by
  rw [delta,delta,score_comparisons _ _ _ hk hx more agreement,
      score_comparisons _ _ _ hi hx lo agreement]

end EdenQuad.Raw
#print axioms EdenQuad.Raw.footing_value
#print axioms EdenQuad.Raw.grid_done
#print axioms EdenQuad.Raw.delta_seed
