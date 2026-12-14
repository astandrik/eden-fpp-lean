import UpData1
import OtherData1
import CapData1
import GapViews

namespace Wide.Trace.Saved.K1
open EdenStencil EdenBaseFast
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

def edit_0 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else t.cap j
  }

private theorem agree_0 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 0 1)
    (eqw1 : w1 = hi 1 1)
    (eqz1 : z1 = bd 0 1)
    (eqv2 : v2 = lo 0 2)
    (eqw2 : w2 = hi 2 2)
    (eqz2 : z2 = bd 0 2)
    (eqv3 : v3 = lo 0 3)
    (eqw3 : w3 = hi 3 3)
    (eqz3 : z3 = bd 0 3)
    (eqv4 : v4 = lo 0 4)
    (eqw4 : w4 = hi 4 4)
    (eqz4 : z4 = bd 0 4)
    (eqv5 : v5 = lo 0 5)
    (eqw5 : w5 = hi 5 5)
    (eqv6 : v6 = lo 0 6)
    (eqw6 : w6 = hi 6 6)
    (eqv7 : v7 = lo 0 7)
    (eqw7 : w7 = hi 7 7)
    (eqv8 : v8 = lo 0 8)
    (eqw8 : w8 = hi 8 8)
    : Same (bundle 1 0 x y mask lo hi bd) (edit_0 (bundle 1 0 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8) 8 := by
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
    | _+9 => omega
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
    | _+9 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact eqz4.symm
    | 5 => exact rfl
    | 6 => exact rfl
    | 7 => exact rfl
    | 8 => exact rfl
    | _+9 => omega

noncomputable def fast_0 := edit_0 (canonical 1 0) (selection 1 0) i_1_0 u_1_1_1 o_1_1_1 b_1_1_1 u_1_2_2 o_1_2_2 b_1_2_2 u_1_3_3 o_1_3_3 b_1_3_3 u_1_4_4 o_1_4_4 b_1_4_4 u_1_5_5 o_1_5_5 u_1_6_6 o_1_6_6 u_1_7_7 o_1_7_7 u_1_8_8 o_1_8_8

theorem same_0 : Same (canonical 1 0) fast_0 (stop 1) :=
  agree_0 (band 1 0 LatticeNums.g1) (rimB 1 0 0 LatticeNums.g1 LatticeNums.u1) (selection 1 0)
    (fun q j ↦ upB 1 q j LatticeNums.g1)
    (fun q j ↦ raisedTopB 1 j (rimB 1 0 q LatticeNums.g1 LatticeNums.u1))
    (fun q j ↦ groupedB 1 q j 0 LatticeNums.R2)
    (selection 1 0) i_1_0 u_1_1_1 o_1_1_1 b_1_1_1 u_1_2_2 o_1_2_2 b_1_2_2 u_1_3_3 o_1_3_3 b_1_3_3 u_1_4_4 o_1_4_4 b_1_4_4 u_1_5_5 o_1_5_5 u_1_6_6 o_1_6_6 u_1_7_7 o_1_7_7 u_1_8_8 o_1_8_8
    rfl i_1_0_eq u_1_1_1_eq o_1_1_1_eq b_1_1_1_eq u_1_2_2_eq o_1_2_2_eq b_1_2_2_eq u_1_3_3_eq o_1_3_3_eq b_1_3_3_eq u_1_4_4_eq o_1_4_4_eq b_1_4_4_eq u_1_5_5_eq o_1_5_5_eq u_1_6_6_eq o_1_6_6_eq u_1_7_7_eq o_1_7_7_eq u_1_8_8_eq o_1_8_8_eq
#print axioms same_0

theorem part_0_0 : (run (part fast_0 0 177147) 8).ok = true := by
  decide +kernel
#print axioms part_0_0

theorem part_0_1 : (run (part fast_0 177147 177147) 8).ok = true := by
  decide +kernel
#print axioms part_0_1

theorem part_0_2 : (run (part fast_0 354294 177147) 8).ok = true := by
  decide +kernel
#print axioms part_0_2

theorem done_0 : Done (actual 1 0) (stop 1) := by
  rw [← canonical_eq]
  apply same_0.done
  apply done_of_parts (p:=177147) (count:=3) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_0_0
  | 1 => exact part_0_1
  | 2 => exact part_0_2
  | _+3 => omega
#print axioms done_0


def edit_1 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else t.cap j
  }

