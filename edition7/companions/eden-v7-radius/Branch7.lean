import Linear7

/-! Every accepted node bounds an integer linear form. Its children must
dispose of every integer in the justified interval, in order. -/
namespace Box7
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 5000

def leRow (q : Row) (b : Int) := plus (fix b) (mul (-1) q)
def geRow (q : Row) (a : Int) := plus (fix (-a)) q

theorem leRow_ok (q : Row) (b : Int) (x : Change) :
    0 ≤ evaluate (leRow q b) x ↔ evaluate q x ≤ b := by
  rw [leRow,distribute,eval_fix,distribute_mul]
  omega
theorem geRow_ok (q : Row) (a : Int) (x : Change) :
    0 ≤ evaluate (geRow q a) x ↔ a ≤ evaluate q x := by
  rw [geRow,distribute,eval_fix]
  omega

def slice (S : List Row) (q : Row) (z : Int) :=
  S ++ [leRow q z, geRow q z]

theorem restrict {x : Change} {S : List Row} (h : Valid S x)
    (q : Row) (z : Int) (e : evaluate q x = z) : Valid (slice S q z) x := by
  intro t ht
  rcases List.mem_append.mp ht with l|r
  · exact h t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at r
  rcases r with rfl|rfl
  · exact (leRow_ok _ _ _).2 (by omega)
  · exact (geRow_ok _ _ _).2 (by omega)

inductive Tree where
  | step (q : Row) (lo hi : Int) (low high : Cert) (kids : List Tree)

def dummy := Tree.step (fix 0) 0 0 ⟨0,[]⟩ ⟨0,[]⟩ []

def accept (B : Int) : Nat → List Row → Tree → Bool
  | 0, _, _ => false
  | depth+1,S,.step q lo hi low high kids =>
    verifies B S (geRow q lo) low &&
    verifies B S (leRow q hi) high &&
    (kids.length == (hi-lo+1).toNat) &&
    (List.range kids.length).all (fun i =>
      accept B depth (slice S q (lo+i)) (kids.getD i dummy))

theorem excluded {B : Int} {x : Change} (hB : within B x)
    (depth : Nat) (S : List Row) (t : Tree)
    (hit : accept B depth S t = true) (h : Valid S x) : False := by
  induction depth generalizing S t with
  | zero => simp [accept] at hit
  | succ n ih =>
    cases t with
    | step q lo hi low high kids =>
      simp only [accept,Bool.and_eq_true,beq_iff_eq,List.all_eq_true] at hit
      obtain ⟨⟨⟨l,r⟩,length⟩,every⟩ := hit
      have below := (geRow_ok _ _ _).1 (verified hB h l)
      have above := (leRow_ok _ _ _).1 (verified hB h r)
      let i := (evaluate q x - lo).toNat
      have loc : i < kids.length := by unfold i; omega
      have eq : evaluate q x = lo + (i : Int) := by unfold i; omega
      exact ih _ _ (every i (List.mem_range.mpr loc)) (restrict h q _ eq)

#print axioms excluded
end Box7
