import NextWDirect4
import NextWRows4
namespace Memo897.NextW
open Arithmetic897 Accelerate897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem descendEq (p : Prop) [Decidable p] (f : Sig) {a b : Sig → Int} {l r : Form}
    (hl : a f = applyForm l f) (hr : b f = applyForm r f) :
    (if p then a else b) f = applyForm (if p then l else r) f := by
  by_cases h : p
  · simp only [if_pos h]; exact hl
  · simp only [if_neg h]; exact hr

theorem direct_row4 (i : Int) (f : Sig) : nwDirect4 i f = applyForm (nwRows4 i) f := by
  unfold nwDirect4 nwRows4
  refine descendEq (i < (6)) f ?_ ?_
  refine descendEq (i < (-14)) f ?_ ?_
  refine descendEq (i < (-24)) f ?_ ?_
  refine descendEq (i < (-29)) f ?_ ?_
  refine descendEq (i < (-31)) f ?_ ?_
  refine descendEq (i < (-32)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (-30)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (-27)) f ?_ ?_
  refine descendEq (i < (-28)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (-26)) f ?_ ?_
  rfl
  refine descendEq (i < (-25)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (-19)) f ?_ ?_
  refine descendEq (i < (-22)) f ?_ ?_
  refine descendEq (i < (-23)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (-21)) f ?_ ?_
  rfl
  refine descendEq (i < (-20)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (-17)) f ?_ ?_
  refine descendEq (i < (-18)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (-16)) f ?_ ?_
  rfl
  refine descendEq (i < (-15)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (-4)) f ?_ ?_
  refine descendEq (i < (-9)) f ?_ ?_
  refine descendEq (i < (-12)) f ?_ ?_
  refine descendEq (i < (-13)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (-11)) f ?_ ?_
  rfl
  refine descendEq (i < (-10)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (-7)) f ?_ ?_
  refine descendEq (i < (-8)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (-6)) f ?_ ?_
  rfl
  refine descendEq (i < (-5)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (1)) f ?_ ?_
  refine descendEq (i < (-2)) f ?_ ?_
  refine descendEq (i < (-3)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (-1)) f ?_ ?_
  rfl
  refine descendEq (i < (0)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (3)) f ?_ ?_
  refine descendEq (i < (2)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (4)) f ?_ ?_
  rfl
  refine descendEq (i < (5)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (25)) f ?_ ?_
  refine descendEq (i < (15)) f ?_ ?_
  refine descendEq (i < (10)) f ?_ ?_
  refine descendEq (i < (8)) f ?_ ?_
  refine descendEq (i < (7)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (9)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (12)) f ?_ ?_
  refine descendEq (i < (11)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (13)) f ?_ ?_
  rfl
  refine descendEq (i < (14)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (20)) f ?_ ?_
  refine descendEq (i < (17)) f ?_ ?_
  refine descendEq (i < (16)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (18)) f ?_ ?_
  rfl
  refine descendEq (i < (19)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (22)) f ?_ ?_
  refine descendEq (i < (21)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (23)) f ?_ ?_
  rfl
  refine descendEq (i < (24)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (35)) f ?_ ?_
  refine descendEq (i < (30)) f ?_ ?_
  refine descendEq (i < (27)) f ?_ ?_
  refine descendEq (i < (26)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (28)) f ?_ ?_
  rfl
  refine descendEq (i < (29)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (32)) f ?_ ?_
  refine descendEq (i < (31)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (33)) f ?_ ?_
  rfl
  refine descendEq (i < (34)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (40)) f ?_ ?_
  refine descendEq (i < (37)) f ?_ ?_
  refine descendEq (i < (36)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (38)) f ?_ ?_
  rfl
  refine descendEq (i < (39)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (42)) f ?_ ?_
  refine descendEq (i < (41)) f ?_ ?_
  rfl
  rfl
  refine descendEq (i < (43)) f ?_ ?_
  rfl
  refine descendEq (i < (44)) f ?_ ?_
  rfl
  rfl

#print axioms direct_row4
end Memo897.NextW