private theorem agree_1 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 1 1)
    (eqw1 : w1 = hi 2 1)
    (eqz1 : z1 = bd 1 1)
    (eqv2 : v2 = lo 1 2)
    (eqw2 : w2 = hi 3 2)
    (eqz2 : z2 = bd 1 2)
    (eqv3 : v3 = lo 1 3)
    (eqw3 : w3 = hi 4 3)
    (eqz3 : z3 = bd 1 3)
    (eqv4 : v4 = lo 1 4)
    (eqw4 : w4 = hi 5 4)
    (eqz4 : z4 = bd 1 4)
    (eqv5 : v5 = lo 1 5)
    (eqw5 : w5 = hi 6 5)
    (eqv6 : v6 = lo 1 6)
    (eqw6 : w6 = hi 7 6)
    (eqv7 : v7 = lo 1 7)
    (eqw7 : w7 = hi 8 7)
    (eqv8 : v8 = lo 0 8)
    (eqw8 : w8 = hi 8 8)
    : Same (bundle 1 1 x y mask lo hi bd) (edit_1 (bundle 1 1 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8) 8 := by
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
    | _+9 => omega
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
    | _+9 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact eqz4.symm
    | 5 => exact rfl
    | 6 => exact rfl
    | 7 => exact rfl
    | 8 => exact rfl
    | _+9 => omega

noncomputable def fast_1 := edit_1 (canonical 1 1) active_1 i_1_1 u_1_1_2 o_1_1_2 b_1_1_2 u_1_2_3 o_1_2_3 b_1_2_3 u_1_3_4 o_1_3_4 b_1_3_4 u_1_4_5 o_1_4_5 b_1_4_5 u_1_5_6 o_1_5_6 u_1_6_7 o_1_6_7 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8

theorem same_1 : Same (canonical 1 1) fast_1 (stop 1) :=
  agree_1 (band 1 1 LatticeNums.g1) (rimB 1 1 0 LatticeNums.g1 LatticeNums.u1) (selection 1 1)
    (fun q j ↦ upB 1 q j LatticeNums.g1)
    (fun q j ↦ raisedTopB 1 j (rimB 1 0 q LatticeNums.g1 LatticeNums.u1))
    (fun q j ↦ groupedB 1 q j 0 LatticeNums.R2)
    active_1 i_1_1 u_1_1_2 o_1_1_2 b_1_1_2 u_1_2_3 o_1_2_3 b_1_2_3 u_1_3_4 o_1_3_4 b_1_3_4 u_1_4_5 o_1_4_5 b_1_4_5 u_1_5_6 o_1_5_6 u_1_6_7 o_1_6_7 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8
    active_1_eq i_1_1_eq u_1_1_2_eq o_1_1_2_eq b_1_1_2_eq u_1_2_3_eq o_1_2_3_eq b_1_2_3_eq u_1_3_4_eq o_1_3_4_eq b_1_3_4_eq u_1_4_5_eq o_1_4_5_eq b_1_4_5_eq u_1_5_6_eq o_1_5_6_eq u_1_6_7_eq o_1_6_7_eq u_1_7_8_eq o_1_7_8_eq u_1_8_8_eq o_1_8_8_eq
#print axioms same_1

theorem part_1_0 : (run (part fast_1 0 177147) 8).ok = true := by
  decide +kernel
#print axioms part_1_0

theorem part_1_1 : (run (part fast_1 177147 177147) 8).ok = true := by
  decide +kernel
#print axioms part_1_1

theorem part_1_2 : (run (part fast_1 354294 177147) 8).ok = true := by
  decide +kernel
#print axioms part_1_2

theorem done_1 : Done (actual 1 1) (stop 1) := by
  rw [← canonical_eq]
  apply same_1.done
  apply done_of_parts (p:=177147) (count:=3) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_1_0
  | 1 => exact part_1_1
  | 2 => exact part_1_2
  | _+3 => omega
#print axioms done_1


def edit_2 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else t.cap j
  }

