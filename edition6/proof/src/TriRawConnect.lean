import TriRawOutput

/-! The canonical fast row specification, separated from the evaluation
of the literal arrays and compact arithmetic tests. -/
namespace EdenTri.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 22000
set_option maxHeartbeats 2200000
set_option exponentiation.threshold 350000

def ExactFast (d m n : ℕ) : Prop :=
  ∀ (x : ℤ) (s : Fin 4), window d x → laneWord cache d m n x s = large d m n x s

def priceLane (d m n i k : ℕ) : ℤ :=
  atCap d m n (inputX d i) (tag i) (tag (k/69)) (place k) + 2^66

theorem input_window {d i : ℕ} (hi : i < 4*(d+69)) : window d (inputX d i) := by
  unfold inputX window
  omega

theorem price_position (d m n i : ℕ) (t : Fin 4) (j : Fin 3) (k : ℕ) (hk : k<23) :
    priceLane d m n i (69*t.val+23*j.val+k) =
      atCap d m n (inputX d i) (tag i) t (3*k+j.val) + 2^66 := by
  have h := pos_right k t j hk
  simp only [atPlace,Prod.mk.injEq] at h
  rw [priceLane,h.2,show place (69*t.val+23*j.val+k) = 3*k+j.val by omega]

variable {d m n i : ℕ}

theorem source_eq (hd : central d m n) (hi : i < 4*(d+69))
    (exactRows : ExactFast d m n) (safe : Passed d m n) :
    (∀ k<276, 0 ≤ priceLane d m n i k ∧ priceLane d m n i k < 2^67) ∧
    biased d m n i = (wide 276 (priceLane d m n i)).toNat := by
  let f := fun k ↦ atRow d m n (inputX d i) (tag i) (tag (k/69)) (place k)
  have cap (k : ℕ) (_ : k<276) : |f k| < 2^580 :=
    raw_bound _ _ _ _ _ _ hd.1 (input_window hi) _ (place_range k)
  have eq : laneWord cache d m n (inputX d i) (tag i) = wide 276 f := by
    rw [exactRows _ _ (input_window hi),large_eq,basis_total]
    rfl
  have ok : clear 276 (biasWord 276 (laneWord cache d m n (inputX d i) (tag i))) = true :=
    safe i hi
  rw [eq,shift_grid] at ok
  have proof := read_word 276 (fun k ↦ shifted (f k))
    (fun k hk ↦ shifted_over _ (cap _ hk)) ok
  have val (k : ℕ) : shifted (f k) / 2^600 = priceLane d m n i k := shifted_eq (f k)
  refine ⟨?_,?_⟩
  · intro k hk
    have z := proof.1 k hk
    rw [← val]
    omega
  · rw [biased,eq,shift_grid,proof.2]
    exact congrArg (fun g ↦ (wide 276 g).toNat) (funext val)

def digits160 (d m n i : ℕ) (t : Fin 4) (k : ℕ) : ℕ :=
  (atCap d m n (inputX d i) (tag i) t k + 2^66).toNat

theorem column_bounds (d m n i : ℕ) (t : Fin 4)
    (h : ∀ k<276, 0 ≤ priceLane d m n i k ∧ priceLane d m n i k < 2^67)
    (k : ℕ) (hk : k<69) :
    digits160 d m n i t k < 2^160 ∧
      |atCap d m n (inputX d i) (tag i) t k| ≤ 2^66 := by
  let j : Fin 3 := ⟨k%3,by omega⟩
  have v := h (69*t.val+23*j.val+k/3) (by omega)
  rw [price_position _ _ _ _ _ _ _ (by omega),
    show 3*(k/3)+j.val=k by dsimp [j]; omega] at v
  unfold digits160
  rw [abs_le]
  omega

theorem cut_digits (d m n i : ℕ) (t : Fin 4) (r : Fin 3)
    (h : ∀ k<276, 0 ≤ priceLane d m n i k ∧ priceLane d m n i k < 2^67) :
    shrink 23 (cell160 (wide 276 (priceLane d m n i)).toNat t r) =
      repr 480 23 (fun j ↦ digits160 d m n i t (3*j+r.val)) := by
  let g := priceLane d m n i
  have bound (k : ℕ) (lt : k<276) : 0 ≤ g k ∧ g k < 2^768 :=
    ⟨(h k lt).1,(h k lt).2.trans (by decide)⟩
  have sub : 69*t.val+23*r.val+23 ≤ 276 := by omega
  let w := fun j ↦ g (69*t.val+23*r.val+j)
  have valid (j : ℕ) (lt : j<23) : 0 ≤ w j ∧ w j < 2^768 :=
    bound _ (by omega)
  rw [cell160,whole_slice g 276 _ _ sub bound,repr_wide 23 w (fun j q ↦ (valid j q).1)]
  have hi (j : ℕ) (lt : j<23) : (w j).toNat < 2^768 := by
    have v := valid j lt
    omega
  rw [shrink_eq _ _ hi]
  exact sum_congr rfl fun j hj ↦ by
    dsimp only [w,g,digits160]
    rw [price_position d m n i t r j (mem_range.mp hj)]

theorem row_eq (t : Fin 4) (hd : central d m n) (hi : i < 4*(d+69))
    (exactRows : ExactFast d m n) (safe : Passed d m n) :
    row160 d m n i t = repr 160 69 (digits160 d m n i t) := by
  obtain ⟨a,b⟩ := source_eq hd hi exactRows safe
  let fuse := fun x y z : ℕ ↦ x + (y <<< 160) + (z <<< 320)
  have eq (x y z x' y' z' : ℕ) (p : x=x') (q : y=y') (r : z=z') :
      fuse x y z = fuse x' y' z' := by rw [p,q,r]
  have step := eq _ _ _ _ _ _
    (cut_digits d m n i t 0 a) (cut_digits d m n i t 1 a) (cut_digits d m n i t 2 a)
  have done : weave (wide 276 (priceLane d m n i)).toNat t = repr 160 69 (digits160 d m n i t) :=
    step.trans (join160 23 (digits160 d m n i t))
  exact (congrArg (fun w ↦ weave w t) b).trans done

theorem digits_of (t : Fin 4) (hd : central d m n) (hi : i < 4*(d+69))
    (exactRows : ExactFast d m n) (safe : Passed d m n) (k : ℕ) (hk : k<69) :
    digit k (row160 d m n i t) = digits160 d m n i t k ∧
      |atCap d m n (inputX d i) (tag i) t k| ≤ 2^66 := by
  have h := column_bounds d m n i t (source_eq hd hi exactRows safe).1
  rw [row_eq t hd hi exactRows safe,repr_digit _ _ (fun u g ↦ (h _ g).1) k hk]
  exact ⟨rfl,(h _ hk).2⟩

theorem output_size (t : Fin 4) (hd : central d m n) (hi : i < 4*(d+69))
    (exactRows : ExactFast d m n) (safe : Passed d m n) :
    row160 d m n i t < 2^(160*69) := by
  rw [row_eq t hd hi exactRows safe]
  exact repr_bound _ _ _ fun k hk ↦
    (column_bounds _ _ _ _ _ (source_eq hd hi exactRows safe).1 k hk).1

end EdenTri.Raw
#print axioms EdenTri.Raw.digits_of
#print axioms EdenTri.Raw.output_size
