import UpData5
import OtherData5
import GapViews

namespace Wide.Trace.Saved.K5
open EdenStencil EdenBaseFast
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

def edit_3 (t : Band) (mask i v1 w1 v2 w2 v3 w3 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else t.other j
  }

private theorem agree_3 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 v2 w2 v3 w3 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 2 1)
    (eqw1 : w1 = hi 3 1)
    (eqv2 : v2 = lo 1 2)
    (eqw2 : w2 = hi 3 2)
    (eqv3 : v3 = lo 0 3)
    (eqw3 : w3 = hi 3 3)
    : Same (bundle 5 3 x y mask lo hi bd) (edit_3 (bundle 5 3 x y mask lo hi bd) opt i v1 w1 v2 w2 v3 w3) 3 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | _+4 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | _+4 => omega
  · exact fun _ _ _ ↦ rfl

noncomputable def fast_3 := edit_3 (canonical 5 3) active_5 i_5_3 u_5_1_3 o_5_1_3 u_5_2_3 o_5_2_3 u_5_3_3 o_5_3_3

theorem same_3 : Same (canonical 5 3) fast_3 (stop 5) :=
  agree_3 (band 5 3 LatticeNums.g5) (rimB 5 3 0 LatticeNums.g5 LatticeNums.u5) (selection 5 3)
    (fun q j ↦ upB 5 q j LatticeNums.g5)
    (fun q j ↦ raisedTopB 5 j (rimB 5 0 q LatticeNums.g5 LatticeNums.u5))
    (fun q j ↦ groupedB 5 q j 0 0)
    active_5 i_5_3 u_5_1_3 o_5_1_3 u_5_2_3 o_5_2_3 u_5_3_3 o_5_3_3
    active_5_eq i_5_3_eq u_5_1_3_eq o_5_1_3_eq u_5_2_3_eq o_5_2_3_eq u_5_3_3_eq o_5_3_3_eq
#print axioms same_3

theorem part_3_0 : (run (part fast_3 0 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_0

theorem part_3_1 : (run (part fast_3 65536 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_1

theorem part_3_2 : (run (part fast_3 131072 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_2

theorem part_3_3 : (run (part fast_3 196608 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_3

theorem part_3_4 : (run (part fast_3 262144 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_4

theorem part_3_5 : (run (part fast_3 327680 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_5

theorem part_3_6 : (run (part fast_3 393216 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_6

theorem part_3_7 : (run (part fast_3 458752 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_7

theorem part_3_8 : (run (part fast_3 524288 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_8

theorem part_3_9 : (run (part fast_3 589824 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_9

theorem part_3_10 : (run (part fast_3 655360 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_10

theorem part_3_11 : (run (part fast_3 720896 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_11

theorem part_3_12 : (run (part fast_3 786432 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_12

theorem part_3_13 : (run (part fast_3 851968 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_13

theorem part_3_14 : (run (part fast_3 917504 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_14

theorem part_3_15 : (run (part fast_3 983040 65536) 3).ok = true := by
  decide +kernel
#print axioms part_3_15

theorem done_3 : Done (actual 5 3) (stop 5) := by
  rw [← canonical_eq]
  apply same_3.done
  apply done_of_parts (p:=65536) (count:=16) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_3_0
  | 1 => exact part_3_1
  | 2 => exact part_3_2
  | 3 => exact part_3_3
  | 4 => exact part_3_4
  | 5 => exact part_3_5
  | 6 => exact part_3_6
  | 7 => exact part_3_7
  | 8 => exact part_3_8
  | 9 => exact part_3_9
  | 10 => exact part_3_10
  | 11 => exact part_3_11
  | 12 => exact part_3_12
  | 13 => exact part_3_13
  | 14 => exact part_3_14
  | 15 => exact part_3_15
  | _+16 => omega
#print axioms done_3


end Wide.Trace.Saved.K5
