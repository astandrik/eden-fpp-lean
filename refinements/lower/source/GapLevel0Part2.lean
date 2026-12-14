import UpData0
import OtherData0
import CapData0
import GapViews

namespace Wide.Trace.Saved.K0
open EdenStencil EdenBaseFast
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

def edit_2 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 z5 v6 w6 z6 v7 w7 z7 v8 w8 v9 w9 v10 w10 v11 w11 v12 w12 v13 w13 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else if j = 9 then v9 else if j = 10 then v10 else if j = 11 then v11 else if j = 12 then v12 else if j = 13 then v13 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else if j = 9 then w9 else if j = 10 then w10 else if j = 11 then w11 else if j = 12 then w12 else if j = 13 then w13 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else if j = 5 then z5 else if j = 6 then z6 else if j = 7 then z7 else t.cap j
  }

private theorem agree_2 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 z5 v6 w6 z6 v7 w7 z7 v8 w8 v9 w9 v10 w10 v11 w11 v12 w12 v13 w13 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 2 1)
    (eqw1 : w1 = hi 3 1)
    (eqz1 : z1 = bd 2 1)
    (eqv2 : v2 = lo 2 2)
    (eqw2 : w2 = hi 4 2)
    (eqz2 : z2 = bd 2 2)
    (eqv3 : v3 = lo 2 3)
    (eqw3 : w3 = hi 5 3)
    (eqz3 : z3 = bd 2 3)
    (eqv4 : v4 = lo 2 4)
    (eqw4 : w4 = hi 6 4)
    (eqz4 : z4 = bd 2 4)
    (eqv5 : v5 = lo 2 5)
    (eqw5 : w5 = hi 7 5)
    (eqz5 : z5 = bd 2 5)
    (eqv6 : v6 = lo 2 6)
    (eqw6 : w6 = hi 8 6)
    (eqz6 : z6 = bd 2 6)
    (eqv7 : v7 = lo 2 7)
    (eqw7 : w7 = hi 9 7)
    (eqz7 : z7 = bd 1 7)
    (eqv8 : v8 = lo 2 8)
    (eqw8 : w8 = hi 10 8)
    (eqv9 : v9 = lo 2 9)
    (eqw9 : w9 = hi 11 9)
    (eqv10 : v10 = lo 2 10)
    (eqw10 : w10 = hi 12 10)
    (eqv11 : v11 = lo 2 11)
    (eqw11 : w11 = hi 13 11)
    (eqv12 : v12 = lo 1 12)
    (eqw12 : w12 = hi 13 12)
    (eqv13 : v13 = lo 0 13)
    (eqw13 : w13 = hi 13 13)
    : Same (bundle 0 2 x y mask lo hi bd) (edit_2 (bundle 0 2 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 z5 v6 w6 z6 v7 w7 z7 v8 w8 v9 w9 v10 w10 v11 w11 v12 w12 v13 w13) 13 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | 5 => exact eqv5.symm
    | 6 => exact eqv6.symm
    | 7 => exact eqv7.symm
    | 8 => exact eqv8.symm
    | 9 => exact eqv9.symm
    | 10 => exact eqv10.symm
    | 11 => exact eqv11.symm
    | 12 => exact eqv12.symm
    | 13 => exact eqv13.symm
    | _+14 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | 5 => exact eqw5.symm
    | 6 => exact eqw6.symm
    | 7 => exact eqw7.symm
    | 8 => exact eqw8.symm
    | 9 => exact eqw9.symm
    | 10 => exact eqw10.symm
    | 11 => exact eqw11.symm
    | 12 => exact eqw12.symm
    | 13 => exact eqw13.symm
    | _+14 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact eqz4.symm
    | 5 => exact eqz5.symm
    | 6 => exact eqz6.symm
    | 7 => exact eqz7.symm
    | 8 => exact rfl
    | 9 => exact rfl
    | 10 => exact rfl
    | 11 => exact rfl
    | 12 => exact rfl
    | 13 => exact rfl
    | _+14 => omega

noncomputable def fast_2 := edit_2 (canonical 0 2) active_0 i_0_2 u_0_1_3 o_0_1_3 b_0_1_3 u_0_2_4 o_0_2_4 b_0_2_4 u_0_3_5 o_0_3_5 b_0_3_5 u_0_4_6 o_0_4_6 b_0_4_6 u_0_5_7 o_0_5_7 b_0_5_7 u_0_6_8 o_0_6_8 b_0_6_8 u_0_7_9 o_0_7_9 b_0_7_8 u_0_8_10 o_0_8_10 u_0_9_11 o_0_9_11 u_0_10_12 o_0_10_12 u_0_11_13 o_0_11_13 u_0_12_13 o_0_12_13 u_0_13_13 o_0_13_13

theorem same_2 : Same (canonical 0 2) fast_2 (stop 0) :=
  agree_2 (band 0 2 LatticeNums.g0) (rimB 0 2 0 LatticeNums.g0 LatticeNums.u0) (selection 0 2)
    (fun q j ↦ upB 0 q j LatticeNums.g0)
    (fun q j ↦ raisedTopB 0 j (rimB 0 0 q LatticeNums.g0 LatticeNums.u0))
    (fun q j ↦ groupedB 0 q j 0 LatticeNums.R1)
    active_0 i_0_2 u_0_1_3 o_0_1_3 b_0_1_3 u_0_2_4 o_0_2_4 b_0_2_4 u_0_3_5 o_0_3_5 b_0_3_5 u_0_4_6 o_0_4_6 b_0_4_6 u_0_5_7 o_0_5_7 b_0_5_7 u_0_6_8 o_0_6_8 b_0_6_8 u_0_7_9 o_0_7_9 b_0_7_8 u_0_8_10 o_0_8_10 u_0_9_11 o_0_9_11 u_0_10_12 o_0_10_12 u_0_11_13 o_0_11_13 u_0_12_13 o_0_12_13 u_0_13_13 o_0_13_13
    active_0_eq i_0_2_eq u_0_1_3_eq o_0_1_3_eq b_0_1_3_eq u_0_2_4_eq o_0_2_4_eq b_0_2_4_eq u_0_3_5_eq o_0_3_5_eq b_0_3_5_eq u_0_4_6_eq o_0_4_6_eq b_0_4_6_eq u_0_5_7_eq o_0_5_7_eq b_0_5_7_eq u_0_6_8_eq o_0_6_8_eq b_0_6_8_eq u_0_7_9_eq o_0_7_9_eq b_0_7_8_eq u_0_8_10_eq o_0_8_10_eq u_0_9_11_eq o_0_9_11_eq u_0_10_12_eq o_0_10_12_eq u_0_11_13_eq o_0_11_13_eq u_0_12_13_eq o_0_12_13_eq u_0_13_13_eq o_0_13_13_eq
#print axioms same_2

theorem part_2_0 : (run (part fast_2 0 76832) 13).ok = true := by
  decide +kernel
#print axioms part_2_0

theorem part_2_1 : (run (part fast_2 76832 76832) 13).ok = true := by
  decide +kernel
#print axioms part_2_1

theorem part_2_2 : (run (part fast_2 153664 76832) 13).ok = true := by
  decide +kernel
#print axioms part_2_2

theorem part_2_3 : (run (part fast_2 230496 76832) 13).ok = true := by
  decide +kernel
#print axioms part_2_3

theorem part_2_4 : (run (part fast_2 307328 76832) 13).ok = true := by
  decide +kernel
#print axioms part_2_4

theorem part_2_5 : (run (part fast_2 384160 76832) 13).ok = true := by
  decide +kernel
#print axioms part_2_5

theorem part_2_6 : (run (part fast_2 460992 76832) 13).ok = true := by
  decide +kernel
#print axioms part_2_6

theorem done_2 : Done (actual 0 2) (stop 0) := by
  rw [← canonical_eq]
  apply same_2.done
  apply done_of_parts (p:=76832) (count:=7) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_2_0
  | 1 => exact part_2_1
  | 2 => exact part_2_2
  | 3 => exact part_2_3
  | 4 => exact part_2_4
  | 5 => exact part_2_5
  | 6 => exact part_2_6
  | _+7 => omega
#print axioms done_2


def edit_3 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 z5 v6 w6 z6 v7 w7 z7 v8 w8 v9 w9 v10 w10 v11 w11 v12 w12 v13 w13 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else if j = 9 then v9 else if j = 10 then v10 else if j = 11 then v11 else if j = 12 then v12 else if j = 13 then v13 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else if j = 9 then w9 else if j = 10 then w10 else if j = 11 then w11 else if j = 12 then w12 else if j = 13 then w13 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else if j = 5 then z5 else if j = 6 then z6 else if j = 7 then z7 else t.cap j
  }

