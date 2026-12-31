import Q7TriRate

/-! Compare prices leaf by leaf, retaining all the right-side inequalities
of the original Complete witness. An overlapping selector is allowed. -/
noncomputable section
namespace EdenQuad.Tri
open Paid Gain Cash GridFee
open EdenSeven (Cut Tree)
open EdenSeven.Reprice (Pay beam near far Overlay used)
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 9000000
set_option exponentiation.threshold 40000000

variable {alpha : Alpha} {tilt : Height} {i j : Row} {d t u mask : ℕ}
    {z w : ℤ} {L R : Pay} {s r : Tree}

theorem beam_cap (c : Cut) (k : Fin 6) :
    |beam c k| ≤ 2^95 := cost_cap 0 c k.val (by unfold cols;omega)

theorem beam_sign {a c : Cut} (hd : d ≤ 16) (h : Sheet alpha tilt i j L)
    (good : near d mask L a c = true)
    (ht : t < 416) (lo : -54 ≤ z) (hi : z ≤ 53) (mark : Marks mask t z) :
    push t z (extend d (EdenSeven.col d a)) ≤
      cross (lookup alpha tilt i j t z) (beam c) := by
  have hit := match_dot book_proved.valid (padded hd (ray_shape d a))
    (by decide : (0:ℤ) ≤ 2^95) (fun p _ _ ↦ ray_limit d a p)
  have one (k q : Fin 6) :
      Matches (L k * beam c q) (2^192)
        (fun t z ↦ lookup alpha tilt i j t z k * beam c q) := by
    rw [mul_comm]
    refine (((h k).mul (beam c q)).mono ?_).congr (fun _ _ _ _ _ ↦ mul_comm _ _)
    exact (mul_le_mul_of_nonneg_right (beam_cap c q) (by positivity : (0:ℤ) ≤ 2^97)).trans
      (by decide +kernel)
  have a1 := ((one 0 3).add (one 1 4)).add (one 2 5)
  have a2 := ((one 3 0).add (one 4 1)).add (one 5 2)
  exact sub_nonneg.mp (((a1.add a2).sub hit).sign (by decide +kernel) good ht lo hi mark)

theorem distribute {o n a b v : ℕ} (h : o+n ≤ size)
    (ha : EdenSeven.short n v = EdenSeven.short n a + EdenSeven.short n b)
    (hu : u<416) (lo : -54 ≤ w) (hi : w ≤ 53) :
    (digit 256 (patch o n v) (addr u w) : ℤ) =
      digit 256 (patch o n a) (addr u w) + (digit 256 (patch o n b) (addr u w) : ℤ) := by
  have e : (patch o n v:ℤ) = (patch o n a : ℤ) + patch o n b := by
    simp only [patch,ha,Nat.shiftLeft_eq,add_mul,Int.natCast_add]
  have l := (patch_match v h).reading (by decide +kernel) hu lo hi
  have g := ((patch_match a h).add (patch_match b h)).reading (by decide +kernel) hu lo hi
  rw [e] at l
  exact add_right_cancel (l.symm.trans g)

theorem mix_append (us vs : List Ray) (u : ℕ) (w : ℤ) (f : Ray → ℤ) :
    mix (us++vs) u w f = mix us u w f + mix vs u w f := by simp [mix]

theorem mix_single (a : Ray) (u : ℕ) (w : ℤ) (f : Ray → ℤ) :
    mix [a] u w f = a.select u w * f a := by simp [mix]

def payments (rs : List Ray) (u : ℕ) (w : ℤ) : Six :=
  fun k ↦ mix rs u w (fun x ↦ x.col k.val)

