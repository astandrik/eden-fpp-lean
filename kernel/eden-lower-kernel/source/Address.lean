import RoundedScanner

/-! The integer scanner groups by the next clipped word. This file
checks that the group computed from the shorter word agrees with that
of the physical block. Reflection is needed when the leftmost height
strictly exceeds the maximum of the suffix. -/
noncomputable section
namespace EdenLower

variable {ι : Type} [AddCommGroup ι] (u : ι)

def rev {k : ℕ} (x : Word k) : Word k := fun j => x j.rev

theorem good_rev {k : ℕ} (x : Word k) (hx : Good x) : Good (rev x) := by
  obtain ⟨j,hj⟩ := hx.2
  exact ⟨fun i => hx.1 i.rev, j.rev, by simpa [rev]⟩

theorem good_code (h : Profile ι) (k : ℕ) (a : ι) : Good (code u h k a) :=
  ⟨fun _ => min_le_left ..,code_zero ..⟩

theorem peak_end (h : Profile ι) (a : ι) (n : ℕ) :
    peak u h a (n+1) = max (peak u h a n) (h (a+(n+1) • u)) := by
  induction n generalizing a with
  | zero => simp [peak]
  | succ n ih =>
    rw [peak,ih (a+u),← max_assoc]
    change max (peak u h a (n+1)) (h ((a+u) + (n+1) • u)) = _
    rw [show (a+u) + (n+1) • u = a + (n+1+1) • u by
      rw [add_smul (n+1) 1 u,one_smul]; abel]

def top (h : Profile ι) (k : ℕ) (a : ι) := peak u h a (5+k)
def lastHeight (h : Profile ι) (k : ℕ) (a : ι) := h (a+(6+k) • u)
def outside (h : Profile ι) (k : ℕ) (a : ι) :=
  min (cut k) (top u h k a - lastHeight u h k a).toNat

theorem top_join (h : Profile ι) (k : ℕ) (a : ι) :
    top u h (k+1) a = max (top u h k a) (top u h k (a+u)) := by
  unfold top
  rw [← Nat.add_assoc,peak_unite]

theorem top_last (h : Profile ι) (k : ℕ) (a : ι) :
    top u h (k+1) a = max (top u h k a) (lastHeight u h k a) := by
  unfold top lastHeight
  rw [← Nat.add_assoc,peak_end,show 5+k+1=6+k by omega]

theorem top_first (h : Profile ι) (k : ℕ) (a : ι) :
    top u h (k+1) a = max (h a) (top u h k (a+u)) := by
  unfold top
  rw [← Nat.add_assoc,peak]

theorem back_ok (h : Profile ι) (k : ℕ) (a : ι)
    (tie : top u h k a = top u h k (a+u)) :
    back (code u h k a) (outside u h k a) = rev (code u h k (a+u)) := by
  funext j
  have shift : (a+u) + j.rev.val • u = a + (6+k-j.val) • u := by
    have e : 6+k-j.val = j.rev.val+1 := by rw [Fin.val_rev]; omega
    rw [e,add_smul,one_smul]
    abel
  unfold top at tie
  unfold back outside top lastHeight digit rev code
  rw [shift, ← tie]
  split
  next hj => rw [hj,Nat.sub_zero]
  next hj =>
    split
    next valid => rfl
    next invalid => omega

theorem nonincreasing (k : ℕ) (hk : k < 5) : cut (k+1) ≤ cut k := by
  interval_cases k <;> norm_num [cut]

theorem group_forward (h : Profile ι) (k : ℕ) (hk : k < 5) (a : ι)
    (m : ℕ) (same : top u h (k+1) a = top u h k a + m)
    (t : ℕ) (last : t = min (cut k)
      (top u h (k+1) a - lastHeight u h k a).toNat) :
    group (code u h k a) m t = code u h (k+1) a := by
  funext j
  have smaller := nonincreasing k hk
  unfold top at same
  unfold group
  split
  next hj =>
    rw [last]
    unfold lastHeight top code
    simp only [hj]
    omega
  next hj =>
    have short : j.val < 6+k := by omega
    have low : h (a+j.val • u) ≤ peak u h a (5+k) := by
      have step (l : ℕ) : h (a+l • u) ≤ peak u h a l := by
        cases l with
        | zero => simp [peak]
        | succ l => rw [peak_end]; exact le_max_right ..
      exact (step _).trans ((monotone_nat_of_le_succ (peak_left u h a)) (by omega))
    unfold digit
    rw [dif_pos short]
    unfold code
    simp only
    omega


theorem group_reverse (h : Profile ι) (k : ℕ) (hk : k < 5) (a : ι)
    (m : ℕ) (same : top u h (k+1) a = top u h k (a+u) + m)
    (first : top u h (k+1) a = h a) :
    group (rev (code u h k (a+u))) m 0 = rev (code u h (k+1) a) := by
  funext j
  have smaller := nonincreasing k hk
  unfold top at same first
  unfold group
  split
  next hj =>
    have zero : j.rev.val=0 := by rw [Fin.val_rev]; omega
    unfold rev code
    rw [zero,first]
    simp
  next hj =>
    have short : j.val < 6+k := by omega
    let l : Fin (6+k) := ⟨j.val,short⟩
    have low : h (a + u + l.rev.val • u) ≤ peak u h (a+u) (5+k) := by
      have step (i : ℕ) : h (a+u+i • u) ≤ peak u h (a+u) i := by
        cases i with
        | zero => simp [peak]
        | succ i => rw [peak_end]; exact le_max_right ..
      exact (step _).trans ((monotone_nat_of_le_succ (peak_left u h (a+u))) (by omega))
    have shift : a+j.rev.val • u = (a+u)+l.rev.val • u := by
      have e : j.rev.val = l.rev.val+1 := by rw [Fin.val_rev,Fin.val_rev]; dsimp [l]; omega
      rw [e,add_smul,one_smul]
      abel
    unfold digit
    rw [dif_pos short]
    change min _ (rev (code u h k (a+u)) l + m) = _
    unfold rev code
    rw [shift]
    omega

end EdenLower
end
