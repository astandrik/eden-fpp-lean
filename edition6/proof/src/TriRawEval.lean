import TriRawEvidence

/-! Evaluate the three lower edge operators and the two-site perturbations
by moving the fixed packed linear map inside the integer price identity. -/
namespace EdenTri.Raw
open Paid
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 19000

def endFact (m : ℕ) (P J : Slice) (T : Terms) (a : Atm) :=
  let i := highRow m
  2 * 10^26 * delta (atSeed (-17) P) i (east i) a +
    2 * 10^26 * skew (total footing) i a - psi (total T) a +
    run i a (atSeed (-2) J)

def stepFact (m : ℕ) (P : Slice) (a : Atm) :=
  4 * 10^26 * delta (atSeed (-17) P) ref (highRow m) a

theorem step_fact (m : ℕ) (P : Slice) (seeds : Seed (-17) P (phi (total footing)))
    (x : ℤ) (s : Fin 4) (hx : x ≤ 12) :
    stepFact m P (some (x,s)) = narrow 60 (fieldA m x s) := by
  have eq : narrow 132 (fieldA m x s) =
      4*10^26 * total footing (incInt01 ref (highRow m) (some (x,s))) := by
    rw [footing_value,← narrow_scale]
    rfl
  rw [zero_extended,eq,(total_linear footing).inc,stepFact]
  rw [delta_seed _ _ _ _ (by decide) (by simp [highRow]) (by omega)
    (by decide) (by simp [highRow]) seeds]

theorem end_fact (m : ℕ) (P J : Slice) (T : Terms)
    (first : Seed (-17) P (phi (total footing))) (second : Seed (-2) J (psi (total footing)))
    (consumed : total T = push (total footing) (highRow m))
    (x : ℤ) (s : Fin 4) (hx : x ≤ 30) :
    endFact m P J T (some (x,s)) = narrow 132 (fieldE m x s) := by
  have eq : narrow 132 (fieldE m x s) = total footing (edgeInt01 (highRow m) (some (x,s))) := by
    rw [footing_value]
    rfl
  have next : (east (highRow m)).h ≤ 1 := le_rfl
  rw [eq,(total_linear _).edge,endFact]
  rw [consumed,delta_seed _ _ _ _ (by simp [highRow]) next hx
    (by simp [highRow]) (by simp [east,highRow]) first,
    score_comparisons (z:=-2) (highRow m) x s (by simp [highRow]) hx le_rfl second]

def backFact (k : ℕ) (P J : Slice) (r : Coords) (t : Terms) (a : Atm) :=
  let j := highRow (backMask k)
  let u := atSeed (-2) P
  2 * 10^26 * delta u j (east j) a -
    2 * 10^26 * skew (total basis) j a +
    run j a (atSeed (-2) J) -
    psiRight r t a +
    4 * 10^26 * (cost1 k * delta u j (highRow 0) a + cost2 k * delta u j (highRow 1) a)

theorem back_fact (k : ℕ) (P J : Slice) (r : Coords) (t : Terms)
    (first : Seed (-2) P (phi (total basis))) (second : Seed (-2) J (psi (total basis)))
    (consumed : psiRight r t = psi (push (total basis) (highRow (backMask k))))
    (x : ℤ) (s : Fin 4) (hx : x ≤ 30) :
    backFact k P J r t (some (x,s)) = total basis (charged k (some (x,s))) := by
  let j := highRow (backMask k)
  have lin := total_linear basis
  have st : j.h ≤ 1 := by simp [j,highRow]
  have near : -2 ≤ j.h-2 := le_rfl
  have next : (east j).h ≤ 1 := le_rfl
  have after : -2 ≤ (east j).h-2 := by simp [j,highRow,east]
  rw [backFact]
  unfold charged
  dsimp only
  rw [lin.add,lin.reverse_edge,lin.mul,lin.add,lin.mul,lin.mul,lin.inc,lin.inc,
    reverseTerm,consumed,score_comparisons _ _ _ st hx near second,
    delta_seed _ _ _ _ st next hx near after first,
    delta_seed j (highRow 0) _ _ st (by decide) hx near le_rfl first,
    delta_seed j (highRow 1) _ _ st (by decide) hx near le_rfl first]

def Boxed (z h : ℤ) (c : Slice) (F : Signal) : Prop :=
  ∀ x t, z ≤ x → x ≤ h → atSeed z c (some (x,t)) = F (some (x,t))

theorem box_done {z h : ℤ} {s : Slice} {f : Signal} {n : ℕ}
    (g : gridCheck z s f 0 n = true) (count : n=4*(h+1-z).toNat) :
    Boxed z h s f := by
  intro x t lo hi
  let i := 4*(x-z).toNat + t.val
  have mem : i ∈ List.range' 0 n := by
    rw [List.mem_range']
    exact ⟨i,by unfold i; omega,by omega⟩
  have eq := List.all_eq_true.mp g i mem
  have key : tag i=t := by apply Fin.ext; dsimp [tag,i]; omega
  have pos : z+((i/4:ℕ):ℤ)=x := by unfold i; omega
  rw [probe,beq_iff_eq,key,pos] at eq
  exact eq

theorem end_check (m : ℕ) (P J c : Slice) (T : Terms)
    (first : Seed (-17) P (phi (total footing))) (second : Seed (-2) J (psi (total footing)))
    (consumed : total T = push (total footing) (highRow m))
    (cert : Boxed (-29) 30 c (endFact m P J T)) :
    EndTable m c := by
  intro x s lo hi
  have h := cert x s lo (by omega)
  rw [atSeed,show x- -29=x+29 by omega,end_fact m P J T first second consumed x s hi] at h
  exact h

theorem step_check (m : ℕ) (P c : Slice)
    (first : Seed (-17) P (phi (total footing)))
    (cert : Boxed (-20) 12 c (stepFact m P)) :
    StepTable m c := by
  intro x s lo hi
  have h := cert x s lo hi
  rw [atSeed,show x- -20=x+20 by omega,step_fact m P first x s hi] at h
  exact h

theorem back_check (k : ℕ) (P J c : Slice) (r : Coords) (t : Terms)
    (first : Seed (-2) P (phi (total basis))) (second : Seed (-2) J (psi (total basis)))
    (consumed : psiRight r t = psi (push (total basis) (highRow (backMask k))))
    (cert : Boxed (-18) 30 c (backFact k P J r t)) :
    BackTable k c := by
  intro x s lo hi
  have h := cert x s lo hi
  rw [atSeed,show x- -18=x+18 by omega,back_fact k P J r t first second consumed x s hi] at h
  exact h

end EdenTri.Raw
#print axioms EdenTri.Raw.step_fact
#print axioms EdenTri.Raw.end_fact
#print axioms EdenTri.Raw.back_fact
#print axioms EdenTri.Raw.end_check
#print axioms EdenTri.Raw.step_check
#print axioms EdenTri.Raw.back_check