private theorem agree_2 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) (hm : opt = mask)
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
    (eqz4 : z4 = bd 1 4)
    (eqv5 : v5 = lo 2 5)
    (eqw5 : w5 = hi 7 5)
    (eqv6 : v6 = lo 2 6)
    (eqw6 : w6 = hi 8 6)
    (eqv7 : v7 = lo 1 7)
    (eqw7 : w7 = hi 8 7)
    (eqv8 : v8 = lo 0 8)
    (eqw8 : w8 = hi 8 8)
    : Same (bundle 1 2 x y mask lo hi bd) (edit_2 (bundle 1 2 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8) 8 := by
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
    | _+9 => omega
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
    | _+9 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact eqz4.symm
    | 5 => exact rfl
    | 6 => exact rfl
    | 7 => exact rfl
    | 8 => exact rfl
    | _+9 => omega

noncomputable def fast_2 := edit_2 (canonical 1 2) active_1 i_1_2 u_1_1_3 o_1_1_3 b_1_1_3 u_1_2_4 o_1_2_4 b_1_2_4 u_1_3_5 o_1_3_5 b_1_3_5 u_1_4_6 o_1_4_6 b_1_4_5 u_1_5_7 o_1_5_7 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8

theorem same_2 : Same (canonical 1 2) fast_2 (stop 1) :=
  agree_2 (band 1 2 LatticeNums.g1) (rimB 1 2 0 LatticeNums.g1 LatticeNums.u1) (selection 1 2)
    (fun q j ↦ upB 1 q j LatticeNums.g1)
    (fun q j ↦ raisedTopB 1 j (rimB 1 0 q LatticeNums.g1 LatticeNums.u1))
    (fun q j ↦ groupedB 1 q j 0 LatticeNums.R2)
    active_1 i_1_2 u_1_1_3 o_1_1_3 b_1_1_3 u_1_2_4 o_1_2_4 b_1_2_4 u_1_3_5 o_1_3_5 b_1_3_5 u_1_4_6 o_1_4_6 b_1_4_5 u_1_5_7 o_1_5_7 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8
    active_1_eq i_1_2_eq u_1_1_3_eq o_1_1_3_eq b_1_1_3_eq u_1_2_4_eq o_1_2_4_eq b_1_2_4_eq u_1_3_5_eq o_1_3_5_eq b_1_3_5_eq u_1_4_6_eq o_1_4_6_eq b_1_4_5_eq u_1_5_7_eq o_1_5_7_eq u_1_6_8_eq o_1_6_8_eq u_1_7_8_eq o_1_7_8_eq u_1_8_8_eq o_1_8_8_eq
#print axioms same_2

theorem part_2_0 : (run (part fast_2 0 177147) 8).ok = true := by
  decide +kernel
#print axioms part_2_0

theorem part_2_1 : (run (part fast_2 177147 177147) 8).ok = true := by
  decide +kernel
#print axioms part_2_1

theorem part_2_2 : (run (part fast_2 354294 177147) 8).ok = true := by
  decide +kernel
#print axioms part_2_2

theorem done_2 : Done (actual 1 2) (stop 1) := by
  rw [← canonical_eq]
  apply same_2.done
  apply done_of_parts (p:=177147) (count:=3) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_2_0
  | 1 => exact part_2_1
  | 2 => exact part_2_2
  | _+3 => omega
#print axioms done_2


def edit_3 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else t.cap j
  }

