import TiltDB
import TiltImport
import Zone0334
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0669

private noncomputable def pk2676 : Packet EdenMoment.prices 2676 Bundle0334.v4 :=
  witness% EdenMoment.prices 2676 Zone334.valid4 Bundle0334.v4
private theorem check2676 : test 2676 Bundle0334.v4 (EdenMoment.prices 2676) pk2676.result = true := by decide +kernel
theorem ok2676 : Done EdenMoment.prices 2676 := ⟨Bundle0334.v4,pk2676,check2676⟩

private noncomputable def pk2677 : Packet EdenMoment.prices 2677 Bundle0334.v5 :=
  witness% EdenMoment.prices 2677 Zone334.valid5 Bundle0334.v5
private theorem check2677 : test 2677 Bundle0334.v5 (EdenMoment.prices 2677) pk2677.result = true := by decide +kernel
theorem ok2677 : Done EdenMoment.prices 2677 := ⟨Bundle0334.v5,pk2677,check2677⟩

private noncomputable def pk2678 : Packet EdenMoment.prices 2678 Bundle0334.v6 :=
  witness% EdenMoment.prices 2678 Zone334.valid6 Bundle0334.v6
private theorem check2678 : test 2678 Bundle0334.v6 (EdenMoment.prices 2678) pk2678.result = true := by decide +kernel
theorem ok2678 : Done EdenMoment.prices 2678 := ⟨Bundle0334.v6,pk2678,check2678⟩

private noncomputable def pk2679 : Packet EdenMoment.prices 2679 Bundle0334.v7 :=
  witness% EdenMoment.prices 2679 Zone334.valid7 Bundle0334.v7
private theorem check2679 : test 2679 Bundle0334.v7 (EdenMoment.prices 2679) pk2679.result = true := by decide +kernel
theorem ok2679 : Done EdenMoment.prices 2679 := ⟨Bundle0334.v7,pk2679,check2679⟩
theorem ready : Complete prices 2676 2680 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2676) (EdenMoment.single ok2677)) (EdenMoment.merge (EdenMoment.single ok2678) (EdenMoment.single ok2679)))
end TiltSeg0669
#print axioms TiltSeg0669.ready
