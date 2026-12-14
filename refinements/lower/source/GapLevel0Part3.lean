import UpData0
import OtherData0
import CapData0
import GapViews

namespace Wide.Trace.Saved.K0
open EdenStencil EdenBaseFast
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

def edit_4 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 z5 v6 w6 z6 v7 w7 z7 v8 w8 v9 w9 v10 w10 v11 w11 v12 w12 v13 w13 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else if j = 9 then v9 else if j = 10 then v10 else if j = 11 then v11 else if j = 12 then v12 else if j = 13 then v13 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else if j = 9 then w9 else if j = 10 then w10 else if j = 11 then w11 else if j = 12 then w12 else if j = 13 then w13 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else if j = 5 then z5 else if j = 6 then z6 else if j = 7 then z7 else t.cap j
  }

private theorem agree_4 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 z5 v6 w6 z6 v7 w7 z7 v8 w8 v9 w9 v10 w10 v11 w11 v12 w12 v13 w13 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 4 1)
    (eqw1 : w1 = hi 5 1)
    (eqz1 : z1 = bd 4 1)
    (eqv2 : v2 = lo 4 2)
    (eqw2 : w2 = hi 6 2)
    (eqz2 : z2 = bd 4 2)
    (eqv3 : v3 = lo 4 3)
    (eqw3 : w3 = hi 7 3)
    (eqz3 : z3 = bd 4 3)
    (eqv4 : v4 = lo 4 4)
    (eqw4 : w4 = hi 8 4)
    (eqz4 : z4 = bd 4 4)
    (eqv5 : v5 = lo 4 5)
    (eqw5 : w5 = hi 9 5)
    (eqz5 : z5 = bd 3 5)
    (eqv6 : v6 = lo 4 6)
    (eqw6 : w6 = hi 10 6)
    (eqz6 : z6 = bd 2 6)
    (eqv7 : v7 = lo 4 7)
    (eqw7 : w7 = hi 11 7)
    (eqz7 : z7 = bd 1 7)
    (eqv8 : v8 = lo 4 8)
    (eqw8 : w8 = hi 12 8)
    (eqv9 : v9 = lo 4 9)
    (eqw9 : w9 = hi 13 9)
    (eqv10 : v10 = lo 3 10)
    (eqw10 : w10 = hi 13 10)
    (eqv11 : v11 = lo 2 11)
    (eqw11 : w11 = hi 13 11)
    (eqv12 : v12 = lo 1 12)
    (eqw12 : w12 = hi 13 12)
    (eqv13 : v13 = lo 0 13)
    (eqw13 : w13 = hi 13 13)
    : Same (bundle 0 4 x y mask lo hi bd) (edit_4 (bundle 0 4 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 z5 v6 w6 z6 v7 w7 z7 v8 w8 v9 w9 v10 w10 v11 w11 v12 w12 v13 w13) 13 := by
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

noncomputable def fast_4 := edit_4 (canonical 0 4) active_0 i_0_4 u_0_1_5 o_0_1_5 b_0_1_5 u_0_2_6 o_0_2_6 b_0_2_6 u_0_3_7 o_0_3_7 b_0_3_7 u_0_4_8 o_0_4_8 b_0_4_8 u_0_5_9 o_0_5_9 b_0_5_8 u_0_6_10 o_0_6_10 b_0_6_8 u_0_7_11 o_0_7_11 b_0_7_8 u_0_8_12 o_0_8_12 u_0_9_13 o_0_9_13 u_0_10_13 o_0_10_13 u_0_11_13 o_0_11_13 u_0_12_13 o_0_12_13 u_0_13_13 o_0_13_13

theorem same_4 : Same (canonical 0 4) fast_4 (stop 0) :=
  agree_4 (band 0 4 LatticeNums.g0) (rimB 0 4 0 LatticeNums.g0 LatticeNums.u0) (selection 0 4)
    (fun q j ↦ upB 0 q j LatticeNums.g0)
    (fun q j ↦ raisedTopB 0 j (rimB 0 0 q LatticeNums.g0 LatticeNums.u0))
    (fun q j ↦ groupedB 0 q j 0 LatticeNums.R1)
    active_0 i_0_4 u_0_1_5 o_0_1_5 b_0_1_5 u_0_2_6 o_0_2_6 b_0_2_6 u_0_3_7 o_0_3_7 b_0_3_7 u_0_4_8 o_0_4_8 b_0_4_8 u_0_5_9 o_0_5_9 b_0_5_8 u_0_6_10 o_0_6_10 b_0_6_8 u_0_7_11 o_0_7_11 b_0_7_8 u_0_8_12 o_0_8_12 u_0_9_13 o_0_9_13 u_0_10_13 o_0_10_13 u_0_11_13 o_0_11_13 u_0_12_13 o_0_12_13 u_0_13_13 o_0_13_13
    active_0_eq i_0_4_eq u_0_1_5_eq o_0_1_5_eq b_0_1_5_eq u_0_2_6_eq o_0_2_6_eq b_0_2_6_eq u_0_3_7_eq o_0_3_7_eq b_0_3_7_eq u_0_4_8_eq o_0_4_8_eq b_0_4_8_eq u_0_5_9_eq o_0_5_9_eq b_0_5_8_eq u_0_6_10_eq o_0_6_10_eq b_0_6_8_eq u_0_7_11_eq o_0_7_11_eq b_0_7_8_eq u_0_8_12_eq o_0_8_12_eq u_0_9_13_eq o_0_9_13_eq u_0_10_13_eq o_0_10_13_eq u_0_11_13_eq o_0_11_13_eq u_0_12_13_eq o_0_12_13_eq u_0_13_13_eq o_0_13_13_eq
#print axioms same_4

theorem part_4_0 : (run (part fast_4 0 76832) 13).ok = true := by
  decide +kernel
#print axioms part_4_0

theorem part_4_1 : (run (part fast_4 76832 76832) 13).ok = true := by
  decide +kernel
#print axioms part_4_1

theorem part_4_2 : (run (part fast_4 153664 76832) 13).ok = true := by
  decide +kernel
#print axioms part_4_2

theorem part_4_3 : (run (part fast_4 230496 76832) 13).ok = true := by
  decide +kernel
#print axioms part_4_3

theorem part_4_4 : (run (part fast_4 307328 76832) 13).ok = true := by
  decide +kernel
#print axioms part_4_4

theorem part_4_5 : (run (part fast_4 384160 76832) 13).ok = true := by
  decide +kernel
#print axioms part_4_5

theorem part_4_6 : (run (part fast_4 460992 76832) 13).ok = true := by
  decide +kernel
#print axioms part_4_6

theorem done_4 : Done (actual 0 4) (stop 0) := by
  rw [← canonical_eq]
  apply same_4.done
  apply done_of_parts (p:=76832) (count:=7) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_4_0
  | 1 => exact part_4_1
  | 2 => exact part_4_2
  | 3 => exact part_4_3
  | 4 => exact part_4_4
  | 5 => exact part_4_5
  | 6 => exact part_4_6
  | _+7 => omega
#print axioms done_4


def edit_5 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 z5 v6 w6 z6 v7 w7 z7 v8 w8 v9 w9 v10 w10 v11 w11 v12 w12 v13 w13 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else if j = 9 then v9 else if j = 10 then v10 else if j = 11 then v11 else if j = 12 then v12 else if j = 13 then v13 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else if j = 9 then w9 else if j = 10 then w10 else if j = 11 then w11 else if j = 12 then w12 else if j = 13 then w13 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else if j = 5 then z5 else if j = 6 then z6 else if j = 7 then z7 else t.cap j
  }