private theorem agree_3 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 3 1)
    (eqw1 : w1 = hi 4 1)
    (eqz1 : z1 = bd 3 1)
    (eqv2 : v2 = lo 3 2)
    (eqw2 : w2 = hi 5 2)
    (eqz2 : z2 = bd 3 2)
    (eqv3 : v3 = lo 3 3)
    (eqw3 : w3 = hi 6 3)
    (eqz3 : z3 = bd 2 3)
    (eqv4 : v4 = lo 3 4)
    (eqw4 : w4 = hi 7 4)
    (eqz4 : z4 = bd 1 4)
    (eqv5 : v5 = lo 3 5)
    (eqw5 : w5 = hi 8 5)
    (eqv6 : v6 = lo 2 6)
    (eqw6 : w6 = hi 8 6)
    (eqv7 : v7 = lo 1 7)
    (eqw7 : w7 = hi 8 7)
    (eqv8 : v8 = lo 0 8)
    (eqw8 : w8 = hi 8 8)
    : Same (bundle 1 3 x y mask lo hi bd) (edit_3 (bundle 1 3 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8) 8 := by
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
    | _+9 => omega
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
    | _+9 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact eqz4.symm
    | 5 => exact rfl
    | 6 => exact rfl
    | 7 => exact rfl
    | 8 => exact rfl
    | _+9 => omega

noncomputable def fast_3 := edit_3 (canonical 1 3) active_1 i_1_3 u_1_1_4 o_1_1_4 b_1_1_4 u_1_2_5 o_1_2_5 b_1_2_5 u_1_3_6 o_1_3_6 b_1_3_5 u_1_4_7 o_1_4_7 b_1_4_5 u_1_5_8 o_1_5_8 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8

theorem same_3 : Same (canonical 1 3) fast_3 (stop 1) :=
  agree_3 (band 1 3 LatticeNums.g1) (rimB 1 3 0 LatticeNums.g1 LatticeNums.u1) (selection 1 3)
    (fun q j ↦ upB 1 q j LatticeNums.g1)
    (fun q j ↦ raisedTopB 1 j (rimB 1 0 q LatticeNums.g1 LatticeNums.u1))
    (fun q j ↦ groupedB 1 q j 0 LatticeNums.R2)
    active_1 i_1_3 u_1_1_4 o_1_1_4 b_1_1_4 u_1_2_5 o_1_2_5 b_1_2_5 u_1_3_6 o_1_3_6 b_1_3_5 u_1_4_7 o_1_4_7 b_1_4_5 u_1_5_8 o_1_5_8 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8
    active_1_eq i_1_3_eq u_1_1_4_eq o_1_1_4_eq b_1_1_4_eq u_1_2_5_eq o_1_2_5_eq b_1_2_5_eq u_1_3_6_eq o_1_3_6_eq b_1_3_5_eq u_1_4_7_eq o_1_4_7_eq b_1_4_5_eq u_1_5_8_eq o_1_5_8_eq u_1_6_8_eq o_1_6_8_eq u_1_7_8_eq o_1_7_8_eq u_1_8_8_eq o_1_8_8_eq
#print axioms same_3

theorem part_3_0 : (run (part fast_3 0 177147) 8).ok = true := by
  decide +kernel
#print axioms part_3_0

theorem part_3_1 : (run (part fast_3 177147 177147) 8).ok = true := by
  decide +kernel
#print axioms part_3_1

theorem part_3_2 : (run (part fast_3 354294 177147) 8).ok = true := by
  decide +kernel
#print axioms part_3_2

theorem done_3 : Done (actual 1 3) (stop 1) := by
  rw [← canonical_eq]
  apply same_3.done
  apply done_of_parts (p:=177147) (count:=3) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_3_0
  | 1 => exact part_3_1
  | 2 => exact part_3_2
  | _+3 => omega
#print axioms done_3


def edit_4 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else t.cap j
  }

private theorem agree_4 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 4 1)
    (eqw1 : w1 = hi 5 1)
    (eqz1 : z1 = bd 4 1)
    (eqv2 : v2 = lo 4 2)
    (eqw2 : w2 = hi 6 2)
    (eqz2 : z2 = bd 3 2)
    (eqv3 : v3 = lo 4 3)
    (eqw3 : w3 = hi 7 3)
    (eqz3 : z3 = bd 2 3)
    (eqv4 : v4 = lo 4 4)
    (eqw4 : w4 = hi 8 4)
    (eqz4 : z4 = bd 1 4)
    (eqv5 : v5 = lo 3 5)
    (eqw5 : w5 = hi 8 5)
    (eqv6 : v6 = lo 2 6)
    (eqw6 : w6 = hi 8 6)
    (eqv7 : v7 = lo 1 7)
    (eqw7 : w7 = hi 8 7)
    (eqv8 : v8 = lo 0 8)
    (eqw8 : w8 = hi 8 8)
    : Same (bundle 1 4 x y mask lo hi bd) (edit_4 (bundle 1 4 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8) 8 := by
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
    | _+9 => omega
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
    | _+9 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact eqz4.symm
    | 5 => exact rfl
    | 6 => exact rfl
    | 7 => exact rfl
    | 8 => exact rfl
    | _+9 => omega

noncomputable def fast_4 := edit_4 (canonical 1 4) active_1 i_1_4 u_1_1_5 o_1_1_5 b_1_1_5 u_1_2_6 o_1_2_6 b_1_2_5 u_1_3_7 o_1_3_7 b_1_3_5 u_1_4_8 o_1_4_8 b_1_4_5 u_1_5_8 o_1_5_8 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8

theorem same_4 : Same (canonical 1 4) fast_4 (stop 1) :=
  agree_4 (band 1 4 LatticeNums.g1) (rimB 1 4 0 LatticeNums.g1 LatticeNums.u1) (selection 1 4)
    (fun q j ↦ upB 1 q j LatticeNums.g1)
    (fun q j ↦ raisedTopB 1 j (rimB 1 0 q LatticeNums.g1 LatticeNums.u1))
    (fun q j ↦ groupedB 1 q j 0 LatticeNums.R2)
    active_1 i_1_4 u_1_1_5 o_1_1_5 b_1_1_5 u_1_2_6 o_1_2_6 b_1_2_5 u_1_3_7 o_1_3_7 b_1_3_5 u_1_4_8 o_1_4_8 b_1_4_5 u_1_5_8 o_1_5_8 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8
    active_1_eq i_1_4_eq u_1_1_5_eq o_1_1_5_eq b_1_1_5_eq u_1_2_6_eq o_1_2_6_eq b_1_2_5_eq u_1_3_7_eq o_1_3_7_eq b_1_3_5_eq u_1_4_8_eq o_1_4_8_eq b_1_4_5_eq u_1_5_8_eq o_1_5_8_eq u_1_6_8_eq o_1_6_8_eq u_1_7_8_eq o_1_7_8_eq u_1_8_8_eq o_1_8_8_eq
#print axioms same_4

theorem part_4_0 : (run (part fast_4 0 177147) 8).ok = true := by
  decide +kernel
#print axioms part_4_0

theorem part_4_1 : (run (part fast_4 177147 177147) 8).ok = true := by
  decide +kernel
#print axioms part_4_1

theorem part_4_2 : (run (part fast_4 354294 177147) 8).ok = true := by
  decide +kernel
#print axioms part_4_2

theorem done_4 : Done (actual 1 4) (stop 1) := by
  rw [← canonical_eq]
  apply same_4.done
  apply done_of_parts (p:=177147) (count:=3) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_4_0
  | 1 => exact part_4_1
  | 2 => exact part_4_2
  | _+3 => omega
#print axioms done_4


def edit_5 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else t.cap j
  }

