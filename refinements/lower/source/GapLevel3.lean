import UpData3
import OtherData3
import CapData3
import GapViews

namespace Wide.Trace.Saved.K3
open EdenStencil EdenBaseFast
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

def edit_0 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else t.cap j
  }

private theorem agree_0 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 0 1)
    (eqw1 : w1 = hi 1 1)
    (eqz1 : z1 = bd 0 1)
    (eqv2 : v2 = lo 0 2)
    (eqw2 : w2 = hi 2 2)
    (eqz2 : z2 = bd 0 2)
    (eqv3 : v3 = lo 0 3)
    (eqw3 : w3 = hi 3 3)
    (eqv4 : v4 = lo 0 4)
    (eqw4 : w4 = hi 4 4)
    : Same (bundle 3 0 x y mask lo hi bd) (edit_0 (bundle 3 0 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4) 4 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | _+5 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | _+5 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact rfl
    | 4 => exact rfl
    | _+5 => omega

noncomputable def fast_0 := edit_0 (canonical 3 0) (selection 3 0) i_3_0 u_3_1_1 o_3_1_1 b_3_1_1 u_3_2_2 o_3_2_2 b_3_2_2 u_3_3_3 o_3_3_3 u_3_4_4 o_3_4_4

theorem same_0 : Same (canonical 3 0) fast_0 (stop 3) :=
  agree_0 (band 3 0 LatticeNums.g3) (rimB 3 0 0 LatticeNums.g3 LatticeNums.u3) (selection 3 0)
    (fun q j ↦ upB 3 q j LatticeNums.g3)
    (fun q j ↦ raisedTopB 3 j (rimB 3 0 q LatticeNums.g3 LatticeNums.u3))
    (fun q j ↦ groupedB 3 q j 0 LatticeNums.R4)
    (selection 3 0) i_3_0 u_3_1_1 o_3_1_1 b_3_1_1 u_3_2_2 o_3_2_2 b_3_2_2 u_3_3_3 o_3_3_3 u_3_4_4 o_3_4_4
    rfl i_3_0_eq u_3_1_1_eq o_3_1_1_eq b_3_1_1_eq u_3_2_2_eq o_3_2_2_eq b_3_2_2_eq u_3_3_3_eq o_3_3_3_eq u_3_4_4_eq o_3_4_4_eq
#print axioms same_0

theorem part_0_0 : (run (part fast_0 0 78125) 4).ok = true := by
  decide +kernel
#print axioms part_0_0

theorem part_0_1 : (run (part fast_0 78125 78125) 4).ok = true := by
  decide +kernel
#print axioms part_0_1

theorem part_0_2 : (run (part fast_0 156250 78125) 4).ok = true := by
  decide +kernel
#print axioms part_0_2

theorem part_0_3 : (run (part fast_0 234375 78125) 4).ok = true := by
  decide +kernel
#print axioms part_0_3

theorem part_0_4 : (run (part fast_0 312500 78125) 4).ok = true := by
  decide +kernel
#print axioms part_0_4

theorem done_0 : Done (actual 3 0) (stop 3) := by
  rw [← canonical_eq]
  apply same_0.done
  apply done_of_parts (p:=78125) (count:=5) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_0_0
  | 1 => exact part_0_1
  | 2 => exact part_0_2
  | 3 => exact part_0_3
  | 4 => exact part_0_4
  | _+5 => omega
#print axioms done_0


def edit_1 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else t.cap j
  }

