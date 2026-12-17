set_option autoImplicit false
set_option maxHeartbeats 600000
namespace HourChunk
variable {α : Type}

def blocks : List (List α) → Bool
  | [] => true
  | r :: rs => (if rs.isEmpty then decide (r.length ≤ 24) else r.length == 24) && blocks rs

def read (xs : List (List α)) (i : Nat) : Option α :=
  ((xs[i/24]?).getD [])[i%24]?

theorem read_eq (xs : List (List α)) (hx : blocks xs = true) (i : Nat) :
    read xs i = xs.flatten[i]? := by
  induction xs generalizing i with
  | nil => simp [read]
  | cons r rs ih =>
    rw [blocks, Bool.and_eq_true] at hx
    rw [List.flatten_cons]
    cases rs with
    | nil =>
      have size : r.length ≤ 24 := by simpa using hx.1
      rw [List.flatten_nil,List.append_nil]
      by_cases h : i < 24
      · simp [read, Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h]
      · rw [read,List.getElem?_eq_none (show [r].length ≤ i/24 by simp; omega),
            List.getElem?_eq_none (show r.length ≤ i by omega)]
        simp
    | cons r' rs' =>
      have size : r.length = 24 := by simpa using hx.1
      by_cases h : i < 24
      · rw [List.getElem?_append_left (show i < r.length by omega)]
        simp [read,Nat.div_eq_of_lt h,Nat.mod_eq_of_lt h]
      · rw [List.getElem?_append_right (show r.length ≤ i by omega),size,← ih hx.2]
        unfold read
        rw [show i/24=(i-24)/24+1 by omega, List.getElem?_cons_succ,show i%24=(i-24)%24 by omega]

theorem list_eq (xs : List (List α)) (hx : blocks xs = true) (v : α) :
    (fun i : Nat => xs.flatten[i]?.getD v) = (fun i : Nat => (read xs i).getD v) := by
  funext i
  rw [read_eq xs hx]
#print axioms list_eq
end HourChunk
