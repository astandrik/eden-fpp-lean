import UpData2
import OtherData2
import CapData2
import GapViews

namespace Wide.Trace.Saved.K2
open EdenStencil EdenBaseFast
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

def edit_0 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else t.cap j
  }

private theorem agree_0 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5 : Nat) (hm : opt = mask)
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
    (eqv5 : v5 = lo 0 5)
    (eqw5 : w5 = hi 5 5)
    : Same (bundle 2 0 x y mask lo hi bd) (edit_0 (bundle 2 0 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5) 5 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | 5 => exact eqv5.symm
    | _+6 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | 5 => exact eqw5.symm
    | _+6 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact rfl
    | 5 => exact rfl
    | _+6 => omega

noncomputable def fast_0 := edit_0 (canonical 2 0) (selection 2 0) i_2_0 u_2_1_1 o_2_1_1 b_2_1_1 u_2_2_2 o_2_2_2 b_2_2_2 u_2_3_3 o_2_3_3 b_2_3_3 u_2_4_4 o_2_4_4 u_2_5_5 o_2_5_5

theorem same_0 : Same (canonical 2 0) fast_0 (stop 2) :=
  agree_0 (band 2 0 LatticeNums.g2) (rimB 2 0 0 LatticeNums.g2 LatticeNums.u2) (selection 2 0)
    (fun q j ↦ upB 2 q j LatticeNums.g2)
    (fun q j ↦ raisedTopB 2 j (rimB 2 0 q LatticeNums.g2 LatticeNums.u2))
    (fun q j ↦ groupedB 2 q j 0 LatticeNums.R3)
    (selection 2 0) i_2_0 u_2_1_1 o_2_1_1 b_2_1_1 u_2_2_2 o_2_2_2 b_2_2_2 u_2_3_3 o_2_3_3 b_2_3_3 u_2_4_4 o_2_4_4 u_2_5_5 o_2_5_5
    rfl i_2_0_eq u_2_1_1_eq o_2_1_1_eq b_2_1_1_eq u_2_2_2_eq o_2_2_2_eq b_2_2_2_eq u_2_3_3_eq o_2_3_3_eq b_2_3_3_eq u_2_4_4_eq o_2_4_4_eq u_2_5_5_eq o_2_5_5_eq
#print axioms same_0

theorem part_0_0 : (run (part fast_0 0 139968) 5).ok = true := by
  decide +kernel
#print axioms part_0_0

theorem part_0_1 : (run (part fast_0 139968 139968) 5).ok = true := by
  decide +kernel
#print axioms part_0_1

theorem done_0 : Done (actual 2 0) (stop 2) := by
  rw [← canonical_eq]
  apply same_0.done
  apply done_of_parts (p:=139968) (count:=2) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_0_0
  | 1 => exact part_0_1
  | _+2 => omega
#print axioms done_0


def edit_1 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else t.cap j
  }

private theorem agree_1 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5 : Nat) (hm : opt = mask)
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
    (eqv5 : v5 = lo 0 5)
    (eqw5 : w5 = hi 5 5)
    : Same (bundle 2 1 x y mask lo hi bd) (edit_1 (bundle 2 1 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5) 5 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | 5 => exact eqv5.symm
    | _+6 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | 5 => exact eqw5.symm
    | _+6 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact rfl
    | 5 => exact rfl
    | _+6 => omega

noncomputable def fast_1 := edit_1 (canonical 2 1) active_2 i_2_1 u_2_1_2 o_2_1_2 b_2_1_2 u_2_2_3 o_2_2_3 b_2_2_3 u_2_3_4 o_2_3_4 b_2_3_4 u_2_4_5 o_2_4_5 u_2_5_5 o_2_5_5

theorem same_1 : Same (canonical 2 1) fast_1 (stop 2) :=
  agree_1 (band 2 1 LatticeNums.g2) (rimB 2 1 0 LatticeNums.g2 LatticeNums.u2) (selection 2 1)
    (fun q j ↦ upB 2 q j LatticeNums.g2)
    (fun q j ↦ raisedTopB 2 j (rimB 2 0 q LatticeNums.g2 LatticeNums.u2))
    (fun q j ↦ groupedB 2 q j 0 LatticeNums.R3)
    active_2 i_2_1 u_2_1_2 o_2_1_2 b_2_1_2 u_2_2_3 o_2_2_3 b_2_2_3 u_2_3_4 o_2_3_4 b_2_3_4 u_2_4_5 o_2_4_5 u_2_5_5 o_2_5_5
    active_2_eq i_2_1_eq u_2_1_2_eq o_2_1_2_eq b_2_1_2_eq u_2_2_3_eq o_2_2_3_eq b_2_2_3_eq u_2_3_4_eq o_2_3_4_eq b_2_3_4_eq u_2_4_5_eq o_2_4_5_eq u_2_5_5_eq o_2_5_5_eq
#print axioms same_1

theorem part_1_0 : (run (part fast_1 0 139968) 5).ok = true := by
  decide +kernel
#print axioms part_1_0

theorem part_1_1 : (run (part fast_1 139968 139968) 5).ok = true := by
  decide +kernel
#print axioms part_1_1

theorem done_1 : Done (actual 2 1) (stop 2) := by
  rw [← canonical_eq]
  apply same_1.done
  apply done_of_parts (p:=139968) (count:=2) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_1_0
  | 1 => exact part_1_1
  | _+2 => omega
#print axioms done_1


def edit_2 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else t.cap j
  }

