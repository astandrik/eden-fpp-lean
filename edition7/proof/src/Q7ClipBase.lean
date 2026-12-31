import Q7TInteger
import Q7TGlue

/-! One-row translation and support lemmas for the concrete four-mask table.
The empty message is invariant under all translations. -/
noncomputable section
namespace EdenQuad.Clip
open Paid
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 4000000

def shift (s : ℤ) (i : Row) : Row := ⟨s+i.h,i.m⟩
def shiftExt (s : ℤ) (l : Option Row) := l.map (shift s)

theorem shift_presence (s : ℤ) (i : Row) (x : ℤ) :
    (shift s i).owns (s+x) ↔ i.owns x := by
  simp only [Row.owns,shift]
  omega

theorem shift_east (s : ℤ) (i : Row) : east (shift s i) = shift s (east i) := by
  simp [east,shift,add_assoc]
  rfl

theorem shift_rise (s : ℤ) (i : Row) (x : ℤ) :
    rise (shift s i) (s+x) = shift s (rise i x) := by
  simp [rise,shift,add_assoc,east]
  rfl

theorem act_shift (s : ℤ) (i : Row) (a : Atm) (f : Atm → ℝ) :
    act (G (shift s i) (shiftAtm01 s a)) f = act (G i a) (fun t ↦ f (shiftAtm01 s t)) :=
  act_lift_shift (cls i) s i.h a f

theorem pass_shift (s : ℤ) (l : Option Row) (a : Atm) (f : Atm → ℝ) :
    pass G (shiftExt s l) (shiftAtm01 s a) f =
      pass G l a (fun t ↦ f (shiftAtm01 s t)) := by
  cases l with
  | none => rfl
  | some i => exact act_shift s i a f

theorem raw_shift (s : ℤ) (i : Row) (a : Atm) :
    raw (shift s i) (shiftAtm01 s a) = shiftRow01 s (raw i a) :=
  raw01_shift (cls i) s i.h a

theorem incInt_shift (s : ℤ) (i k : Row) (a b : Atm) :
    incInt01 (shift s i) (shift s k) (shiftAtm01 s a) (shiftAtm01 s b) = incInt01 i k a b := by
  unfold incInt01
  rw [raw_shift,raw_shift,Join.join_shift,Join.join_shift,raw,raw,
    (raw01_checked (cls k) k.h b).1,(raw01_checked (cls i) i.h b).1,add_sub_add_left_eq_sub]

theorem inc_shift (s : ℤ) (i k : Row) (a b : Atm) :
    inc G join01 (shift s i) (shift s k) (shiftAtm01 s a) (shiftAtm01 s b) =
      inc G join01 i k a b := by
  rw [inc01_eq,incInt_shift,inc01_eq]

theorem inc_symm (i k : Row) (a b : Atm) :
    inc G join01 i k a b = inc G join01 i k b a := by
  unfold inc
  rw [glue.step k a b,glue.step i a b]

theorem raw_low (i : Row) (x : ℤ) (t : Fin 4) (hx : x ≤ i.h-12) :
    raw i (some (x,t)) = raw i none := by
  change shiftRow01 i.h (table01 (cls i) (some (-i.h+x,t))) =
    shiftRow01 i.h (blank01 (cls i))
  rw [table01,if_pos (by omega)]

theorem raw_high (i : Row) (x : ℤ) (t : Fin 4) (hx : i.h+12 < x) :
    raw i (some (x,t)) = shiftRow01 x (free01 t) := by
  change shiftRow01 i.h (table01 (cls i) (some (-i.h+x,t))) = shiftRow01 x (free01 t)
  rw [Join.table_free _ _ _ (by omega),shiftRow01_add,show i.h+(-i.h+x)=x by omega]

theorem G_low (i : Row) (x : ℤ) (t : Fin 4) (hx : x ≤ i.h-12) :
    G i (some (x,t)) = G i none := congrArg weights01 (raw_low i x t hx)

