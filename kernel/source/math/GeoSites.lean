import WideGeoOps
import FiveGeom

/-! A group contains one physical arrow for each distinct direction used.
All arrows in a group have a common arrival in the extended old frame. -/
namespace WideGeo
open EdenUpper

def sites (s m : Nat) := EdenFive.sites (mask s m)

def arrival (g : Nat) : Address := EdenBits.address (target g).log2

def Slots (s t g m : Nat) : Prop :=
  ∃ f : Fin (rate g m) → Slot,
    Function.Injective f ∧ (∀ e, (f e).site ∈ sites s m) ∧
    (∀ e, (f e).target = arrival g) ∧
    ∀ e, Supplied (sites s m) (sites t (move g m)) (if adv g then 1 else 0) (f e)

theorem move_lt (g m : Nat) : move g m < 8 := by
  unfold move
  split <;> split <;> split <;> decide

theorem address_inj {a b : Nat} (h : EdenBits.address a = EdenBits.address b) : a = b := by
  have x := congrArg Prod.fst h
  have y := congrArg (fun z : Address ↦ z.2.val) h
  simp only [EdenBits.address,ZMod.val_natCast,Nat.mod_mod] at x y
  omega

theorem target_of_arrival {g h : Nat} (hg : target g = 2^(target g).log2)
    (hh : target h = 2^(target h).log2) (e : arrival g = arrival h) :
    target g = target h :=
  hg.trans ((congrArg (fun i ↦ (2:Nat)^i) (address_inj e)).trans hh.symm)

theorem flat_ok {s : Nat} (h : flat s = true) : ∀ b ∈ sites s 0, b.2 = 0 := by
  have eq : mask s 0 = base s := by simp [mask]
  rw [sites,eq]
  exact EdenFive.flat_ok _ h

end WideGeo