private theorem agree_2 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 2 1)
    (eqw1 : w1 = hi 3 1)
    (eqz1 : z1 = bd 2 1)
    (eqv2 : v2 = lo 2 2)
    (eqw2 : w2 = hi 4 2)
    (eqz2 : z2 = bd 2 2)
    (eqv3 : v3 = lo 2 3)
    (eqw3 : w3 = hi 5 3)
    (eqz3 : z3 = bd 1 3)
    (eqv4 : v4 = lo 1 4)
    (eqw4 : w4 = hi 5 4)
    (eqv5 : v5 = lo 0 5)
    (eqw5 : w5 = hi 5 5)
    : Same (bundle 2 2 x y mask lo hi bd) (edit_2 (bundle 2 2 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5) 5 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | 5 => exact eqv5.symm
    | _+6 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | 5 => exact eqw5.symm
    | _+6 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact rfl
    | 5 => exact rfl
    | _+6 => omega

noncomputable def fast_2 := edit_2 (canonical 2 2) active_2 i_2_2 u_2_1_3 o_2_1_3 b_2_1_3 u_2_2_4 o_2_2_4 b_2_2_4 u_2_3_5 o_2_3_5 b_2_3_4 u_2_4_5 o_2_4_5 u_2_5_5 o_2_5_5

theorem same_2 : Same (canonical 2 2) fast_2 (stop 2) :=
  agree_2 (band 2 2 LatticeNums.g2) (rimB 2 2 0 LatticeNums.g2 LatticeNums.u2) (selection 2 2)
    (fun q j ↦ upB 2 q j LatticeNums.g2)
    (fun q j ↦ raisedTopB 2 j (rimB 2 0 q LatticeNums.g2 LatticeNums.u2))
    (fun q j ↦ groupedB 2 q j 0 LatticeNums.R3)
    active_2 i_2_2 u_2_1_3 o_2_1_3 b_2_1_3 u_2_2_4 o_2_2_4 b_2_2_4 u_2_3_5 o_2_3_5 b_2_3_4 u_2_4_5 o_2_4_5 u_2_5_5 o_2_5_5
    active_2_eq i_2_2_eq u_2_1_3_eq o_2_1_3_eq b_2_1_3_eq u_2_2_4_eq o_2_2_4_eq b_2_2_4_eq u_2_3_5_eq o_2_3_5_eq b_2_3_4_eq u_2_4_5_eq o_2_4_5_eq u_2_5_5_eq o_2_5_5_eq
#print axioms same_2

theorem part_2_0 : (run (part fast_2 0 139968) 5).ok = true := by
  decide +kernel
#print axioms part_2_0

theorem part_2_1 : (run (part fast_2 139968 139968) 5).ok = true := by
  decide +kernel
#print axioms part_2_1

theorem done_2 : Done (actual 2 2) (stop 2) := by
  rw [← canonical_eq]
  apply same_2.done
  apply done_of_parts (p:=139968) (count:=2) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_2_0
  | 1 => exact part_2_1
  | _+2 => omega
#print axioms done_2


def edit_3 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else t.cap j
  }

