import Q7SepMask
import Q7RawOutput
import Q7ClipRaw

/-! Interior coefficients and the two boundary conventions of the extended kernel. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 10000

def cols (d : ℕ) := 4*(d+69)
def col (d : ℕ) (p : Pt) := 4*(p.1+d+29).toNat + p.2.val

def extend (d : ℕ) (v : ℕ → ℤ) (p : Pt) : ℤ :=
  if 40 ≤ p.1 then 0 else v (col d p)

def C (d m n i j : ℕ) :=
  Raw.atCap d m n (Raw.inputX d i) (Raw.tag i) (Raw.tag j) (j/4)

def entry (d m n : ℕ) (p q : Pt) :=
  extend d (fun i ↦ extend 0 (C d m n i) q) p

def Size (d m n : ℕ) : Prop :=
  ∀ i < cols d, ∀ j < cols 0, |C d m n i j| ≤ M

theorem col_lt {d : ℕ} {p : Pt} (h : p.1 < 40) : col d p < cols d := by
  have s := p.2.isLt
  unfold col cols
  omega

theorem col_val (d : ℕ) (p : Pt) :
    Raw.inputX d (col d p) = max p.1 (-(d:ℤ)-29) ∧ Raw.tag (col d p) = p.2 := by
  have s := p.2.isLt
  unfold Raw.inputX Raw.tag col
  exact ⟨by omega,Fin.ext (by dsimp only;omega)⟩

theorem entry_bounded {d m n : ℕ} (h : Size d m n) (p q : Pt) :
    |entry d m n p q| ≤ M := by
  unfold entry extend
  split
  · simpa using Mp.le
  next a =>
    split
    · simpa using Mp.le
    next b => exact h _ (col_lt (by omega)) _ (col_lt (by omega))

theorem clamp_left (d m n : ℕ) (p q : Pt) :
    contact G join01 edge01 (left d m) (right n) (some p) (some q) =
    contact G join01 edge01 (left d m) (right n)
      (some (Raw.inputX d (col d p),Raw.tag (col d p))) (some q) := by
  rw [(col_val d p).1,(col_val d p).2]
  rcases p with ⟨x,t⟩
  change _ = contact _ _ _ _ _ (some (max x _,t)) _
  by_cases u : x ≤ -(d:ℤ)-29
  · rw [max_eq_right u,Clip.contact_first_low _ _ _ _ _ u,
      Clip.contact_first_low _ _ _ _ _ (by simp [left])]
  rw [max_eq_left (le_of_not_ge u)]

theorem clamp_right (d m n : ℕ) (p q : Pt) :
    contact G join01 edge01 (left d m) (right n) (some p) (some q) =
    contact G join01 edge01 (left d m) (right n)
      (some p) (some (((col 0 q/4:ℕ):ℤ)-29,Raw.tag (col 0 q))) := by
  have e : ((col 0 q/4:ℕ):ℤ)-29 = max q.1 (-29) := by
    simpa [Raw.inputX] using (col_val 0 q).1
  rw [e,(col_val 0 q).2]
  rcases q with ⟨x,t⟩
  change _ = contact _ _ _ _ _ _ (some (max x _,t))
  by_cases u : x ≤ -29
  · rw [max_eq_right u,Clip.contact_second_low _ _ _ _ _ (by simpa [right] using u),
      Clip.contact_second_low _ _ _ _ _ (by simp [right])]
  rw [max_eq_left (le_of_not_ge u)]

theorem contact_entry {d m n : ℕ} (h : d ≤ 16) (p q : Pt) :
    contact G join01 edge01 (left d m) (right n) (some p) (some q) * A ≤
      (entry d m n p q:ℝ) := by
  rcases p with ⟨x,s⟩
  rcases q with ⟨y,t⟩
  simp only [entry,extend]
  split
  · next hi =>
    rw [Clip.contact_first_high _ _ _ _ _ (by simp [left,right];omega)]
    simp
  next a =>
    split
    · next hi =>
      rw [Clip.contact_second_high _ _ _ _ _ (by simp [left,right];omega)]
      simp
    next b =>
      rw [clamp_left,clamp_right]
      have hx : Raw.window d (Raw.inputX d (col d (x,s))) := by
        rw [(col_val d _).1]
        unfold Raw.window
        dsimp only
        omega
      have ky := col_lt (d := 0) (p := (y,t)) (lt_of_not_ge b)
      unfold cols at ky
      have v := Raw.above_sound d m n _ h hx (col 0 (y,t)/4) (by omega)
        (s := Raw.tag (col d (x,s))) (t := Raw.tag (col 0 (y,t)))
      rw [A,Int.cast_pow,Int.cast_ofNat]
      exact (le_div_iff₀ (by norm_num : (0:ℝ)<2^95)).mp v

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.entry_bounded
#print axioms EdenQuad.GridFee.contact_entry