private theorem agree_5 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 5 1)
    (eqw1 : w1 = hi 6 1)
    (eqz1 : z1 = bd 4 1)
    (eqv2 : v2 = lo 5 2)
    (eqw2 : w2 = hi 7 2)
    (eqz2 : z2 = bd 3 2)
    (eqv3 : v3 = lo 5 3)
    (eqw3 : w3 = hi 8 3)
    (eqz3 : z3 = bd 2 3)
    (eqv4 : v4 = lo 4 4)
    (eqw4 : w4 = hi 8 4)
    (eqz4 : z4 = bd 1 4)
    (eqv5 : v5 = lo 3 5)
    (eqw5 : w5 = hi 8 5)
    (eqv6 : v6 = lo 2 6)
    (eqw6 : w6 = hi 8 6)
    (eqv7 : v7 = lo 1 7)
    (eqw7 : w7 = hi 8 7)
    (eqv8 : v8 = lo 0 8)
    (eqw8 : w8 = hi 8 8)
    : Same (bundle 1 5 x y mask lo hi bd) (edit_5 (bundle 1 5 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8) 8 := by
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
    | _+9 => omega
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
    | _+9 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact eqz4.symm
    | 5 => exact rfl
    | 6 => exact rfl
    | 7 => exact rfl
    | 8 => exact rfl
    | _+9 => omega

noncomputable def fast_5 := edit_5 (canonical 1 5) active_1 i_1_5 u_1_1_6 o_1_1_6 b_1_1_5 u_1_2_7 o_1_2_7 b_1_2_5 u_1_3_8 o_1_3_8 b_1_3_5 u_1_4_8 o_1_4_8 b_1_4_5 u_1_5_8 o_1_5_8 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8

theorem same_5 : Same (canonical 1 5) fast_5 (stop 1) :=
  agree_5 (band 1 5 LatticeNums.g1) (rimB 1 5 0 LatticeNums.g1 LatticeNums.u1) (selection 1 5)
    (fun q j ↦ upB 1 q j LatticeNums.g1)
    (fun q j ↦ raisedTopB 1 j (rimB 1 0 q LatticeNums.g1 LatticeNums.u1))
    (fun q j ↦ groupedB 1 q j 0 LatticeNums.R2)
    active_1 i_1_5 u_1_1_6 o_1_1_6 b_1_1_5 u_1_2_7 o_1_2_7 b_1_2_5 u_1_3_8 o_1_3_8 b_1_3_5 u_1_4_8 o_1_4_8 b_1_4_5 u_1_5_8 o_1_5_8 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8
    active_1_eq i_1_5_eq u_1_1_6_eq o_1_1_6_eq b_1_1_5_eq u_1_2_7_eq o_1_2_7_eq b_1_2_5_eq u_1_3_8_eq o_1_3_8_eq b_1_3_5_eq u_1_4_8_eq o_1_4_8_eq b_1_4_5_eq u_1_5_8_eq o_1_5_8_eq u_1_6_8_eq o_1_6_8_eq u_1_7_8_eq o_1_7_8_eq u_1_8_8_eq o_1_8_8_eq
#print axioms same_5

theorem part_5_0 : (run (part fast_5 0 177147) 8).ok = true := by
  decide +kernel
#print axioms part_5_0

theorem part_5_1 : (run (part fast_5 177147 177147) 8).ok = true := by
  decide +kernel
#print axioms part_5_1

theorem part_5_2 : (run (part fast_5 354294 177147) 8).ok = true := by
  decide +kernel
#print axioms part_5_2

theorem done_5 : Done (actual 1 5) (stop 1) := by
  rw [← canonical_eq]
  apply same_5.done
  apply done_of_parts (p:=177147) (count:=3) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_5_0
  | 1 => exact part_5_1
  | 2 => exact part_5_2
  | _+3 => omega
#print axioms done_5


def edit_6 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else t.cap j
  }

