import TiltGroups
import TiltLeadProof
import CapCompose
import GeoParallel
import CapWorld

namespace EdenMoment
open WideRoute EdenWorld
open EdenBatch (size)
open WideGeo (item target move rate adv arrival)
open EdenPay (entry)
open EdenCap (price)
set_option maxHeartbeats 2600000
set_option maxRecDepth 8192
set_option exponentiation.threshold 1024
noncomputable section

def potential (q : Table) (i : State) : ℝ := value (atWord q i.1.val) i.2.val

def validAt (q : Table) (i : State) : Prop :=
  Row (14/1000) (31441037/31250000) sites (potential q) i ∧
  430000000 ≤ price (atWord q i.1.val) i.2.val ∧ price (atWord q i.1.val) i.2.val ≤ 1390000000

theorem on_row {q : Table} {k x : Nat} (z : Packet q k x)
    (num : test k x (q k) z.result = true) (i : State)
    (u : Nat) (hu : u < size k) (ix : i.1.val = 2048*k+u) :
    validAt q i := by
  rw [test,Bool.and_eq_true] at num
  have hu' : u < 2048 := by unfold size at hu;split at hu <;> omega
  have a : item (block k) u = word i.1.val := by
    rw [ix]
    exact WideRoute.block_lane k u hu'
  have b : item (q k) u = atWord q i.1.val := by
    rw [ix, at_block _ _ _ hu']; rfl
  have bound := range_ok num.1 hu i.2.isLt
  rw [b] at bound
  refine ⟨?_,bound⟩
  let g := entry (groups x) u
  let d := entry (EdenMoment.columns z.result) u
  let old := entry (deliver x) u
  have which (j : ℕ) : ∃ t : Fin 13448351, j < 32 →
      word t.val = old j ∧ atWord q t.val = d j := by
    by_cases hj : j<32
    · have h := pair_part (s:=2048*j) (t:=2048) z.connection (by omega)
      obtain ⟨l,hl,e1,e2⟩ := h u hu'
      exact ⟨⟨l,hl⟩,fun _ ↦ ⟨e1,e2⟩⟩
    · exact ⟨0,fun h ↦ False.elim (hj h)⟩
  choose index onSlot using which
  let dest : ℕ → State := fun j ↦ (index j,⟨move (g j) i.2.val,WideGeo.move_lt ..⟩)
  obtain ⟨sep,geo⟩ := EdenCap.shapes_iff.mp (EdenCap.accept_iff.mp z.geometry).1
  have uniq : EdenCap.UniqueTargets 32 g := EdenCap.unique_of_columns sep geo hu
  have zero : ∀ j < 32, target (g j) = 0 → rate (g j) i.2.val = 0 :=
    fun j hj h ↦ WideGeo.zero_rate (geo j hj) hu h
  have price_checked : Paid (item (q k) u) 32 g d i.2.val :=
    drift_ok num.2 hu i.2.isLt
  rw [b] at price_checked
  let s := selected (atWord q i.1.val) 32 g d i.2.val
  have live {j : ℕ} (hj : j ∈ s) : j < 32 ∧ target (g j) ≠ 0 :=
    EdenCap.mem_active.mp (Finset.mem_filter.mp hj).1
  refine of_groups _ _ _ _ i s (fun j ↦ rate (g j) i.2.val) dest
    (fun j ↦ adv (g j)) (fun j ↦ arrival (g j)) ?_ ?_ ?_
  · apply (price_gain _ _ _ _ _ zero price_checked).trans
    apply le_of_eq
    apply Finset.sum_congr rfl
    intro j hj
    change (rate (g j) i.2.val:ℝ) * diff (atWord q i.1.val) (d j) (g j) i.2.val =
      (rate (g j) i.2.val:ℝ) * (value (atWord q i.1.val) i.2.val -
      value (atWord q (index j).val) (move (g j) i.2.val) / _)
    rw [diff,(onSlot j (live hj).1).2]
  · intro j l he
    obtain ⟨hj,nj⟩ := live j.property
    obtain ⟨hl,nl⟩ := live l.property
    exact Subtype.ext (uniq _ hj _ hl nj nl he)
  · intro j hj
    have slots : WideGeo.Slots (item (block k) u) (old j) (g j) i.2.val :=
      WideGeo.slots (geo j (live hj).1) hu i.2.isLt
    rw [a, ← (onSlot j (live hj).1).1] at slots
    exact slots

theorem all_valid {q : Table} (full : Complete q 0 6567) (i : State) : validAt q i := by
  have hk : i.1.val/2048 < 6567 := by omega
  have hi : i.1.val%2048 < size (i.1.val/2048) := by unfold size; split <;> omega
  obtain ⟨_,p,h⟩ := full _ (Nat.zero_le _) hk
  exact on_row p h i _ hi (by omega)

theorem rows_of_complete {q : Table} (full : Complete q 0 6567) :
    ∀ i, Row (14/1000) (31441037/31250000) sites (potential q) i :=
  fun i ↦ (all_valid full i).1

theorem range_of_complete {q : Table} (full : Complete q 0 6567) :
    ∀ i, 1 + (14/1000)*(430000000/1000000000) ≤ potential q i ∧
      potential q i ≤ 1 + (14/1000)*(1390000000/1000000000) := by
  intro i
  obtain ⟨a,b⟩ := (all_valid full i).2
  have lo : (430000000:ℝ) ≤ price (atWord q i.1.val) i.2.val := by exact_mod_cast a
  have hi : (price (atWord q i.1.val) i.2.val : ℝ) ≤ 1390000000 := by exact_mod_cast b
  unfold potential value
  constructor <;> linarith

end
end EdenMoment
#print axioms EdenMoment.all_valid
#print axioms EdenMoment.rows_of_complete
#print axioms EdenMoment.range_of_complete
