import TiltDB
import TiltImport
import Zone0375
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0751

private noncomputable def pk3004 : Packet EdenMoment.prices 3004 Bundle0375.v4 :=
  witness% EdenMoment.prices 3004 Zone375.valid4 Bundle0375.v4
private theorem check3004 : test 3004 Bundle0375.v4 (EdenMoment.prices 3004) pk3004.result = true := by decide +kernel
theorem ok3004 : Done EdenMoment.prices 3004 := ⟨Bundle0375.v4,pk3004,check3004⟩

private noncomputable def pk3005 : Packet EdenMoment.prices 3005 Bundle0375.v5 :=
  witness% EdenMoment.prices 3005 Zone375.valid5 Bundle0375.v5
private theorem check3005 : test 3005 Bundle0375.v5 (EdenMoment.prices 3005) pk3005.result = true := by decide +kernel
theorem ok3005 : Done EdenMoment.prices 3005 := ⟨Bundle0375.v5,pk3005,check3005⟩

private noncomputable def pk3006 : Packet EdenMoment.prices 3006 Bundle0375.v6 :=
  witness% EdenMoment.prices 3006 Zone375.valid6 Bundle0375.v6
private theorem check3006 : test 3006 Bundle0375.v6 (EdenMoment.prices 3006) pk3006.result = true := by decide +kernel
theorem ok3006 : Done EdenMoment.prices 3006 := ⟨Bundle0375.v6,pk3006,check3006⟩

private noncomputable def pk3007 : Packet EdenMoment.prices 3007 Bundle0375.v7 :=
  witness% EdenMoment.prices 3007 Zone375.valid7 Bundle0375.v7
private theorem check3007 : test 3007 Bundle0375.v7 (EdenMoment.prices 3007) pk3007.result = true := by decide +kernel
theorem ok3007 : Done EdenMoment.prices 3007 := ⟨Bundle0375.v7,pk3007,check3007⟩
theorem ready : Complete prices 3004 3008 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3004) (EdenMoment.single ok3005)) (EdenMoment.merge (EdenMoment.single ok3006) (EdenMoment.single ok3007)))
end TiltSeg0751
#print axioms TiltSeg0751.ready