theorem preserve (hd : d ≤ 16) (h : Sheet alpha tilt i j L)
    (ok : Overlay (near d mask L) s r)
    (ht : t < 416) (lo : -54 ≤ z) (hi : z ≤ 53) (mark : Marks mask t z)
    (hu : u < 416) (low : -54 ≤ w) (up : w ≤ 53)
    {o : ℕ} (safe : EdenSeven.sane o s = true) :
    mix (flat d o s) u w (fun a ↦ push t z (extend d a.col)) ≤
      mix (flat 0 o r) u w (fun a ↦ cross (lookup alpha tilt i j t z) (fun k ↦ a.col k.val)) := by
  induction ok generalizing o with
  | leaf valid =>
    rw [flat,flat,mix_single,mix_single]
    exact mul_le_mul_of_nonneg_left (beam_sign hd h valid ht lo hi mark) (Int.natCast_nonneg _)
  | shift _ ih => exact ih safe
  | branch _ _ ih ig =>
    rw [flat,flat,mix_append,mix_append]
    rw [EdenSeven.sane,Bool.and_eq_true] at safe
    exact add_le_add (ih safe.1) (ig safe.2)
  | divide eq _ _ ih ig =>
    rw [flat,flat,mix_append,Nat.add_zero]
    refine le_trans ?_ (add_le_add (ih safe) (ig safe))
    simp only [flat,mix_single,picked]
    rw [distribute (of_decide_eq_true safe) eq hu low up,add_mul]

theorem push_mix (d t : ℕ) (z : ℤ) (rs : List Ray) (u : ℕ) (w : ℤ) :
    push t z (fun x ↦ mix rs u w (fun r ↦ extend d r.col x)) =
      mix rs u w (fun r ↦ push t z (extend d r.col)) := by
  induction rs with
  | nil => simp [mix,push_zero]
  | cons a rs ih =>
    simp only [mix_cons,push_add,push_mul]
    rw [ih]

theorem cross_mix (a : Six) (rs : List Ray) (u : ℕ) (w : ℤ) :
    mix rs u w (fun r ↦ cross a (fun k ↦ r.col k.val)) =
      cross a (payments rs u w) := by
  induction rs with
  | nil => simp [mix,payments,cross]
  | cons r rs ih =>
    rw [mix_cons,ih]
    simp only [payments,cross,mix_cons]
    ring

theorem cross_mono {a b c : Six} (h : ∀ k, 0 ≤ a k) (g : ∀ k, b k ≤ c k) :
    cross a b ≤ cross a c := by
  have k (i j : Fin 6) := mul_le_mul_of_nonneg_left (g j) (h i)
  exact add_le_add (add_le_add (add_le_add (k 0 3) (k 1 4)) (k 2 5))
    (add_le_add (add_le_add (k 3 0) (k 4 1)) (k 5 2))

theorem far_bound (h : Sheet alpha tilt i j R) (safe : EdenSeven.guard r = true)
    (good : far mask R r = true)
    (hu : u < 416) (lo : -54 ≤ w) (hi : w ≤ 53) (mark : Marks mask u w) :
    ∀ k, payments (flat 0 0 r) u w k ≤ lookup alpha tilt i j u w k := by
  have test : ∀ k, EdenSeven.screen mask (R k - used r k) = true := by
    simp only [far,Bool.and_eq_true] at good
    rcases good with ⟨⟨⟨⟨⟨a,b⟩,c⟩,d⟩,e⟩,f⟩
    intro k
    fin_cases k
    · exact a
    · exact b
    · exact c
    · exact d
    · exact e
    · exact f
  intro k
  have a := charges (d:=0) safe (f:=fun c ↦ beam c k) (fun e ↦ e.col k.val)
    (fun c ↦ beam_cap c k) (fun _ _ _ _ ↦ rfl)
  exact sub_nonneg.mp (((h k).sub a).sign (by decide +kernel) (test k) hu lo hi mark)

end EdenQuad.Tri
#print axioms EdenQuad.Tri.beam_sign
#print axioms EdenQuad.Tri.distribute
#print axioms EdenQuad.Tri.preserve
#print axioms EdenQuad.Tri.push_mix
#print axioms EdenQuad.Tri.cross_mix
#print axioms EdenQuad.Tri.far_bound