private theorem agree_3 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 3 1)
    (eqw1 : w1 = hi 4 1)
    (eqz1 : z1 = bd 3 1)
    (eqv2 : v2 = lo 3 2)
    (eqw2 : w2 = hi 5 2)
    (eqz2 : z2 = bd 2 2)
    (eqv3 : v3 = lo 2 3)
    (eqw3 : w3 = hi 5 3)
    (eqz3 : z3 = bd 1 3)
    (eqv4 : v4 = lo 1 4)
    (eqw4 : w4 = hi 5 4)
    (eqv5 : v5 = lo 0 5)
    (eqw5 : w5 = hi 5 5)
    : Same (bundle 2 3 x y mask lo hi bd) (edit_3 (bundle 2 3 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5) 5 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | 5 => exact eqv5.symm
    | _+6 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | 5 => exact eqw5.symm
    | _+6 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact rfl
    | 5 => exact rfl
    | _+6 => omega

noncomputable def fast_3 := edit_3 (canonical 2 3) active_2 i_2_3 u_2_1_4 o_2_1_4 b_2_1_4 u_2_2_5 o_2_2_5 b_2_2_4 u_2_3_5 o_2_3_5 b_2_3_4 u_2_4_5 o_2_4_5 u_2_5_5 o_2_5_5

theorem same_3 : Same (canonical 2 3) fast_3 (stop 2) :=
  agree_3 (band 2 3 LatticeNums.g2) (rimB 2 3 0 LatticeNums.g2 LatticeNums.u2) (selection 2 3)
    (fun q j ↦ upB 2 q j LatticeNums.g2)
    (fun q j ↦ raisedTopB 2 j (rimB 2 0 q LatticeNums.g2 LatticeNums.u2))
    (fun q j ↦ groupedB 2 q j 0 LatticeNums.R3)
    active_2 i_2_3 u_2_1_4 o_2_1_4 b_2_1_4 u_2_2_5 o_2_2_5 b_2_2_4 u_2_3_5 o_2_3_5 b_2_3_4 u_2_4_5 o_2_4_5 u_2_5_5 o_2_5_5
    active_2_eq i_2_3_eq u_2_1_4_eq o_2_1_4_eq b_2_1_4_eq u_2_2_5_eq o_2_2_5_eq b_2_2_4_eq u_2_3_5_eq o_2_3_5_eq b_2_3_4_eq u_2_4_5_eq o_2_4_5_eq u_2_5_5_eq o_2_5_5_eq
#print axioms same_3

theorem part_3_0 : (run (part fast_3 0 139968) 5).ok = true := by
  decide +kernel
#print axioms part_3_0

theorem part_3_1 : (run (part fast_3 139968 139968) 5).ok = true := by
  decide +kernel
#print axioms part_3_1

theorem done_3 : Done (actual 2 3) (stop 2) := by
  rw [← canonical_eq]
  apply same_3.done
  apply done_of_parts (p:=139968) (count:=2) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_3_0
  | 1 => exact part_3_1
  | _+2 => omega
#print axioms done_3


def edit_4 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else t.cap j
  }

private theorem agree_4 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 4 1)
    (eqw1 : w1 = hi 5 1)
    (eqz1 : z1 = bd 3 1)
    (eqv2 : v2 = lo 3 2)
    (eqw2 : w2 = hi 5 2)
    (eqz2 : z2 = bd 2 2)
    (eqv3 : v3 = lo 2 3)
    (eqw3 : w3 = hi 5 3)
    (eqz3 : z3 = bd 1 3)
    (eqv4 : v4 = lo 1 4)
    (eqw4 : w4 = hi 5 4)
    (eqv5 : v5 = lo 0 5)
    (eqw5 : w5 = hi 5 5)
    : Same (bundle 2 4 x y mask lo hi bd) (edit_4 (bundle 2 4 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5) 5 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | 5 => exact eqv5.symm
    | _+6 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | 5 => exact eqw5.symm
    | _+6 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact rfl
    | 5 => exact rfl
    | _+6 => omega

noncomputable def fast_4 := edit_4 (canonical 2 4) active_2 i_2_4 u_2_1_5 o_2_1_5 b_2_1_4 u_2_2_5 o_2_2_5 b_2_2_4 u_2_3_5 o_2_3_5 b_2_3_4 u_2_4_5 o_2_4_5 u_2_5_5 o_2_5_5

theorem same_4 : Same (canonical 2 4) fast_4 (stop 2) :=
  agree_4 (band 2 4 LatticeNums.g2) (rimB 2 4 0 LatticeNums.g2 LatticeNums.u2) (selection 2 4)
    (fun q j ↦ upB 2 q j LatticeNums.g2)
    (fun q j ↦ raisedTopB 2 j (rimB 2 0 q LatticeNums.g2 LatticeNums.u2))
    (fun q j ↦ groupedB 2 q j 0 LatticeNums.R3)
    active_2 i_2_4 u_2_1_5 o_2_1_5 b_2_1_4 u_2_2_5 o_2_2_5 b_2_2_4 u_2_3_5 o_2_3_5 b_2_3_4 u_2_4_5 o_2_4_5 u_2_5_5 o_2_5_5
    active_2_eq i_2_4_eq u_2_1_5_eq o_2_1_5_eq b_2_1_4_eq u_2_2_5_eq o_2_2_5_eq b_2_2_4_eq u_2_3_5_eq o_2_3_5_eq b_2_3_4_eq u_2_4_5_eq o_2_4_5_eq u_2_5_5_eq o_2_5_5_eq
#print axioms same_4

theorem part_4_0 : (run (part fast_4 0 139968) 5).ok = true := by
  decide +kernel
#print axioms part_4_0

theorem part_4_1 : (run (part fast_4 139968 139968) 5).ok = true := by
  decide +kernel
#print axioms part_4_1

theorem done_4 : Done (actual 2 4) (stop 2) := by
  rw [← canonical_eq]
  apply same_4.done
  apply done_of_parts (p:=139968) (count:=2) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_4_0
  | 1 => exact part_4_1
  | _+2 => omega
#print axioms done_4


def edit_5 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else if j = 5 then v5 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else if j = 5 then w5 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else if j = 3 then z3 else t.cap j
  }

