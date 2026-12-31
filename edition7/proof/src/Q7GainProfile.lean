import Q7GainFactor
import Q7ClipBase

/-! Anchor-normalized insertion laws. The same 416 words suffice for every
translation. Above the last central input the output is a free shift. -/
noncomputable section
namespace EdenQuad.Gain
open Paid Cash
set_option autoImplicit false
set_option maxHeartbeats 14000000
set_option maxRecDepth 12000

def localRow (u : Msk) (d : ℤ) (s : Fin 4) : Row01 :=
  shiftRow01 (-max d 0) (table01 u (some (d,s)))

def prof (t : ℕ) := localRow ⟨t/104%4, by omega⟩
  (((t%104/4:ℕ):ℤ)-12) ⟨t%4,by omega⟩

def index (u : Msk) (d : ℤ) (s : Fin 4) : ℕ :=
  104*u.val + 4*(d+12).toNat + s.val

theorem index_fields {u : Msk} {d : ℤ} (s : Fin 4) (h : -12 ≤ d) (hi : d ≤ 13) :
    index u d s < 416 ∧ (index u d s)/104%4 = u.val ∧
    ((index u d s%104/4:ℕ):ℤ)-12 = d ∧ index u d s%4 = s.val := by
  unfold index
  have x := s.isLt
  have y : u.val < 4 := u.isLt
  omega

theorem prof_index {u : Msk} {d : ℤ} (s : Fin 4) (h : -12 ≤ d) (hi : d ≤ 13) :
    prof (index u d s) = localRow u d s := by
  obtain ⟨_,a,b,c⟩ := index_fields (u := u) s h hi
  unfold prof
  rw [b]
  congr 1
  · exact Fin.ext a
  · exact Fin.ext c

theorem profile_bound (t : ℕ) :
    (prof t).length ≤ 96 ∧
    (∀ v ∈ prof t, -14 ≤ v.2.1 ∧ v.2.1 ≤ 9) ∧
    score01 (prof t) (fun v ↦ |v.1|) ≤ den01 := by
  let a := t%416
  have b : a<416 := Nat.mod_lt _ (by decide)
  have k : prof t = prof a := by
    dsimp only [prof,a]
    have e : t%416%104=t%104 := by omega
    congr 1
    · exact Fin.ext (by dsimp; omega)
    · rw [e]
    · exact Fin.ext (by dsimp; omega)
  rw [k]
  have z : ∀ i : Fin 416, (prof i).length ≤ 96 ∧
      (∀ v ∈ prof i, -14 ≤ v.2.1 ∧ v.2.1 ≤ 9) ∧
      score01 (prof i) (fun v ↦ |v.1|) ≤ den01 := by decide +kernel
  exact z ⟨a,b⟩

theorem unit_profile (t : ℕ) : mass01 (prof t) = den01 := by
  rw [prof,localRow,mass01_shift]
  exact (table01_safe _ _).1

def key (i : Row) (x : ℤ) (s : Fin 4) : ℕ :=
  index (cls i) (max (-12) (min (x-i.h) 13)) s

theorem key_lt (i : Row) (x : ℤ) (s : Fin 4) : key i x s < 416 :=
  (index_fields (u := cls i) (d := max (-12) (min (x-i.h) 13)) s
    (by omega) (by omega)).1

theorem actual (i : Row) (x : ℤ) (s : Fin 4) :
    raw i (some (x,s)) = shiftRow01 (max x i.h) (prof (key i x s)) := by
  rw [key,prof_index _ (by omega) (by omega),localRow,shiftRow01_add,raw,raw01]
  rw [show shiftAtm01 (-i.h) (some (x,s)) = some (x-i.h,s) by
    simp [shiftAtm01,sub_eq_neg_add]]
  by_cases h : 13 ≤ x-i.h
  · rw [show max (-12) (min (x-i.h) 13) = 13 by omega,
        Join.table_free _ _ _ (by omega),Join.table_free _ _ _ (by omega),
        shiftRow01_add,shiftRow01_add,show i.h+(x-i.h)=x by omega,
        show max x i.h + -max (13:ℤ) 0 + 13 = x by omega]
  by_cases l : x-i.h < -12
  · rw [show max (-12) (min (x-i.h) 13) = -12 by omega,
        show max x i.h + -max (-12:ℤ) 0 = i.h by omega,
        table01,if_pos (by omega),table01,if_pos (by decide)]
  rw [show max (-12) (min (x-i.h) 13) = x-i.h by omega,
      show max x i.h + -max (x-i.h) 0 = i.h by omega]

theorem act_row (i : Row) (x : ℤ) (s : Fin 4) (f : Atm → ℝ) :
    ap i (some (x,s)) f = act (weights01 (prof (key i x s)))
      (fun y ↦ f (shiftAtm01 (max x i.h) y)) := by
  change act (weights01 (raw i (some (x,s)))) f = _
  rw [actual,act_shiftRow01]

end EdenQuad.Gain
#print axioms EdenQuad.Gain.profile_bound
#print axioms EdenQuad.Gain.actual