private theorem agree_1 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 1 1)
    (eqw1 : w1 = hi 2 1)
    (eqz1 : z1 = bd 1 1)
    (eqv2 : v2 = lo 1 2)
    (eqw2 : w2 = hi 3 2)
    (eqz2 : z2 = bd 1 2)
    (eqv3 : v3 = lo 1 3)
    (eqw3 : w3 = hi 4 3)
    (eqv4 : v4 = lo 0 4)
    (eqw4 : w4 = hi 4 4)
    : Same (bundle 3 1 x y mask lo hi bd) (edit_1 (bundle 3 1 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4) 4 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | _+5 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | _+5 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact rfl
    | 4 => exact rfl
    | _+5 => omega

noncomputable def fast_1 := edit_1 (canonical 3 1) active_3 i_3_1 u_3_1_2 o_3_1_2 b_3_1_2 u_3_2_3 o_3_2_3 b_3_2_3 u_3_3_4 o_3_3_4 u_3_4_4 o_3_4_4

theorem same_1 : Same (canonical 3 1) fast_1 (stop 3) :=
  agree_1 (band 3 1 LatticeNums.g3) (rimB 3 1 0 LatticeNums.g3 LatticeNums.u3) (selection 3 1)
    (fun q j ↦ upB 3 q j LatticeNums.g3)
    (fun q j ↦ raisedTopB 3 j (rimB 3 0 q LatticeNums.g3 LatticeNums.u3))
    (fun q j ↦ groupedB 3 q j 0 LatticeNums.R4)
    active_3 i_3_1 u_3_1_2 o_3_1_2 b_3_1_2 u_3_2_3 o_3_2_3 b_3_2_3 u_3_3_4 o_3_3_4 u_3_4_4 o_3_4_4
    active_3_eq i_3_1_eq u_3_1_2_eq o_3_1_2_eq b_3_1_2_eq u_3_2_3_eq o_3_2_3_eq b_3_2_3_eq u_3_3_4_eq o_3_3_4_eq u_3_4_4_eq o_3_4_4_eq
#print axioms same_1

theorem part_1_0 : (run (part fast_1 0 78125) 4).ok = true := by
  decide +kernel
#print axioms part_1_0

theorem part_1_1 : (run (part fast_1 78125 78125) 4).ok = true := by
  decide +kernel
#print axioms part_1_1

theorem part_1_2 : (run (part fast_1 156250 78125) 4).ok = true := by
  decide +kernel
#print axioms part_1_2

theorem part_1_3 : (run (part fast_1 234375 78125) 4).ok = true := by
  decide +kernel
#print axioms part_1_3

theorem part_1_4 : (run (part fast_1 312500 78125) 4).ok = true := by
  decide +kernel
#print axioms part_1_4

theorem done_1 : Done (actual 3 1) (stop 3) := by
  rw [← canonical_eq]
  apply same_1.done
  apply done_of_parts (p:=78125) (count:=5) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_1_0
  | 1 => exact part_1_1
  | 2 => exact part_1_2
  | 3 => exact part_1_3
  | 4 => exact part_1_4
  | _+5 => omega
#print axioms done_1


def edit_2 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else t.cap j
  }

private theorem agree_2 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 2 1)
    (eqw1 : w1 = hi 3 1)
    (eqz1 : z1 = bd 2 1)
    (eqv2 : v2 = lo 2 2)
    (eqw2 : w2 = hi 4 2)
    (eqz2 : z2 = bd 1 2)
    (eqv3 : v3 = lo 1 3)
    (eqw3 : w3 = hi 4 3)
    (eqv4 : v4 = lo 0 4)
    (eqw4 : w4 = hi 4 4)
    : Same (bundle 3 2 x y mask lo hi bd) (edit_2 (bundle 3 2 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4) 4 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | _+5 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | _+5 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact rfl
    | 4 => exact rfl
    | _+5 => omega

noncomputable def fast_2 := edit_2 (canonical 3 2) active_3 i_3_2 u_3_1_3 o_3_1_3 b_3_1_3 u_3_2_4 o_3_2_4 b_3_2_3 u_3_3_4 o_3_3_4 u_3_4_4 o_3_4_4

theorem same_2 : Same (canonical 3 2) fast_2 (stop 3) :=
  agree_2 (band 3 2 LatticeNums.g3) (rimB 3 2 0 LatticeNums.g3 LatticeNums.u3) (selection 3 2)
    (fun q j ↦ upB 3 q j LatticeNums.g3)
    (fun q j ↦ raisedTopB 3 j (rimB 3 0 q LatticeNums.g3 LatticeNums.u3))
    (fun q j ↦ groupedB 3 q j 0 LatticeNums.R4)
    active_3 i_3_2 u_3_1_3 o_3_1_3 b_3_1_3 u_3_2_4 o_3_2_4 b_3_2_3 u_3_3_4 o_3_3_4 u_3_4_4 o_3_4_4
    active_3_eq i_3_2_eq u_3_1_3_eq o_3_1_3_eq b_3_1_3_eq u_3_2_4_eq o_3_2_4_eq b_3_2_3_eq u_3_3_4_eq o_3_3_4_eq u_3_4_4_eq o_3_4_4_eq
#print axioms same_2

theorem part_2_0 : (run (part fast_2 0 78125) 4).ok = true := by
  decide +kernel
#print axioms part_2_0

theorem part_2_1 : (run (part fast_2 78125 78125) 4).ok = true := by
  decide +kernel
#print axioms part_2_1

theorem part_2_2 : (run (part fast_2 156250 78125) 4).ok = true := by
  decide +kernel
#print axioms part_2_2

theorem part_2_3 : (run (part fast_2 234375 78125) 4).ok = true := by
  decide +kernel
#print axioms part_2_3

theorem part_2_4 : (run (part fast_2 312500 78125) 4).ok = true := by
  decide +kernel
#print axioms part_2_4

theorem done_2 : Done (actual 3 2) (stop 3) := by
  rw [← canonical_eq]
  apply same_2.done
  apply done_of_parts (p:=78125) (count:=5) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_2_0
  | 1 => exact part_2_1
  | 2 => exact part_2_2
  | 3 => exact part_2_3
  | 4 => exact part_2_4
  | _+5 => omega
#print axioms done_2


def edit_3 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else t.cap j
  }

