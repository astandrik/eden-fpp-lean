import GeoPhysical
import GeoSeparate

/-! A passing 640-bit group check supplies its declared number of distinct
physical arrows for every flag mask. An empty target supplies zero arrows. -/
namespace WideGeo
open EdenUpper
set_option maxHeartbeats 6000000

variable {s t g p d v x : Nat}

def directions (v x : Nat) : Finset (Fin 4) :=
  Finset.univ.filter fun d ↦ (arm v d.val &&& x) ≠ 0

theorem direction_count (v x : Nat) : (directions v x).card = quantity v x := by
  have flag_eq (a : Nat) : (if a ≠ 0 then 1 else 0) = flag a := by
    by_cases h : a = 0 <;> simp [h,flag]
  rw [directions,Finset.card_filter]
  simp only [Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty,Fin.val_zero,
    Fin.val_succ,flag_eq,Nat.reduceAdd]
  unfold quantity
  omega

def code (v d : Nat) := 4 * (arm v d).log2 + d

private theorem controls :
    ∀ p : Fin 78, ∀ d : Fin 4,
      let a := arm (2^p.val) d.val
      a = 0 ∨ (a = 2^a.log2 ∧ code (2^p.val) d.val < 260 ∧
        EdenBits.arrival (code (2^p.val) d.val) = p.val) := by
  decide +kernel

theorem clock {x g : Nat} {d : Fin 4}
    (hp : target g = 2^(target g).log2) (h : d ∈ directions (target g) x) :
    code (target g) d.val < 260 ∧
    (EdenFive.slot (code (target g) d.val)).site ∈ EdenFive.sites x ∧
    (EdenFive.slot (code (target g) d.val)).target = arrival g := by
  have nz : target g ≠ 0 := by
    exact hp.symm ▸ (Nat.two_pow_pos (target g).log2).ne'
  let j := (target g).log2
  have hj : j < 78 := (Nat.log2_lt nz).mpr (target_lt g)
  have cond : arm (target g) d.val = 0 ∨ (arm (target g) d.val = 2^(arm (target g) d.val).log2 ∧
      code (target g) d.val < 260 ∧ EdenBits.arrival (code (target g) d.val) = j) := by
    have u := controls ⟨j,hj⟩ d
    change target g = 2^j at hp
    rw [hp]
    exact u
  have e := (Finset.mem_filter.mp h).2
  obtain ⟨eq,lt,arrive⟩ := cond.resolve_left (by intro bad; exact e (by rw [bad,Nat.zero_and]))
  have bit : x.testBit (arm (target g) d.val).log2 = true := by
    rw [eq] at e
    exact hit_single.mp e
  have ix : code (target g) d.val / 4 = (arm (target g) d.val).log2 := by
    unfold code
    omega
  refine ⟨lt, EdenFive.source_ok _ _ lt ?_, ?_⟩
  · rw [Nat.testBit_eq_decide_div_mod_eq,decide_eq_true_eq] at bit
    rw [EdenFive.present,EdenBits.present,ix,Nat.shiftRight_eq_div_pow,beq_iff_eq]
    exact bit
  · rw [← EdenBits.arrival_address,arrive]
    rfl

theorem available_slots {s t g m : Nat} (ok : Good s t g) (live : target g ≠ 0) :
    Slots s t g m := by
  classical
  let A := directions (target g) (mask s m)
  have bound : rate g m ≤ Fintype.card ↥A := by
    rw [Fintype.card_coe]
    exact (rate_le ok live m).trans_eq (direction_count _ _).symm
  let fromFin := (Fintype.equivFin ↥A).symm
  let ix (e : Fin (rate g m)) := fromFin (Fin.castLE bound e)
  let d (e : Fin (rate g m)) := (ix e).val
  have inj : Function.Injective d := by
    intro e f eq
    have h : ix e = ix f := Subtype.ext eq
    exact Fin.ext (congrArg (fun v : Fin (Fintype.card ↥A) ↦ v.val) (fromFin.injective h))
  have use (e : Fin (rate g m)) := clock (ok.single live) (d := d e) (ix e).property
  refine ⟨fun e ↦ EdenFive.slot (code (target g) (d e).val),?_,
    fun e ↦ (use e).2.1,fun e ↦ (use e).2.2,fun e ↦ supplied ok live m (use e).2.2⟩
  intro e f eq
  have he := EdenFive.slot_inj (use e).1 (use f).1 eq
  apply inj
  apply Fin.ext
  unfold code at he
  omega

theorem slots {n src dst group i m : Nat} (ok : check n src dst group = true)
    (hi : i < n) (_hm : m < 8) :
    Slots (item src i) (item dst i) (item group i) m := by
  by_cases live : target (item group i) ≠ 0
  · exact available_slots (good_item ok hi) live
  have h := zero_rate (m:=m) ok hi (not_ne_iff.mp live)
  unfold Slots
  rw [h]
  exact ⟨Fin.elim0,fun e ↦ Fin.elim0 e,fun e ↦ Fin.elim0 e,fun e ↦ Fin.elim0 e,
    fun e ↦ Fin.elim0 e⟩

end WideGeo
#check WideGeo.slots
#print axioms WideGeo.direction_count
#print axioms WideGeo.clock
#print axioms WideGeo.available_slots
#print axioms WideGeo.slots
#print axioms WideGeo.zero_rate
#print axioms WideGeo.separate_ok
