import Q7RawReverse

/-! Fold the fixed high exterior into an exact weighted list. Only levels
from minus two through thirty can affect the opposite face. -/
namespace EdenQuad.Raw
open Paid
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 35000

def stream : Terms → Coords
  | [] => []
  | p :: ps =>
    if p.1.1<31 then (idx p.1.1 p.1.2,p.2)::stream ps
    else stream ps

def scan (x : ℕ → ℤ) : Coords → ℤ
  | [] => 0
  | p :: ps => p.2*x p.1 + scan x ps

def call (x : ℕ → ℤ) : Signal
  | none => 0
  | some p => if p.1<31 then x (idx p.1 p.2) else 0

def enough (r : Coords) (d : ℕ) : Bool :=
  ((r.dropWhile (fun p ↦ p.1+4*d<132)).all (fun p ↦ decide (132≤p.1+4*d)))

def SoundR (r : Coords) (n : ℕ) : Prop :=
  (∀ x, scan x r = push (total basis) (highRow n) (call x)) ∧
    ∀ d, d≤16 → enough r d = true

def GoodR (c : Cache) := ∀ n, n ≤ 3 → SoundR (c.R n) n

theorem stream_eq (s : Terms) (x : ℕ → ℤ) :
    scan x (stream s) = total s (call x) := by
  induction s with
  | nil => rfl
  | cons p ps ih =>
    rw [stream,total]
    dsimp only [call]
    split
    · rw [scan,ih]
    · rw [mul_zero,zero_add,ih]

theorem stream_ok (r : Coords) (n : ℕ)
    (eq : stream (high n) = r) (ok : ∀ k : Fin 17, enough r k.val = true) :
    SoundR r n := by
  refine ⟨?_,fun d hd ↦ ok ⟨d,by omega⟩⟩
  intro x
  rw [← eq,stream_eq]
  exact spread_eq (highRow n) basis (call x)

theorem scan_parts (f : ℕ → ℤ) (r t : Coords) :
    scan f (r++t) = scan f r + scan f t := by
  induction r with
  | nil => simp [scan]
  | cons a r ih =>
    rw [List.cons_append,scan,scan,ih,add_assoc]

theorem scan_zero (r : Coords) (f : ℕ → ℤ) (low : ∀ p ∈ r, f p.1 = 0) :
    scan f r = 0 := by
  induction r with
  | nil => rfl
  | cons p r ih =>
    rw [scan,low _ (List.mem_cons_self ..),mul_zero,zero_add]
    exact ih fun q hq ↦ low q (List.mem_cons_of_mem _ hq)

theorem against_eq (r : Coords) (base num : ℕ) (f : ℕ → ℤ)
    (same : ∀ p ∈ r, slot num (base+p.1) = f p.1) :
    against base num r = scan f r := by
  induction r with
  | nil => rfl
  | cons p r ih =>
    rw [against,scan,same _ (List.mem_cons_self ..)]
    exact congrArg (_ + ·) (ih fun q hq ↦ same q (List.mem_cons_of_mem _ hq))

theorem take_mem {c : ℕ × ℤ} {s : Coords} {f : ℕ × ℤ → Bool}
    (h : c ∈ s.takeWhile f) : f c = true := by
  induction s with
  | nil => simp at h
  | cons t ts ih =>
    rw [List.takeWhile] at h
    split at h
    · rcases List.mem_cons.mp h with rfl|u
      · assumption
      · exact ih u
    · contradiction

theorem sample_sum (d : ℕ) (s : Coords) (h : enough s d = true)
    (num : ℕ) (f : ℕ → ℤ)
    (hit : ∀ k, k+4*d < 132 → slot num (4*d+k) = f k)
    (miss : ∀ k, 132≤k+4*d → f k = 0) :
    against (4*d) num (s.takeWhile fun p ↦ p.1+4*d<132) = scan f s := by
  let ok := fun p : ℕ × ℤ ↦ decide (p.1+4*d<132)
  have live : ∀ p ∈ s.takeWhile ok, slot num (4*d+p.1) = f p.1 := by
    intro p hp
    exact hit _ (of_decide_eq_true (take_mem hp))
  have low : ∀ p ∈ s.dropWhile ok, f p.1 = 0 :=
    fun p hp ↦ miss _ (of_decide_eq_true (List.all_eq_true.mp h p hp))
  rw [against_eq _ _ _ f live]
  have eq := scan_parts f (s.takeWhile ok) (s.dropWhile ok)
  rw [List.takeWhile_append_dropWhile,scan_zero _ _ low,add_zero] at eq
  exact eq.symm

end EdenQuad.Raw
#print axioms EdenQuad.Raw.stream_ok
#print axioms EdenQuad.Raw.sample_sum
