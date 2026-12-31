import Q7TriInputs
import Q7TriPatch
import Q7SepFinish

/-! Read the six separately rounded components. The second and third
projected strips are certified before the outer projection is applied. -/
noncomputable section
namespace EdenQuad.Tri
open Paid Gain Cash GridFee
open EdenSeven.Reprice (Pay four pressed table)
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 9000000
set_option exponentiation.threshold 40000000

def Bounded (f : Pt → ℤ) := ∀ p, 0 ≤ f p ∧ f p ≤ K

def Base (alpha : Alpha) (v : ℕ) :=
  (v : ℤ) = headWords (fun t z ↦ first alpha (gate t z) (pin t z))

def End (tilt : Height) (x : ℤ) (v : ℕ) :=
  (v : ℤ) = headWords (fun t z ↦ tilt ((pin t z).1-x))

def Sheet (alpha : Alpha) (tilt : Height) (i j : Row) (v : Pay) :=
  ∀ c, Matches (v c) (2^97) (fun t z ↦ lookup alpha tilt i j t z c)

def Value (v : EdenSeven.Atlas) (f : Pt → ℤ) := Strips (four v) f

variable {alpha : Alpha} {tilt : Height} {i j : Row} {f : Pt → ℤ}

theorem Bounded.abs (h : Bounded f) (p : Pt) : |f p| ≤ K :=
  (abs_of_nonneg (h p).1).le.trans (h p).2

theorem Bounded.total (h : Bounded f) (t : ℕ) (z : ℤ) :
    0 ≤ push t z f ∧ push t z f ≤ K*K :=
  ⟨cost_nonneg t (fun _ _ ↦ (h _).1),
    (abs_le.mp (costBound (t:=t) (fun x ↦ f (GridFee.slide z x)) Kp.le (fun _ _ ↦ h.abs _))).2⟩

theorem Bounded.proj (h : Bounded f) (i : Row) :
    Bounded (fun p ↦ via i p f) := by
  intro p
  have e := h.total (key i p.1 p.2) (max p.1 i.h)
  exact ⟨Int.ediv_nonneg e.1 Kp.le,
    (Int.ediv_le_ediv Kp e.2).trans_eq (Int.mul_ediv_cancel _ Kp.ne')⟩

theorem Bounded.twice (h : Bounded f) (i : Row) : Bounded (second i f) := by
  intro p
  unfold second
  split
  · exact ⟨le_rfl,Kp.le⟩
  exact h.proj i p

theorem initial (h : DataOK alpha tilt) (i : Row) : Bounded (first alpha i) := by
  intro p
  have u := mul_le_mul (h.1 i p).2 (rad_le i.h.natAbs) (rad_bound _).1 Kp.le
  exact ⟨Int.ediv_nonneg (mul_nonneg (h.1 i p).1 (rad_bound _).1) Kp.le,
    (Int.ediv_le_ediv Kp u).trans_eq (Int.mul_ediv_cancel _ Kp.ne')⟩

theorem lookup_pos (h : DataOK alpha tilt) (i j : Row) (t : ℕ) (z : ℤ) (c : Fin 6) :
    0 ≤ lookup alpha tilt i j t z c := by
  have a (r : Row) : Bounded (alpha r) := h.1 r
  have b : Bounded (fun p ↦ tilt p.1) := fun _ ↦ h.2.2 _
  have e : Bounded (fun p ↦ tilt (p.1-j.h)) := fun _ ↦ h.2.2 _
  let l := gate t z
  let p := pin t z
  fin_cases c
  · exact (initial h l p).1
  · exact ((a i).proj l p).1
  · exact (((a j).twice i).proj l p).1
  · exact ((b.twice i).proj l p).1
  · exact (e.proj l p).1
  · exact (h.2.2 _).1

theorem Projected {x : EdenSeven.Atlas} (bound : Bounded f) (h : Value x f) :
    Matches (pressed x) (2^97) (fun t z ↦ via (gate t z) (pin t z) f) := by
  have a := match_dot book_proved.valid h Kp.le (fun p _ _ ↦ bound.abs p)
  have w := a.scale (by decide +kernel) (fun t _ z _ _ ↦
    ⟨(bound.total t z).1,(bound.total t z).2.trans_lt (by decide +kernel)⟩)
  have e : pressed x = (scaled (dot EdenSeven.book.bank (four x)) : ℤ) := by
    unfold pressed EdenSeven.price
    rw [mul_zero,zero_add]
    rfl
  rw [e]
  refine w.congr ?_
  intro t ht z _ _
  rw [via,(gate_idx ht z).1,(gate_idx ht z).2]
  rfl

def midway (v : EdenSeven.Atlas) (i : Row) (p : Pt) : ℤ :=
  if 53 < p.1 then 0
  else
    let w := (dot EdenSeven.book.bank (four v) + bias).toNat
    let k := addr (key i p.1 p.2) (max p.1 i.h)
    ((digit 256 w k : ℤ)-2^255)/K

theorem second_cert {x y : EdenSeven.Atlas} (bounded : Bounded f) (a : Value x f)
    (hi : -16 ≤ i.h ∧ i.h ≤ 0)
    (data : Value y (midway x i)) : Value y (second i f) := by
  have s := match_dot book_proved.valid a Kp.le (fun p _ _ ↦ bounded.abs p)
  intro c
  rw [data c,rowStrip,rowStrip,encode_eq,encode_eq]
  apply Finset.sum_congr rfl
  intro k hk
  have he := Finset.mem_range.mp hk
  let p : Pt := ((k:ℤ)-68,c)
  change midway x i p * _ = second i f p * _
  unfold midway second
  split
  · rfl
  next h =>
    have z := s.reading (by decide +kernel) (key_lt i p.1 p.2)
      (z:=max p.1 i.h) (by omega) (by omega)
    dsimp only
    rw [z,add_sub_cancel_right]
    rfl

theorem sheet_of_inputs {b h : ℕ} {x y u v : EdenSeven.Atlas}
    (ok : DataOK alpha tilt)
    (start : Base alpha b) (finish : End tilt i.h h)
    (one : Value x (alpha i)) (two : Value y (second i (alpha j)))
    (height : Value u (second i (fun p ↦ tilt p.1)))
    (next : Value v (fun p ↦ tilt (p.1-j.h))) :
    Sheet alpha tilt i j (table b h x y u v) := by
  have a (r : Row) : Bounded (alpha r) := ok.1 r
  have g : Bounded (fun p ↦ tilt p.1) := fun _ ↦ ok.2.2 _
  have e : Bounded (fun p ↦ tilt (p.1-j.h)) := fun _ ↦ ok.2.2 _
  have fst : Matches (b:ℤ) K (fun t z ↦ first alpha (gate t z) (pin t z)) := by
    rw [show (b:ℤ) = _ from start]
    exact head_spec _ (fun t z ↦ initial ok _ _)
  have lst : Matches (h:ℤ) K (fun t z ↦ tilt ((pin t z).1-i.h)) := by
    rw [show (h:ℤ) = _ from finish]
    exact head_spec _ (fun t z ↦ ok.2.2 _)
  intro c
  fin_cases c
  · exact fst.mono (by decide +kernel)
  · exact Projected (a i) one
  · exact Projected ((a j).twice i) two
  · exact Projected (g.twice i) height
  · exact Projected e next
  · exact lst.mono (by decide +kernel)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.lookup_pos
#print axioms EdenQuad.Tri.Projected
#print axioms EdenQuad.Tri.second_cert
#print axioms EdenQuad.Tri.sheet_of_inputs

