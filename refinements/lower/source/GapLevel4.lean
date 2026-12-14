import UpData4
import OtherData4
import CapData4
import GapViews

namespace Wide.Trace.Saved.K4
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
    (eqw4 : w4 = hi 3 4)
    : Same (bundle 4 0 x y mask lo hi bd) (edit_0 (bundle 4 0 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4) 4 := by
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

noncomputable def fast_0 := edit_0 (canonical 4 0) (selection 4 0) i_4_0 u_4_1_1 o_4_1_1 b_4_1_1 u_4_2_2 o_4_2_2 b_4_2_2 u_4_3_3 o_4_3_3 u_4_4_3 o_4_4_3

theorem same_0 : Same (canonical 4 0) fast_0 (stop 4) :=
  agree_0 (band 4 0 LatticeNums.g4) (rimB 4 0 0 LatticeNums.g4 LatticeNums.u4) (selection 4 0)
    (fun q j ↦ upB 4 q j LatticeNums.g4)
    (fun q j ↦ raisedTopB 4 j (rimB 4 0 q LatticeNums.g4 LatticeNums.u4))
    (fun q j ↦ groupedB 4 q j 0 LatticeNums.R5)
    (selection 4 0) i_4_0 u_4_1_1 o_4_1_1 b_4_1_1 u_4_2_2 o_4_2_2 b_4_2_2 u_4_3_3 o_4_3_3 u_4_4_3 o_4_4_3
    rfl i_4_0_eq u_4_1_1_eq o_4_1_1_eq b_4_1_1_eq u_4_2_2_eq o_4_2_2_eq b_4_2_2_eq u_4_3_3_eq o_4_3_3_eq u_4_4_3_eq o_4_4_3_eq
#print axioms same_0

theorem part_0_0 : (run (part fast_0 0 131072) 4).ok = true := by
  decide +kernel
#print axioms part_0_0

theorem part_0_1 : (run (part fast_0 131072 131072) 4).ok = true := by
  decide +kernel
#print axioms part_0_1

theorem done_0 : Done (actual 4 0) (stop 4) := by
  rw [← canonical_eq]
  apply same_0.done
  apply done_of_parts (p:=131072) (count:=2) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_0_0
  | 1 => exact part_0_1
  | _+2 => omega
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
    (eqv3 : v3 = lo 0 3)
    (eqw3 : w3 = hi 3 3)
    (eqv4 : v4 = lo 0 4)
    (eqw4 : w4 = hi 3 4)
    : Same (bundle 4 1 x y mask lo hi bd) (edit_1 (bundle 4 1 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4) 4 := by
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

noncomputable def fast_1 := edit_1 (canonical 4 1) active_4 i_4_1 u_4_1_2 o_4_1_2 b_4_1_2 u_4_2_3 o_4_2_3 b_4_2_3 u_4_3_3 o_4_3_3 u_4_4_3 o_4_4_3

theorem same_1 : Same (canonical 4 1) fast_1 (stop 4) :=
  agree_1 (band 4 1 LatticeNums.g4) (rimB 4 1 0 LatticeNums.g4 LatticeNums.u4) (selection 4 1)
    (fun q j ↦ upB 4 q j LatticeNums.g4)
    (fun q j ↦ raisedTopB 4 j (rimB 4 0 q LatticeNums.g4 LatticeNums.u4))
    (fun q j ↦ groupedB 4 q j 0 LatticeNums.R5)
    active_4 i_4_1 u_4_1_2 o_4_1_2 b_4_1_2 u_4_2_3 o_4_2_3 b_4_2_3 u_4_3_3 o_4_3_3 u_4_4_3 o_4_4_3
    active_4_eq i_4_1_eq u_4_1_2_eq o_4_1_2_eq b_4_1_2_eq u_4_2_3_eq o_4_2_3_eq b_4_2_3_eq u_4_3_3_eq o_4_3_3_eq u_4_4_3_eq o_4_4_3_eq
#print axioms same_1

theorem part_1_0 : (run (part fast_1 0 131072) 4).ok = true := by
  decide +kernel
#print axioms part_1_0

theorem part_1_1 : (run (part fast_1 131072 131072) 4).ok = true := by
  decide +kernel
#print axioms part_1_1

theorem done_1 : Done (actual 4 1) (stop 4) := by
  rw [← canonical_eq]
  apply same_1.done
  apply done_of_parts (p:=131072) (count:=2) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_1_0
  | 1 => exact part_1_1
  | _+2 => omega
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
    (eqv2 : v2 = lo 1 2)
    (eqw2 : w2 = hi 3 2)
    (eqz2 : z2 = bd 1 2)
    (eqv3 : v3 = lo 0 3)
    (eqw3 : w3 = hi 3 3)
    (eqv4 : v4 = lo 0 4)
    (eqw4 : w4 = hi 3 4)
    : Same (bundle 4 2 x y mask lo hi bd) (edit_2 (bundle 4 2 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4) 4 := by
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

noncomputable def fast_2 := edit_2 (canonical 4 2) active_4 i_4_2 u_4_1_3 o_4_1_3 b_4_1_3 u_4_2_3 o_4_2_3 b_4_2_3 u_4_3_3 o_4_3_3 u_4_4_3 o_4_4_3

theorem same_2 : Same (canonical 4 2) fast_2 (stop 4) :=
  agree_2 (band 4 2 LatticeNums.g4) (rimB 4 2 0 LatticeNums.g4 LatticeNums.u4) (selection 4 2)
    (fun q j ↦ upB 4 q j LatticeNums.g4)
    (fun q j ↦ raisedTopB 4 j (rimB 4 0 q LatticeNums.g4 LatticeNums.u4))
    (fun q j ↦ groupedB 4 q j 0 LatticeNums.R5)
    active_4 i_4_2 u_4_1_3 o_4_1_3 b_4_1_3 u_4_2_3 o_4_2_3 b_4_2_3 u_4_3_3 o_4_3_3 u_4_4_3 o_4_4_3
    active_4_eq i_4_2_eq u_4_1_3_eq o_4_1_3_eq b_4_1_3_eq u_4_2_3_eq o_4_2_3_eq b_4_2_3_eq u_4_3_3_eq o_4_3_3_eq u_4_4_3_eq o_4_4_3_eq
#print axioms same_2

theorem part_2_0 : (run (part fast_2 0 131072) 4).ok = true := by
  decide +kernel
#print axioms part_2_0

theorem part_2_1 : (run (part fast_2 131072 131072) 4).ok = true := by
  decide +kernel
#print axioms part_2_1

theorem done_2 : Done (actual 4 2) (stop 4) := by
  rw [← canonical_eq]
  apply same_2.done
  apply done_of_parts (p:=131072) (count:=2) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_2_0
  | 1 => exact part_2_1
  | _+2 => omega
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
    (eqv1 : v1 = lo 2 1)
    (eqw1 : w1 = hi 3 1)
    (eqz1 : z1 = bd 2 1)
    (eqv2 : v2 = lo 1 2)
    (eqw2 : w2 = hi 3 2)
    (eqz2 : z2 = bd 1 2)
    (eqv3 : v3 = lo 0 3)
    (eqw3 : w3 = hi 3 3)
    (eqv4 : v4 = lo 0 4)
    (eqw4 : w4 = hi 3 4)
    : Same (bundle 4 3 x y mask lo hi bd) (edit_3 (bundle 4 3 x y mask lo hi bd) opt i v1 w1 z1 v2 w2 z2 v3 w3 v4 w4) 4 := by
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

noncomputable def fast_3 := edit_3 (canonical 4 3) active_4 i_4_3 u_4_1_3 o_4_1_3 b_4_1_3 u_4_2_3 o_4_2_3 b_4_2_3 u_4_3_3 o_4_3_3 u_4_4_3 o_4_4_3

theorem same_3 : Same (canonical 4 3) fast_3 (stop 4) :=
  agree_3 (band 4 3 LatticeNums.g4) (rimB 4 3 0 LatticeNums.g4 LatticeNums.u4) (selection 4 3)
    (fun q j ↦ upB 4 q j LatticeNums.g4)
    (fun q j ↦ raisedTopB 4 j (rimB 4 0 q LatticeNums.g4 LatticeNums.u4))
    (fun q j ↦ groupedB 4 q j 0 LatticeNums.R5)
    active_4 i_4_3 u_4_1_3 o_4_1_3 b_4_1_3 u_4_2_3 o_4_2_3 b_4_2_3 u_4_3_3 o_4_3_3 u_4_4_3 o_4_4_3
    active_4_eq i_4_3_eq u_4_1_3_eq o_4_1_3_eq b_4_1_3_eq u_4_2_3_eq o_4_2_3_eq b_4_2_3_eq u_4_3_3_eq o_4_3_3_eq u_4_4_3_eq o_4_4_3_eq
#print axioms same_3

theorem part_3_0 : (run (part fast_3 0 131072) 4).ok = true := by
  decide +kernel
#print axioms part_3_0

theorem part_3_1 : (run (part fast_3 131072 131072) 4).ok = true := by
  decide +kernel
#print axioms part_3_1

theorem done_3 : Done (actual 4 3) (stop 4) := by
  rw [← canonical_eq]
  apply same_3.done
  apply done_of_parts (p:=131072) (count:=2) (by decide) (by decide)
  intro j hj
  match j with
  | 0 => exact part_3_0
  | 1 => exact part_3_1
  | _+2 => omega
#print axioms done_3

theorem complete : ∀ a ≤ cut 4, Done (actual 4 a) (stop 4) := by
  intro a ha
  change a ≤ 3 at ha
  match a with
  | 0 => exact done_0
  | 1 => exact done_1
  | 2 => exact done_2
  | 3 => exact done_3
  | _+4 => omega
#print axioms complete

end Wide.Trace.Saved.K4