private theorem agree_6 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 6 1)
    (eqw1 : w1 = hi 7 1)
    (eqz1 : z1 = bd 4 1)
    (eqv2 : v2 = lo 6 2)
    (eqw2 : w2 = hi 8 2)
    (eqz2 : z2 = bd 3 2)
    (eqv3 : v3 = lo 5 3)
    (eqw3 : w3 = hi 8 3)
    (eqz3 : z3 = bd 2 3)
    (eqv4 : v4 = lo 4 4)
    (eqw4 : w4 = hi 8 4)
    (eqz4 : z4 = bd 1 4)
    (eqv5 : v5 = lo 3 5)
    (eqw5 : w5 = hi 8 5)
    (eqv6 : v6 = lo 2 6)
    (eqw6 : w6 = hi 8 6)
    (eqv7 : v7 = lo 1 7)
    (eqw7 : w7 = hi 8 7)
    (eqv8 : v8 = lo 0 8)
    (eqw8 : w8 = hi 8 8)
    : Same (bundle 1 6 x y mask lo hi bd) (edit_6 (bundle 1 6 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8) 8 := by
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
    | _+9 => omega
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
    | _+9 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact eqz4.symm
    | 5 => exact rfl
    | 6 => exact rfl
    | 7 => exact rfl
    | 8 => exact rfl
    | _+9 => omega

noncomputable def fast_6 := edit_6 (canonical 1 6) active_1 i_1_6 u_1_1_7 o_1_1_7 b_1_1_5 u_1_2_8 o_1_2_8 b_1_2_5 u_1_3_8 o_1_3_8 b_1_3_5 u_1_4_8 o_1_4_8 b_1_4_5 u_1_5_8 o_1_5_8 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8

theorem same_6 : Same (canonical 1 6) fast_6 (stop 1) :=
  agree_6 (band 1 6 LatticeNums.g1) (rimB 1 6 0 LatticeNums.g1 LatticeNums.u1) (selection 1 6)
    (fun q j ↦ upB 1 q j LatticeNums.g1)
    (fun q j ↦ raisedTopB 1 j (rimB 1 0 q LatticeNums.g1 LatticeNums.u1))
    (fun q j ↦ groupedB 1 q j 0 LatticeNums.R2)
    active_1 i_1_6 u_1_1_7 o_1_1_7 b_1_1_5 u_1_2_8 o_1_2_8 b_1_2_5 u_1_3_8 o_1_3_8 b_1_3_5 u_1_4_8 o_1_4_8 b_1_4_5 u_1_5_8 o_1_5_8 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8
    active_1_eq i_1_6_eq u_1_1_7_eq o_1_1_7_eq b_1_1_5_eq u_1_2_8_eq o_1_2_8_eq b_1_2_5_eq u_1_3_8_eq o_1_3_8_eq b_1_3_5_eq u_1_4_8_eq o_1_4_8_eq b_1_4_5_eq u_1_5_8_eq o_1_5_8_eq u_1_6_8_eq o_1_6_8_eq u_1_7_8_eq o_1_7_8_eq u_1_8_8_eq o_1_8_8_eq
#print axioms same_6

theorem part_6_0 : (run (part fast_6 0 177147) 8).ok = true := by
  decide +kernel
#print axioms part_6_0

theorem part_6_1 : (run (part fast_6 177147 177147) 8).ok = true := by
  decide +kernel
#print axioms part_6_1

theorem part_6_2 : (run (part fast_6 354294 177147) 8).ok = true := by
  decide +kernel
#print axioms part_6_2

theorem done_6 : Done (actual 1 6) (stop 1) := by
  rw [← canonical_eq]
  apply same_6.done
  apply done_of_parts (p:=177147) (count:=3) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_6_0
  | 1 => exact part_6_1
  | 2 => exact part_6_2
  | _+3 => omega
#print axioms done_6


def edit_7 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else t.cap j
  }

