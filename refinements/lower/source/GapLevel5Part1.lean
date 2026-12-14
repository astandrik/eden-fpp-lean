import UpData5
import OtherData5
import GapViews

namespace Wide.Trace.Saved.K5
open EdenStencil EdenBaseFast
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

def edit_0 (t : Band) (mask i v1 w1 v2 w2 v3 w3 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else t.other j
  }

private theorem agree_0 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 v2 w2 v3 w3 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 0 1)
    (eqw1 : w1 = hi 1 1)
    (eqv2 : v2 = lo 0 2)
    (eqw2 : w2 = hi 2 2)
    (eqv3 : v3 = lo 0 3)
    (eqw3 : w3 = hi 3 3)
    : Same (bundle 5 0 x y mask lo hi bd) (edit_0 (bundle 5 0 x y mask lo hi bd) opt i v1 w1 v2 w2 v3 w3) 3 := by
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

noncomputable def fast_0 := edit_0 (canonical 5 0) (selection 5 0) i_5_0 u_5_1_1 o_5_1_1 u_5_2_2 o_5_2_2 u_5_3_3 o_5_3_3

theorem same_0 : Same (canonical 5 0) fast_0 (stop 5) :=
  agree_0 (band 5 0 LatticeNums.g5) (rimB 5 0 0 LatticeNums.g5 LatticeNums.u5) (selection 5 0)
    (fun q j ↦ upB 5 q j LatticeNums.g5)
    (fun q j ↦ raisedTopB 5 j (rimB 5 0 q LatticeNums.g5 LatticeNums.u5))
    (fun q j ↦ groupedB 5 q j 0 0)
    (selection 5 0) i_5_0 u_5_1_1 o_5_1_1 u_5_2_2 o_5_2_2 u_5_3_3 o_5_3_3
    rfl i_5_0_eq u_5_1_1_eq o_5_1_1_eq u_5_2_2_eq o_5_2_2_eq u_5_3_3_eq o_5_3_3_eq
#print axioms same_0

theorem part_0_0 : (run (part fast_0 0 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_0

theorem part_0_1 : (run (part fast_0 65536 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_1

theorem part_0_2 : (run (part fast_0 131072 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_2

theorem part_0_3 : (run (part fast_0 196608 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_3

theorem part_0_4 : (run (part fast_0 262144 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_4

theorem part_0_5 : (run (part fast_0 327680 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_5

theorem part_0_6 : (run (part fast_0 393216 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_6

theorem part_0_7 : (run (part fast_0 458752 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_7

theorem part_0_8 : (run (part fast_0 524288 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_8

theorem part_0_9 : (run (part fast_0 589824 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_9

theorem part_0_10 : (run (part fast_0 655360 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_10

theorem part_0_11 : (run (part fast_0 720896 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_11

theorem part_0_12 : (run (part fast_0 786432 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_12

theorem part_0_13 : (run (part fast_0 851968 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_13

theorem part_0_14 : (run (part fast_0 917504 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_14

theorem part_0_15 : (run (part fast_0 983040 65536) 3).ok = true := by
  decide +kernel
#print axioms part_0_15

theorem done_0 : Done (actual 5 0) (stop 5) := by
  rw [← canonical_eq]
  apply same_0.done
  apply done_of_parts (p:=65536) (count:=16) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_0_0
  | 1 => exact part_0_1
  | 2 => exact part_0_2
  | 3 => exact part_0_3
  | 4 => exact part_0_4
  | 5 => exact part_0_5
  | 6 => exact part_0_6
  | 7 => exact part_0_7
  | 8 => exact part_0_8
  | 9 => exact part_0_9
  | 10 => exact part_0_10
  | 11 => exact part_0_11
  | 12 => exact part_0_12
  | 13 => exact part_0_13
  | 14 => exact part_0_14
  | 15 => exact part_0_15
  | _+16 => omega
#print axioms done_0


end Wide.Trace.Saved.K5
