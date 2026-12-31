import Q7SepSelect
import Q7SepReach
import Q7SepFitted

/-! A single chart is used by prices and contacts on both sides of the same face. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open Finset

open EdenSeven (Cut Chart Tree)
structure Ledger (b : Chart) : Prop where
  valid : Correct b.bank
  credit : Matches b.head K initG
  level : Matches b.high K chargeH

def Budget (p : ℕ) (i j : Row) := Matches p (2^97) (chargeI i j)
variable {b : Chart} {i j : Row} {d m n t p mask : ℕ} {z : ℤ} {u : Tree}

theorem budget {s : Four} (r : Ledger b) (h : Strips s (bonus i j)) :
    Budget (EdenSeven.price b.head b.bank s) i j := paidI r.credit r.valid h

theorem paid_left (hd : d ≤ 16) (cert : Ledger b)
    (price : Budget p (left d m) (right n)) (r : Cut)
    (good : EdenSeven.leftPass b p d mask r = true)
    (ht : t<416) (lo : -54 ≤ z) (hi : z ≤ 53) (mark : Marks mask t z)
    (o w v : ℕ) : onLeft d m n t z (picked d o w v r) := by
  have a := match_dot cert.valid (padded hd (ray_shape d r)) (by decide : (0:ℤ) ≤ 2^95)
    (fun x _ _ ↦ ray_limit d r x)
  have est := ((cert.level.mul (EdenSeven.small r)).add
    (Matches.mul price (EdenSeven.big r))).sub a
  have bound :
      |EdenSeven.small r| * K + |EdenSeven.big r| * 2^97 + 4*K*2^95 < 2^255 := by
    have h := small_lt r
    have g := big_lt r
    unfold K
    rw [abs_of_nonneg h.1,abs_of_nonneg g.1]
    omega
  have term := est.sign bound good ht lo hi mark
  rw [mul_comm (EdenSeven.small r),mul_comm (EdenSeven.big r)] at term
  exact sub_nonneg.mp term

theorem near_all (hd : d ≤ 16) (cert : Ledger b)
    (price : Budget p (left d m) (right n))
    (good : EdenSeven.everyCut (EdenSeven.leftPass b p d mask) u = true)
    (ht : t<416) (lo : -54 ≤ z) (hi : z ≤ 53) (mark : Marks mask t z)
    (o : ℕ) : ∀ r ∈ flat d o u, onLeft d m n t z r := by
  induction u generalizing o with
  | piece k w c =>
    intro r h
    rw [flat,List.mem_singleton] at h
    rw [h]
    exact paid_left hd cert price c good ht lo hi mark _ _ _
  | shift s a ih => exact ih good _
  | branch l s a ih il =>
    have h := Bool.and_eq_true_iff.mp good
    intro r e
    rw [flat,List.mem_append] at e
    exact e.elim (ih h.1 _ _) (il h.2 _ _)

theorem charges {d : ℕ} (safety : EdenSeven.guard u = true)
    {f : Cut → ℤ} (g : Ray → ℤ) (cap : ∀ r, |f r| ≤ 2^95)
    (rep : ∀ n w o r, g (picked d o n w r) = f r) :
    Matches (EdenSeven.emit f u) (2^107) (fun t z ↦ mix (flat d 0 u) t z g) := by
  obtain ⟨valid,ct⟩ := Bool.and_eq_true_iff.mp safety
  have a := fee_mix (o:=0) u valid g cap rep
  have e : EdenSeven.count u ≤ 4096 := of_decide_eq_true ct
  rw [Nat.mul_zero,Int.shiftLeft_zero] at a
  exact a.mono (by omega)

theorem paid_right (cert : Ledger b) (price : Budget p i j)
    (safe : EdenSeven.guard u = true)
    (good : EdenSeven.under u b p mask = true)
    (ht : t<416) (lo : -54 ≤ z) (hi : z ≤ 53) (mark : Marks mask t z)
    (d : ℕ) :
    mix (flat d 0 u) t z Ray.alpha ≤ chargeI i j t z ∧
    mix (flat d 0 u) t z Ray.delta ≤ chargeH t z := by
  have a := charges (d:=d) safe (f:=EdenSeven.small) Ray.alpha
    (fun r ↦ by rw [abs_le]; have := small_lt r;omega) (fun _ _ _ _ ↦ rfl)
  have h := charges (d:=d) safe (f:=EdenSeven.big) Ray.delta
    (fun r ↦ by rw [abs_le]; have := big_lt r;omega) (fun _ _ _ _ ↦ rfl)
  have r := Bool.and_eq_true_iff.mp good
  exact ⟨sub_nonneg.mp ((Matches.sub price a).sign (by decide) r.1 ht lo hi mark),
    sub_nonneg.mp ((cert.level.sub h).sign (by decide +kernel) r.2 ht lo hi mark)⟩

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.budget
#print axioms EdenQuad.GridFee.near_all
#print axioms EdenQuad.GridFee.paid_right