private theorem agree_7 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 7 1)
    (eqw1 : w1 = hi 8 1)
    (eqz1 : z1 = bd 4 1)
    (eqv2 : v2 = lo 6 2)
    (eqw2 : w2 = hi 8 2)
    (eqz2 : z2 = bd 3 2)
    (eqv3 : v3 = lo 5 3)
    (eqw3 : w3 = hi 8 3)
    (eqz3 : z3 = bd 2 3)
    (eqv4 : v4 = lo 4 4)
    (eqw4 : w4 = hi 8 4)
    (eqz4 : z4 = bd 1 4)
    (eqv5 : v5 = lo 3 5)
    (eqw5 : w5 = hi 8 5)
    (eqv6 : v6 = lo 2 6)
    (eqw6 : w6 = hi 8 6)
    (eqv7 : v7 = lo 1 7)
    (eqw7 : w7 = hi 8 7)
    (eqv8 : v8 = lo 0 8)
    (eqw8 : w8 = hi 8 8)
    : Same (bundle 1 7 x y mask lo hi bd) (edit_7 (bundle 1 7 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8) 8 := by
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
    | _+9 => omega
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
    | _+9 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact eqz4.symm
    | 5 => exact rfl
    | 6 => exact rfl
    | 7 => exact rfl
    | 8 => exact rfl
    | _+9 => omega

noncomputable def fast_7 := edit_7 (canonical 1 7) active_1 i_1_7 u_1_1_8 o_1_1_8 b_1_1_5 u_1_2_8 o_1_2_8 b_1_2_5 u_1_3_8 o_1_3_8 b_1_3_5 u_1_4_8 o_1_4_8 b_1_4_5 u_1_5_8 o_1_5_8 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8

theorem same_7 : Same (canonical 1 7) fast_7 (stop 1) :=
  agree_7 (band 1 7 LatticeNums.g1) (rimB 1 7 0 LatticeNums.g1 LatticeNums.u1) (selection 1 7)
    (fun q j ↦ upB 1 q j LatticeNums.g1)
    (fun q j ↦ raisedTopB 1 j (rimB 1 0 q LatticeNums.g1 LatticeNums.u1))
    (fun q j ↦ groupedB 1 q j 0 LatticeNums.R2)
    active_1 i_1_7 u_1_1_8 o_1_1_8 b_1_1_5 u_1_2_8 o_1_2_8 b_1_2_5 u_1_3_8 o_1_3_8 b_1_3_5 u_1_4_8 o_1_4_8 b_1_4_5 u_1_5_8 o_1_5_8 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8
    active_1_eq i_1_7_eq u_1_1_8_eq o_1_1_8_eq b_1_1_5_eq u_1_2_8_eq o_1_2_8_eq b_1_2_5_eq u_1_3_8_eq o_1_3_8_eq b_1_3_5_eq u_1_4_8_eq o_1_4_8_eq b_1_4_5_eq u_1_5_8_eq o_1_5_8_eq u_1_6_8_eq o_1_6_8_eq u_1_7_8_eq o_1_7_8_eq u_1_8_8_eq o_1_8_8_eq
#print axioms same_7

theorem part_7_0 : (run (part fast_7 0 177147) 8).ok = true := by
  decide +kernel
#print axioms part_7_0

theorem part_7_1 : (run (part fast_7 177147 177147) 8).ok = true := by
  decide +kernel
#print axioms part_7_1

theorem part_7_2 : (run (part fast_7 354294 177147) 8).ok = true := by
  decide +kernel
#print axioms part_7_2

theorem done_7 : Done (actual 1 7) (stop 1) := by
  rw [← canonical_eq]
  apply same_7.done
  apply done_of_parts (p:=177147) (count:=3) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_7_0
  | 1 => exact part_7_1
  | 2 => exact part_7_2
  | _+3 => omega
#print axioms done_7


def edit_8 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else if j = 6 then v6 else if j = 7 then v7 else if j = 8 then v8 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else if j = 6 then w6 else if j = 7 then w7 else if j = 8 then w8 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else if j = 4 then z4 else t.cap j
  }