private theorem agree_5 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 4 1)
    (eqw1 : w1 = hi 5 1)
    (eqz1 : z1 = bd 3 1)
    (eqv2 : v2 = lo 3 2)
    (eqw2 : w2 = hi 5 2)
    (eqz2 : z2 = bd 2 2)
    (eqv3 : v3 = lo 2 3)
    (eqw3 : w3 = hi 5 3)
    (eqz3 : z3 = bd 1 3)
    (eqv4 : v4 = lo 1 4)
    (eqw4 : w4 = hi 5 4)
    (eqv5 : v5 = lo 0 5)
    (eqw5 : w5 = hi 5 5)
    : Same (bundle 2 5 x y mask lo hi bd) (edit_5 (bundle 2 5 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 z3 v4 w4 v5 w5) 5 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | 5 => exact eqv5.symm
    | _+6 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | 5 => exact eqw5.symm
    | _+6 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact eqz3.symm
    | 4 => exact rfl
    | 5 => exact rfl
    | _+6 => omega

noncomputable def fast_5 := edit_5 (canonical 2 5) active_2 i_2_5 u_2_1_5 o_2_1_5 b_2_1_4 u_2_2_5 o_2_2_5 b_2_2_4 u_2_3_5 o_2_3_5 b_2_3_4 u_2_4_5 o_2_4_5 u_2_5_5 o_2_5_5

theorem same_5 : Same (canonical 2 5) fast_5 (stop 2) :=
  agree_5 (band 2 5 LatticeNums.g2) (rimB 2 5 0 LatticeNums.g2 LatticeNums.u2) (selection 2 5)
    (fun q j ↦ upB 2 q j LatticeNums.g2)
    (fun q j ↦ raisedTopB 2 j (rimB 2 0 q LatticeNums.g2 LatticeNums.u2))
    (fun q j ↦ groupedB 2 q j 0 LatticeNums.R3)
    active_2 i_2_5 u_2_1_5 o_2_1_5 b_2_1_4 u_2_2_5 o_2_2_5 b_2_2_4 u_2_3_5 o_2_3_5 b_2_3_4 u_2_4_5 o_2_4_5 u_2_5_5 o_2_5_5
    active_2_eq i_2_5_eq u_2_1_5_eq o_2_1_5_eq b_2_1_4_eq u_2_2_5_eq o_2_2_5_eq b_2_2_4_eq u_2_3_5_eq o_2_3_5_eq b_2_3_4_eq u_2_4_5_eq o_2_4_5_eq u_2_5_5_eq o_2_5_5_eq
#print axioms same_5

theorem part_5_0 : (run (part fast_5 0 139968) 5).ok = true := by
  decide +kernel
#print axioms part_5_0

theorem part_5_1 : (run (part fast_5 139968 139968) 5).ok = true := by
  decide +kernel
#print axioms part_5_1

theorem done_5 : Done (actual 2 5) (stop 2) := by
  rw [← canonical_eq]
  apply same_5.done
  apply done_of_parts (p:=139968) (count:=2) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_5_0
  | 1 => exact part_5_1
  | _+2 => omega
#print axioms done_5

theorem complete : ∀ a ≤ cut 2, Done (actual 2 a) (stop 2) := by
  intro a ha
  change a ≤ 5 at ha
  match a with
  | 0 => exact done_0
  | 1 => exact done_1
  | 2 => exact done_2
  | 3 => exact done_3
  | 4 => exact done_4
  | 5 => exact done_5
  | _+6 => omega
#print axioms complete

end Wide.Trace.Saved.K2