private theorem agree_5 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 z5 v6 w6 z6 v7 w7 z7 v8 w8 v9 w9 v10 w10 v11 w11 v12 w12 v13 w13 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 5 1)
    (eqw1 : w1 = hi 6 1)
    (eqz1 : z1 = bd 5 1)
    (eqv2 : v2 = lo 5 2)
    (eqw2 : w2 = hi 7 2)
    (eqz2 : z2 = bd 5 2)
    (eqv3 : v3 = lo 5 3)
    (eqw3 : w3 = hi 8 3)
    (eqz3 : z3 = bd 5 3)
    (eqv4 : v4 = lo 5 4)
    (eqw4 : w4 = hi 9 4)
    (eqz4 : z4 = bd 4 4)
    (eqv5 : v5 = lo 5 5)
    (eqw5 : w5 = hi 10 5)
    (eqz5 : z5 = bd 3 5)
    (eqv6 : v6 = lo 5 6)
    (eqw6 : w6 = hi 11 6)
    (eqz6 : z6 = bd 2 6)
    (eqv7 : v7 = lo 5 7)
    (eqw7 : w7 = hi 12 7)
    (eqz7 : z7 = bd 1 7)
    (eqv8 : v8 = lo 5 8)
    (eqw8 : w8 = hi 13 8)
    (eqv9 : v9 = lo 4 9)
    (eqw9 : w9 = hi 13 9)
    (eqv10 : v10 = lo 3 10)
    (eqw10 : w10 = hi 13 10)
    (eqv11 : v11 = lo 2 11)
    (eqw11 : w11 = hi 13 11)
    (eqv12 : v12 = lo 1 12)
    (eqw12 : w12 = hi 13 12)
    (eqv13 : v13 = lo 0 13)
    (eqw13 : w13 = hi 13 13)
    : Same (bundle 0 5 x y mask lo hi bd) (edit_5 (bundle 0 5 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 z5 v6 w6 z6 v7 w7 z7 v8 w8 v9 w9 v10 w10 v11 w11 v12 w12 v13 w13) 13 := by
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

noncomputable def fast_5 := edit_5 (canonical 0 5) active_0 i_0_5 u_0_1_6 o_0_1_6 b_0_1_6 u_0_2_7 o_0_2_7 b_0_2_7 u_0_3_8 o_0_3_8 b_0_3_8 u_0_4_9 o_0_4_9 b_0_4_8 u_0_5_10 o_0_5_10 b_0_5_8 u_0_6_11 o_0_6_11 b_0_6_8 u_0_7_12 o_0_7_12 b_0_7_8 u_0_8_13 o_0_8_13 u_0_9_13 o_0_9_13 u_0_10_13 o_0_10_13 u_0_11_13 o_0_11_13 u_0_12_13 o_0_12_13 u_0_13_13 o_0_13_13

theorem same_5 : Same (canonical 0 5) fast_5 (stop 0) :=
  agree_5 (band 0 5 LatticeNums.g0) (rimB 0 5 0 LatticeNums.g0 LatticeNums.u0) (selection 0 5)
    (fun q j ↦ upB 0 q j LatticeNums.g0)
    (fun q j ↦ raisedTopB 0 j (rimB 0 0 q LatticeNums.g0 LatticeNums.u0))
    (fun q j ↦ groupedB 0 q j 0 LatticeNums.R1)
    active_0 i_0_5 u_0_1_6 o_0_1_6 b_0_1_6 u_0_2_7 o_0_2_7 b_0_2_7 u_0_3_8 o_0_3_8 b_0_3_8 u_0_4_9 o_0_4_9 b_0_4_8 u_0_5_10 o_0_5_10 b_0_5_8 u_0_6_11 o_0_6_11 b_0_6_8 u_0_7_12 o_0_7_12 b_0_7_8 u_0_8_13 o_0_8_13 u_0_9_13 o_0_9_13 u_0_10_13 o_0_10_13 u_0_11_13 o_0_11_13 u_0_12_13 o_0_12_13 u_0_13_13 o_0_13_13
    active_0_eq i_0_5_eq u_0_1_6_eq o_0_1_6_eq b_0_1_6_eq u_0_2_7_eq o_0_2_7_eq b_0_2_7_eq u_0_3_8_eq o_0_3_8_eq b_0_3_8_eq u_0_4_9_eq o_0_4_9_eq b_0_4_8_eq u_0_5_10_eq o_0_5_10_eq b_0_5_8_eq u_0_6_11_eq o_0_6_11_eq b_0_6_8_eq u_0_7_12_eq o_0_7_12_eq b_0_7_8_eq u_0_8_13_eq o_0_8_13_eq u_0_9_13_eq o_0_9_13_eq u_0_10_13_eq o_0_10_13_eq u_0_11_13_eq o_0_11_13_eq u_0_12_13_eq o_0_12_13_eq u_0_13_13_eq o_0_13_13_eq
#print axioms same_5

theorem part_5_0 : (run (part fast_5 0 76832) 13).ok = true := by
  decide +kernel
#print axioms part_5_0

theorem part_5_1 : (run (part fast_5 76832 76832) 13).ok = true := by
  decide +kernel
#print axioms part_5_1

theorem part_5_2 : (run (part fast_5 153664 76832) 13).ok = true := by
  decide +kernel
#print axioms part_5_2

theorem part_5_3 : (run (part fast_5 230496 76832) 13).ok = true := by
  decide +kernel
#print axioms part_5_3

theorem part_5_4 : (run (part fast_5 307328 76832) 13).ok = true := by
  decide +kernel
#print axioms part_5_4

theorem part_5_5 : (run (part fast_5 384160 76832) 13).ok = true := by
  decide +kernel
#print axioms part_5_5

theorem part_5_6 : (run (part fast_5 460992 76832) 13).ok = true := by
  decide +kernel
#print axioms part_5_6

theorem done_5 : Done (actual 0 5) (stop 0) := by
  rw [← canonical_eq]
  apply same_5.done
  apply done_of_parts (p:=76832) (count:=7) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_5_0
  | 1 => exact part_5_1
  | 2 => exact part_5_2
  | 3 => exact part_5_3
  | 4 => exact part_5_4
  | 5 => exact part_5_5
  | 6 => exact part_5_6
  | _+7 => omega
#print axioms done_5


end Wide.Trace.Saved.K0