theorem G_high (i : Row) (x : ℤ) (t : Fin 4) (hx : i.h+12 < x) :
    G i (some (x,t)) = weights01 (shiftRow01 x (free01 t)) :=
  congrArg weights01 (raw_high i x t hx)

theorem min_level (i : Row) (a : Atm) (p : ℝ × Pt) (hp : p ∈ G i a) :
    i.h-2 ≤ p.2.1 := by
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
  have t := Join.minimum (cls i) (shiftAtm01 (-i.h) a) r hr
  change i.h-2 ≤ i.h+r.2.1
  omega

theorem high_level (i : Row) (x : ℤ) (t : Fin 4) (hx : i.h+12 < x)
    (p : ℝ × Pt) (hp : p ∈ G i (some (x,t))) : x-9 ≤ p.2.1 ∧ p.2.1 ≤ x+9 := by
  rw [G_high i x t hx] at hp
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
  have h := Join.free_span t r hr
  change x-9 ≤ x+r.2.1 ∧ x+r.2.1 ≤ x+9
  omega

theorem inc_low_right (i k : Row) (x : ℤ) (t : Fin 4) (a : Atm)
    (hik : i.h ≤ k.h) (hx : x ≤ i.h-12) :
    inc G join01 i k a (some (x,t)) = inc G join01 i k a none := by
  unfold inc
  rw [G_low k x t (by omega),G_low i x t hx]

theorem inc_low_left (i k : Row) (x : ℤ) (t : Fin 4) (b : Atm)
    (hik : i.h ≤ k.h) (hx : x ≤ i.h-12) :
    inc G join01 i k (some (x,t)) b = inc G join01 i k none b := by
  rw [inc_symm i k _ b,inc_low_right i k x t b hik hx,inc_symm i k none b]

theorem inc_high_right (i k : Row) (x : ℤ) (t : Fin 4) (a : Atm)
    (hik : i.h ≤ k.h) (hx : k.h+12 < x) :
    inc G join01 i k a (some (x,t)) = 0 := by
  unfold inc
  rw [G_high k x t hx,G_high i x t (by omega),sub_self]

theorem inc_high_left (i k : Row) (x : ℤ) (t : Fin 4) (b : Atm)
    (hik : i.h ≤ k.h) (hx : k.h+12 < x) :
    inc G join01 i k (some (x,t)) b = 0 := by
  rw [inc_symm i k _ b,inc_high_right i k x t b hik hx]

theorem s_low_left (i : Row) (x : ℤ) (t : Fin 4) (b : Atm) (hx : x ≤ i.h-12) :
    s01 i (some (x,t)) b = s01 i none b := by
  have h : slot01 i.h (some (x,t)) = slot01 i.h none := by
    simp only [slot01,if_pos (show x-i.h < -11 by omega)]
  unfold s01 correction01
  rw [h]

theorem s_low_right (i : Row) (x : ℤ) (t : Fin 4) (a : Atm) (hx : x ≤ i.h-12) :
    s01 i a (some (x,t)) = s01 i a none := by
  rw [s01_skew i _ a,s_low_left i x t a hx,s01_skew i none a]

theorem s_high_left (i : Row) (x : ℤ) (t : Fin 4) (b : Atm) (hx : i.h+13 < x) :
    s01 i (some (x,t)) b = 0 := by
  have h : slot01 i.h (some (x,t)) = 101 := by
    rw [slot01,if_neg (by omega),if_pos (by omega)]
  unfold s01 correction01
  rw [h]
  simp

theorem s_high_right (i : Row) (x : ℤ) (t : Fin 4) (a : Atm) (hx : i.h+13 < x) :
    s01 i a (some (x,t)) = 0 := by
  rw [s01_skew i _ a,s_high_left i x t a hx,neg_zero]

end EdenQuad.Clip
#print axioms EdenQuad.Clip.inc_shift
#print axioms EdenQuad.Clip.G_high
#print axioms EdenQuad.Clip.s_low_left
#print axioms EdenQuad.Clip.s_high_left