private theorem agree_3 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 z5 v6 w6 z6 v7 w7 z7 v8 w8 v9 w9 v10 w10 v11 w11 v12 w12 v13 w13 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 3 1)
    (eqw1 : w1 = hi 4 1)
    (eqz1 : z1 = bd 3 1)
    (eqv2 : v2 = lo 3 2)
    (eqw2 : w2 = hi 5 2)
    (eqz2 : z2 = bd 3 2)
    (eqv3 : v3 = lo 3 3)
    (eqw3 : w3 = hi 6 3)
    (eqz3 : z3 = bd 3 3)
    (eqv4 : v4 = lo 3 4)
    (eqw4 : w4 = hi 7 4)
    (eqz4 : z4 = bd 3 4)
    (eqv5 : v5 = lo 3 5)
    (eqw5 : w5 = hi 8 5)
    (eqz5 : z5 = bd 3 5)
    (eqv6 : v6 = lo 3 6)
    (eqw6 : w6 = hi 9 6)
    (eqz6 : z6 = bd 2 6)
    (eqv7 : v7 = lo 3 7)
    (eqw7 : w7 = hi 10 7)
    (eqz7 : z7 = bd 1 7)
    (eqv8 : v8 = lo 3 8)
    (eqw8 : w8 = hi 11 8)
    (eqv9 : v9 = lo 3 9)
    (eqw9 : w9 = hi 12 9)
    (eqv10 : v10 = lo 3 10)
    (eqw10 : w10 = hi 13 10)
    (eqv11 : v11 = lo 2 11)
    (eqw11 : w11 = hi 13 11)
    (eqv12 : v12 = lo 1 12)
    (eqw12 : w12 = hi 13 12)
    (eqv13 : v13 = lo 0 13)
    (eqw13 : w13 = hi 13 13)
    : Same (bundle 0 3 x y mask lo hi bd) (edit_3 (bundle 0 3 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 z5 v6 w6 z6 v7 w7 z7 v8 w8 v9 w9 v10 w10 v11 w11 v12 w12 v13 w13) 13 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | 5 => exact eqv5.symm
    | 6 => exact eqv6.symm
    | 7 => exact eqv7.symm
    | 8 => exact eqv8.symm
    | 9 => exact eqv9.symm
    | 10 => exact eqv10.symm
    | 11 => exact eqv11.symm
    | 12 => exact eqv12.symm
    | 13 => exact eqv13.symm
    | _+14 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | 5 => exact eqw5.symm
    | 6 => exact eqw6.symm
    | 7 => exact eqw7.symm
    | 8 => exact eqw8.symm
    | 9 => exact eqw9.symm
    | 10 => exact eqw10.symm
    | 11 => exact eqw11.symm
    | 12 => exact eqw12.symm
    | 13 => exact eqw13.symm
    | _+14 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact eqz4.symm
    | 5 => exact eqz5.symm
    | 6 => exact eqz6.symm
    | 7 => exact eqz7.symm
    | 8 => exact rfl
    | 9 => exact rfl
    | 10 => exact rfl
    | 11 => exact rfl
    | 12 => exact rfl
    | 13 => exact rfl
    | _+14 => omega

noncomputable def fast_3 := edit_3 (canonical 0 3) active_0 i_0_3 u_0_1_4 o_0_1_4 b_0_1_4 u_0_2_5 o_0_2_5 b_0_2_5 u_0_3_6 o_0_3_6 b_0_3_6 u_0_4_7 o_0_4_7 b_0_4_7 u_0_5_8 o_0_5_8 b_0_5_8 u_0_6_9 o_0_6_9 b_0_6_8 u_0_7_10 o_0_7_10 b_0_7_8 u_0_8_11 o_0_8_11 u_0_9_12 o_0_9_12 u_0_10_13 o_0_10_13 u_0_11_13 o_0_11_13 u_0_12_13 o_0_12_13 u_0_13_13 o_0_13_13

theorem same_3 : Same (canonical 0 3) fast_3 (stop 0) :=
  agree_3 (band 0 3 LatticeNums.g0) (rimB 0 3 0 LatticeNums.g0 LatticeNums.u0) (selection 0 3)
    (fun q j ↦ upB 0 q j LatticeNums.g0)
    (fun q j ↦ raisedTopB 0 j (rimB 0 0 q LatticeNums.g0 LatticeNums.u0))
    (fun q j ↦ groupedB 0 q j 0 LatticeNums.R1)
    active_0 i_0_3 u_0_1_4 o_0_1_4 b_0_1_4 u_0_2_5 o_0_2_5 b_0_2_5 u_0_3_6 o_0_3_6 b_0_3_6 u_0_4_7 o_0_4_7 b_0_4_7 u_0_5_8 o_0_5_8 b_0_5_8 u_0_6_9 o_0_6_9 b_0_6_8 u_0_7_10 o_0_7_10 b_0_7_8 u_0_8_11 o_0_8_11 u_0_9_12 o_0_9_12 u_0_10_13 o_0_10_13 u_0_11_13 o_0_11_13 u_0_12_13 o_0_12_13 u_0_13_13 o_0_13_13
    active_0_eq i_0_3_eq u_0_1_4_eq o_0_1_4_eq b_0_1_4_eq u_0_2_5_eq o_0_2_5_eq b_0_2_5_eq u_0_3_6_eq o_0_3_6_eq b_0_3_6_eq u_0_4_7_eq o_0_4_7_eq b_0_4_7_eq u_0_5_8_eq o_0_5_8_eq b_0_5_8_eq u_0_6_9_eq o_0_6_9_eq b_0_6_8_eq u_0_7_10_eq o_0_7_10_eq b_0_7_8_eq u_0_8_11_eq o_0_8_11_eq u_0_9_12_eq o_0_9_12_eq u_0_10_13_eq o_0_10_13_eq u_0_11_13_eq o_0_11_13_eq u_0_12_13_eq o_0_12_13_eq u_0_13_13_eq o_0_13_13_eq
#print axioms same_3

theorem part_3_0 : (run (part fast_3 0 76832) 13).ok = true := by
  decide +kernel
#print axioms part_3_0

theorem part_3_1 : (run (part fast_3 76832 76832) 13).ok = true := by
  decide +kernel
#print axioms part_3_1

theorem part_3_2 : (run (part fast_3 153664 76832) 13).ok = true := by
  decide +kernel
#print axioms part_3_2

theorem part_3_3 : (run (part fast_3 230496 76832) 13).ok = true := by
  decide +kernel
#print axioms part_3_3

theorem part_3_4 : (run (part fast_3 307328 76832) 13).ok = true := by
  decide +kernel
#print axioms part_3_4

theorem part_3_5 : (run (part fast_3 384160 76832) 13).ok = true := by
  decide +kernel
#print axioms part_3_5

theorem part_3_6 : (run (part fast_3 460992 76832) 13).ok = true := by
  decide +kernel
#print axioms part_3_6

theorem done_3 : Done (actual 0 3) (stop 0) := by
  rw [← canonical_eq]
  apply same_3.done
  apply done_of_parts (p:=76832) (count:=7) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_3_0
  | 1 => exact part_3_1
  | 2 => exact part_3_2
  | 3 => exact part_3_3
  | 4 => exact part_3_4
  | 5 => exact part_3_5
  | 6 => exact part_3_6
  | _+7 => omega
#print axioms done_3


end Wide.Trace.Saved.K0
