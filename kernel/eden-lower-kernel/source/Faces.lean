import TableBridge

/-! The two orientations of a pair of height windows. -/
noncomputable section
namespace EdenLower

def evenTable (g : Tables) : Tables :=
  fun k x ↦ (g k x + g k (rev x)) / 2

def oddTable (f : Tables) : Tables :=
  fun k x ↦ (f k x - f k (rev x)) / 2

theorem flip_twice {k : ℕ} (x : Word k) : rev (rev x) = x := by
  ext j
  simp [rev]

theorem even_flip (g : Tables) (k : ℕ) (x : Word k) :
    evenTable g k (rev x) = evenTable g k x := by
  simp only [evenTable, flip_twice]
  ring

theorem odd_flip (f : Tables) (k : ℕ) (x : Word k) :
    oddTable f k (rev x) = -oddTable f k x := by
  simp only [oddTable, flip_twice]
  ring

theorem mirror_even (R : Tables) : Mirror (evenTable R) :=
  fun k _ _ x _ ↦ even_flip R k x

/-- Which side of the window gets the double exterior input. -/
def face {ι : Type} [Fintype ι] [AddCommGroup ι] (u : ι) (g f R : Tables)
    (h : Profile ι) (k : ℕ) (a : ι) : ℝ :=
  charge u g h EdenRational.rate k a + flux u g f h k a + residual u R h k a / 2

variable {ι : Type} [AddCommGroup ι] (u : ι)

theorem along_last (a : ι) (k : ℕ) :
    a + (6+k) • u = (a+u)+(5+k) • u := by
  rw [show 6+k=1+(5+k) by omega,add_smul,one_smul]
  abel

theorem at_end (a : ι) (k : ℕ) :
    a + (6+k) • u = a + (5+k) • u + u := by
  rw [along_last]; abel

theorem move_back (a : ι) (k : ℕ) :
    (a+(6+k) • u)+(5+k) • (-u) = a+u := by
  rw [along_last, smul_neg]; abel

theorem extend_back (a : ι) (k : ℕ) :
    (a+(6+k) • u)+(6+k) • (-u) = a := by
  rw [smul_neg]; abel

theorem last_lag (h : Profile ι) (k : ℕ) (a : ι) (m : ℕ)
    (he : top u h k (a+u) = top u h k a + m) :
    min (cut k) (top u h k (a+u) - h a).toNat =
      min (cut k) (digit (code u h k a) 0 + m) := by
  have hp : h a ≤ top u h k a := by
    obtain ⟨l,hl⟩ : ∃ l, 5+k=l+1 := ⟨4+k,by omega⟩
    unfold top
    rw [hl,peak]
    exact le_max_left .. 
  simp only [digit, show 0 < 6+k by omega, dif_pos, code, zero_smul, add_zero]
  unfold top at *
  omega

theorem rev_high (h : Profile ι) (k : ℕ) (a : ι) (m : ℕ)
    (he : top u h k (a+u) = top u h k a + m)
    (hlast : h (a+(6+k) • u) = top u h k (a+u)) :
    high (code u h k a) m = rev (code u h k (a+u)) := by
  funext j
  have shift : (a+u) + j.rev.val • u = a + (6+k-j.val) • u := by
    have e : 6+k-j.val = j.rev.val+1 := by rw [Fin.val_rev]; omega
    rw [e,add_smul,one_smul]
    abel
  unfold high rev code
  rw [shift]
  unfold top at he hlast
  split
  next hz =>
    rw [hz,Nat.sub_zero,hlast]
    simp
  next hn =>
    have hv : 6+k-j.val < 6+k := by omega
    have hb : ∀ i : ℕ, ∀ b : ι, ∀ j ≤ i, h (b+j • u) ≤ peak u h b i := by
      intro i
      induction i with
      | zero => intro b j hj; have : j = 0 := by omega
                simp [this,peak]
      | succ i ih =>
        intro b j hj
        rw [peak]
        cases j with
        | zero => simpa using (le_max_left (h b) (peak u h (b+u) i))
        | succ p =>
          rw [show b + (p+1) • u = b+u+p • u by rw [add_smul,one_smul];abel]
          exact le_max_of_le_right (ih (b+u) p (by omega))
    have ht := hb (5+k) a (6+k-j.val) (by omega)
    simp only [digit,dif_pos hv]
    omega

end EdenLower
end
#print axioms EdenLower.mirror_even
#print axioms EdenLower.rev_high