private theorem agree_8 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 7 1)
    (eqw1 : w1 = hi 8 1)
    (eqz1 : z1 = bd 4 1)
    (eqv2 : v2 = lo 6 2)
    (eqw2 : w2 = hi 8 2)
    (eqz2 : z2 = bd 3 2)
    (eqv3 : v3 = lo 5 3)
    (eqw3 : w3 = hi 8 3)
    (eqz3 : z3 = bd 2 3)
    (eqv4 : v4 = lo 4 4)
    (eqw4 : w4 = hi 8 4)
    (eqz4 : z4 = bd 1 4)
    (eqv5 : v5 = lo 3 5)
    (eqw5 : w5 = hi 8 5)
    (eqv6 : v6 = lo 2 6)
    (eqw6 : w6 = hi 8 6)
    (eqv7 : v7 = lo 1 7)
    (eqw7 : w7 = hi 8 7)
    (eqv8 : v8 = lo 0 8)
    (eqw8 : w8 = hi 8 8)
    : Same (bundle 1 8 x y mask lo hi bd) (edit_8 (bundle 1 8 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 z4 v5 w5 v6 w6 v7 w7 v8 w8) 8 := by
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
    | _+9 => omega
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
    | _+9 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact eqz4.symm
    | 5 => exact rfl
    | 6 => exact rfl
    | 7 => exact rfl
    | 8 => exact rfl
    | _+9 => omega

noncomputable def fast_8 := edit_8 (canonical 1 8) active_1 i_1_8 u_1_1_8 o_1_1_8 b_1_1_5 u_1_2_8 o_1_2_8 b_1_2_5 u_1_3_8 o_1_3_8 b_1_3_5 u_1_4_8 o_1_4_8 b_1_4_5 u_1_5_8 o_1_5_8 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8

theorem same_8 : Same (canonical 1 8) fast_8 (stop 1) :=
  agree_8 (band 1 8 LatticeNums.g1) (rimB 1 8 0 LatticeNums.g1 LatticeNums.u1) (selection 1 8)
    (fun q j ↦ upB 1 q j LatticeNums.g1)
    (fun q j ↦ raisedTopB 1 j (rimB 1 0 q LatticeNums.g1 LatticeNums.u1))
    (fun q j ↦ groupedB 1 q j 0 LatticeNums.R2)
    active_1 i_1_8 u_1_1_8 o_1_1_8 b_1_1_5 u_1_2_8 o_1_2_8 b_1_2_5 u_1_3_8 o_1_3_8 b_1_3_5 u_1_4_8 o_1_4_8 b_1_4_5 u_1_5_8 o_1_5_8 u_1_6_8 o_1_6_8 u_1_7_8 o_1_7_8 u_1_8_8 o_1_8_8
    active_1_eq i_1_8_eq u_1_1_8_eq o_1_1_8_eq b_1_1_5_eq u_1_2_8_eq o_1_2_8_eq b_1_2_5_eq u_1_3_8_eq o_1_3_8_eq b_1_3_5_eq u_1_4_8_eq o_1_4_8_eq b_1_4_5_eq u_1_5_8_eq o_1_5_8_eq u_1_6_8_eq o_1_6_8_eq u_1_7_8_eq o_1_7_8_eq u_1_8_8_eq o_1_8_8_eq
#print axioms same_8

theorem part_8_0 : (run (part fast_8 0 177147) 8).ok = true := by
  decide +kernel
#print axioms part_8_0

theorem part_8_1 : (run (part fast_8 177147 177147) 8).ok = true := by
  decide +kernel
#print axioms part_8_1

theorem part_8_2 : (run (part fast_8 354294 177147) 8).ok = true := by
  decide +kernel
#print axioms part_8_2

theorem done_8 : Done (actual 1 8) (stop 1) := by
  rw [← canonical_eq]
  apply same_8.done
  apply done_of_parts (p:=177147) (count:=3) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_8_0
  | 1 => exact part_8_1
  | 2 => exact part_8_2
  | _+3 => omega
#print axioms done_8

theorem complete : ∀ a ≤ cut 1, Done (actual 1 a) (stop 1) := by
  intro a ha
  change a ≤ 8 at ha
  match a with
  | 0 => exact done_0
  | 1 => exact done_1
  | 2 => exact done_2
  | 3 => exact done_3
  | 4 => exact done_4
  | 5 => exact done_5
  | 6 => exact done_6
  | 7 => exact done_7
  | 8 => exact done_8
  | _+9 => omega
#print axioms complete

end Wide.Trace.Saved.K1
