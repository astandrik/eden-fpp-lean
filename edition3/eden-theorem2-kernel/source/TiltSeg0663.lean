import TiltDB
import TiltImport
import Zone0331
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0663

private noncomputable def pk2652 : Packet EdenMoment.prices 2652 Bundle0331.v4 :=
  witness% EdenMoment.prices 2652 Zone331.valid4 Bundle0331.v4
private theorem check2652 : test 2652 Bundle0331.v4 (EdenMoment.prices 2652) pk2652.result = true := by decide +kernel
theorem ok2652 : Done EdenMoment.prices 2652 := ⟨Bundle0331.v4,pk2652,check2652⟩

private noncomputable def pk2653 : Packet EdenMoment.prices 2653 Bundle0331.v5 :=
  witness% EdenMoment.prices 2653 Zone331.valid5 Bundle0331.v5
private theorem check2653 : test 2653 Bundle0331.v5 (EdenMoment.prices 2653) pk2653.result = true := by decide +kernel
theorem ok2653 : Done EdenMoment.prices 2653 := ⟨Bundle0331.v5,pk2653,check2653⟩

private noncomputable def pk2654 : Packet EdenMoment.prices 2654 Bundle0331.v6 :=
  witness% EdenMoment.prices 2654 Zone331.valid6 Bundle0331.v6
private theorem check2654 : test 2654 Bundle0331.v6 (EdenMoment.prices 2654) pk2654.result = true := by decide +kernel
theorem ok2654 : Done EdenMoment.prices 2654 := ⟨Bundle0331.v6,pk2654,check2654⟩

private noncomputable def pk2655 : Packet EdenMoment.prices 2655 Bundle0331.v7 :=
  witness% EdenMoment.prices 2655 Zone331.valid7 Bundle0331.v7
private theorem check2655 : test 2655 Bundle0331.v7 (EdenMoment.prices 2655) pk2655.result = true := by decide +kernel
theorem ok2655 : Done EdenMoment.prices 2655 := ⟨Bundle0331.v7,pk2655,check2655⟩
theorem ready : Complete prices 2652 2656 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2652) (EdenMoment.single ok2653)) (EdenMoment.merge (EdenMoment.single ok2654) (EdenMoment.single ok2655)))
end TiltSeg0663
#print axioms TiltSeg0663.ready
