import Q7SepChannel

/-! The four channel products give every one-sided projection, with partial sums in guard lanes. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 10000

open Finset

abbrev Four := Fin 4 → ℤ
def dot (b x : Four) : ℤ :=
  (b 0*x 0 + b 1*x 1) + (b 2*x 2 + b 3*x 3)
def Correct (b : Four) := ∀ c, b c = bank (taps c) 416
def Strips (x : Four) (f : Pt → ℤ) := ∀ c, x c = rowStrip c f

def Projection (a : Four) (f : Pt → ℤ) := dot a (fun c ↦ rowStrip c f)

theorem sum_tags (t : ℕ) (z : ℤ) (f : Pt → ℤ) :
    (push t z (filterTag 0 f) + push t z (filterTag 1 f)) +
    (push t z (filterTag 2 f) + push t z (filterTag 3 f)) = push t z f := by
  rw [← push_add,← push_add,← push_add]
  apply cost_eq
  rintro ⟨_,x,c⟩ _
  dsimp only [filterTag,slide]
  fin_cases c <;> simp

theorem match_dot {B x : Four} (a : Correct B) {f : Pt → ℤ}
    (spec : Strips x f) {b : ℤ} (hb : 0 ≤ b)
    (h : ∀ p, -68 ≤ p.1 → p.1 ≤ 62 → |f p| ≤ b) :
    Matches (dot B x) (4*K*b) (fun t z ↦ push t z f) := by
  have eq (c : Fin 4) : Matches (B c * x c) (K*b)
      (fun t z ↦ push t z (filterTag c f)) := by
    rw [a c,spec c]
    exact layer_matches c f hb h
  rw [show 4*K*b = K*b+K*b+(K*b+K*b) by ring]
  exact (((eq 0).add (eq 1)).add ((eq 2).add (eq 3))).congr fun t _ z _ _ ↦ sum_tags t z f

theorem via_proj {B : Four} (a : Correct B) {b : ℤ} (hb : 0 ≤ b)
    (f : Pt → ℤ) (h : ∀ p, -68 ≤ p.1 → p.1 ≤ 62 → |f p| ≤ b) :
    Matches (Projection B f) (4*K*b) (fun t z ↦ push t z f) :=
  match_dot a (fun _ ↦ rfl) hb h

def vec {α : Type} (a b c d : α) (s : Fin 4) : α :=
  if s.val < 2 then (if s.val=0 then a else b) else if s.val=2 then c else d

def core (s : ℕ) (f : ℕ → ℤ) := encode (256*154) s f
theorem core_spec (s : ℕ) (f : ℕ → ℤ) :
    core s f = ∑ k ∈ range s, f k * radix^(154*k) := by
  simp only [core,encode_eq,radix,pow_mul]

def pack16 (n : ℕ) (f : ℕ → ℤ) :=
  encode (256*154*16) n (fun i ↦ core 16 fun k ↦ f (16*i+k))

theorem pack16_eq (n : ℕ) (f : ℕ → ℤ) :
    pack16 n f = core (16*n) f := by
  rw [pack16,encode_eq,core_spec,Series.flatten]
  apply sum_congr rfl
  intro i _
  rw [core_spec,sum_mul]
  apply sum_congr rfl
  intro k _
  rw [Nat.mul_add,pow_add]
  have e : ((2:ℤ)^(256*154*16))^i = radix^(154*(16*i)) := by simp only [radix,pow_mul]
  rw [e]
  ring
def runtimeBanks : Four := fun c ↦ pack16 26 (channel c)
theorem runtime_ok : Correct runtimeBanks := by
  intro c
  rw [runtimeBanks,pack16_eq]
  exact bank_eq c

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.match_dot
#print axioms EdenQuad.GridFee.pack16_eq
#print axioms EdenQuad.GridFee.runtime_ok