private theorem agree_3 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 3 1)
    (eqw1 : w1 = hi 4 1)
    (eqz1 : z1 = bd 2 1)
    (eqv2 : v2 = lo 2 2)
    (eqw2 : w2 = hi 4 2)
    (eqz2 : z2 = bd 1 2)
    (eqv3 : v3 = lo 1 3)
    (eqw3 : w3 = hi 4 3)
    (eqv4 : v4 = lo 0 4)
    (eqw4 : w4 = hi 4 4)
    : Same (bundle 3 3 x y mask lo hi bd) (edit_3 (bundle 3 3 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4) 4 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | _+5 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | _+5 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact rfl
    | 4 => exact rfl
    | _+5 => omega

noncomputable def fast_3 := edit_3 (canonical 3 3) active_3 i_3_3 u_3_1_4 o_3_1_4 b_3_1_3 u_3_2_4 o_3_2_4 b_3_2_3 u_3_3_4 o_3_3_4 u_3_4_4 o_3_4_4

theorem same_3 : Same (canonical 3 3) fast_3 (stop 3) :=
  agree_3 (band 3 3 LatticeNums.g3) (rimB 3 3 0 LatticeNums.g3 LatticeNums.u3) (selection 3 3)
    (fun q j ↦ upB 3 q j LatticeNums.g3)
    (fun q j ↦ raisedTopB 3 j (rimB 3 0 q LatticeNums.g3 LatticeNums.u3))
    (fun q j ↦ groupedB 3 q j 0 LatticeNums.R4)
    active_3 i_3_3 u_3_1_4 o_3_1_4 b_3_1_3 u_3_2_4 o_3_2_4 b_3_2_3 u_3_3_4 o_3_3_4 u_3_4_4 o_3_4_4
    active_3_eq i_3_3_eq u_3_1_4_eq o_3_1_4_eq b_3_1_3_eq u_3_2_4_eq o_3_2_4_eq b_3_2_3_eq u_3_3_4_eq o_3_3_4_eq u_3_4_4_eq o_3_4_4_eq
#print axioms same_3

theorem part_3_0 : (run (part fast_3 0 78125) 4).ok = true := by
  decide +kernel
#print axioms part_3_0

theorem part_3_1 : (run (part fast_3 78125 78125) 4).ok = true := by
  decide +kernel
#print axioms part_3_1

theorem part_3_2 : (run (part fast_3 156250 78125) 4).ok = true := by
  decide +kernel
#print axioms part_3_2

theorem part_3_3 : (run (part fast_3 234375 78125) 4).ok = true := by
  decide +kernel
#print axioms part_3_3

theorem part_3_4 : (run (part fast_3 312500 78125) 4).ok = true := by
  decide +kernel
#print axioms part_3_4

theorem done_3 : Done (actual 3 3) (stop 3) := by
  rw [← canonical_eq]
  apply same_3.done
  apply done_of_parts (p:=78125) (count:=5) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_3_0
  | 1 => exact part_3_1
  | 2 => exact part_3_2
  | 3 => exact part_3_3
  | 4 => exact part_3_4
  | _+5 => omega
#print axioms done_3


def edit_4 (t : Band) (mask i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4 : Nat) : Band :=
  { t with
    first := i
    active := mask
    raised := fun j ↦ if j = 1 then v1 else if j = 2 then v2 else if j = 3 then v3 else if j = 4 then v4 else t.raised j
    other := fun j ↦ if j = 1 then w1 else if j = 2 then w2 else if j = 3 then w3 else if j = 4 then w4 else t.other j
    cap := fun j ↦ if j = 1 then z1 else if j = 2 then z2 else t.cap j
  }

private theorem agree_4 (x y mask : Nat) (lo hi bd : Nat → Nat → Nat)
    (opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4 : Nat) (hm : opt = mask)
    (eqi : i = y)
    (eqv1 : v1 = lo 3 1)
    (eqw1 : w1 = hi 4 1)
    (eqz1 : z1 = bd 2 1)
    (eqv2 : v2 = lo 2 2)
    (eqw2 : w2 = hi 4 2)
    (eqz2 : z2 = bd 1 2)
    (eqv3 : v3 = lo 1 3)
    (eqw3 : w3 = hi 4 3)
    (eqv4 : v4 = lo 0 4)
    (eqw4 : w4 = hi 4 4)
    : Same (bundle 3 4 x y mask lo hi bd) (edit_4 (bundle 3 4 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4) 4 := by
  refine ⟨rfl,rfl,eqi.symm,hm.symm,?_,?_,?_,fun _ _ _ ↦ rfl⟩
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqv1.symm
    | 2 => exact eqv2.symm
    | 3 => exact eqv3.symm
    | 4 => exact eqv4.symm
    | _+5 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqw1.symm
    | 2 => exact eqw2.symm
    | 3 => exact eqw3.symm
    | 4 => exact eqw4.symm
    | _+5 => omega
  · intro j hp hj
    match j with
    | 0 => omega
    | 1 => exact eqz1.symm
    | 2 => exact eqz2.symm
    | 3 => exact rfl
    | 4 => exact rfl
    | _+5 => omega

noncomputable def fast_4 := edit_4 (canonical 3 4) active_3 i_3_4 u_3_1_4 o_3_1_4 b_3_1_3 u_3_2_4 o_3_2_4 b_3_2_3 u_3_3_4 o_3_3_4 u_3_4_4 o_3_4_4

theorem same_4 : Same (canonical 3 4) fast_4 (stop 3) :=
  agree_4 (band 3 4 LatticeNums.g3) (rimB 3 4 0 LatticeNums.g3 LatticeNums.u3) (selection 3 4)
    (fun q j ↦ upB 3 q j LatticeNums.g3)
    (fun q j ↦ raisedTopB 3 j (rimB 3 0 q LatticeNums.g3 LatticeNums.u3))
    (fun q j ↦ groupedB 3 q j 0 LatticeNums.R4)
    active_3 i_3_4 u_3_1_4 o_3_1_4 b_3_1_3 u_3_2_4 o_3_2_4 b_3_2_3 u_3_3_4 o_3_3_4 u_3_4_4 o_3_4_4
    active_3_eq i_3_4_eq u_3_1_4_eq o_3_1_4_eq b_3_1_3_eq u_3_2_4_eq o_3_2_4_eq b_3_2_3_eq u_3_3_4_eq o_3_3_4_eq u_3_4_4_eq o_3_4_4_eq
#print axioms same_4

theorem part_4_0 : (run (part fast_4 0 78125) 4).ok = true := by
  decide +kernel
#print axioms part_4_0

theorem part_4_1 : (run (part fast_4 78125 78125) 4).ok = true := by
  decide +kernel
#print axioms part_4_1

theorem part_4_2 : (run (part fast_4 156250 78125) 4).ok = true := by
  decide +kernel
#print axioms part_4_2

theorem part_4_3 : (run (part fast_4 234375 78125) 4).ok = true := by
  decide +kernel
#print axioms part_4_3

theorem part_4_4 : (run (part fast_4 312500 78125) 4).ok = true := by
  decide +kernel
#print axioms part_4_4

theorem done_4 : Done (actual 3 4) (stop 3) := by
  rw [← canonical_eq]
  apply same_4.done
  apply done_of_parts (p:=78125) (count:=5) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_4_0
  | 1 => exact part_4_1
  | 2 => exact part_4_2
  | 3 => exact part_4_3
  | 4 => exact part_4_4
  | _+5 => omega
#print axioms done_4

theorem complete : ∀ a ≤ cut 3, Done (actual 3 a) (stop 3) := by
  intro a ha
  change a ≤ 4 at ha
  match a with
  | 0 => exact done_0
  | 1 => exact done_1
  | 2 => exact done_2
  | 3 => exact done_3
  | 4 => exact done_4
  | _+5 => omega
#print axioms complete

end Wide.Trace.Saved.K3
