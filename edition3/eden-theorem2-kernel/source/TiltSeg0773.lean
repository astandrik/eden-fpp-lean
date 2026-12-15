import TiltDB
import TiltImport
import Zone0386
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0773

private noncomputable def pk3092 : Packet EdenMoment.prices 3092 Bundle0386.v4 :=
  witness% EdenMoment.prices 3092 Zone386.valid4 Bundle0386.v4
private theorem check3092 : test 3092 Bundle0386.v4 (EdenMoment.prices 3092) pk3092.result = true := by decide +kernel
theorem ok3092 : Done EdenMoment.prices 3092 := ⟨Bundle0386.v4,pk3092,check3092⟩

private noncomputable def pk3093 : Packet EdenMoment.prices 3093 Bundle0386.v5 :=
  witness% EdenMoment.prices 3093 Zone386.valid5 Bundle0386.v5
private theorem check3093 : test 3093 Bundle0386.v5 (EdenMoment.prices 3093) pk3093.result = true := by decide +kernel
theorem ok3093 : Done EdenMoment.prices 3093 := ⟨Bundle0386.v5,pk3093,check3093⟩

private noncomputable def pk3094 : Packet EdenMoment.prices 3094 Bundle0386.v6 :=
  witness% EdenMoment.prices 3094 Zone386.valid6 Bundle0386.v6
private theorem check3094 : test 3094 Bundle0386.v6 (EdenMoment.prices 3094) pk3094.result = true := by decide +kernel
theorem ok3094 : Done EdenMoment.prices 3094 := ⟨Bundle0386.v6,pk3094,check3094⟩

private noncomputable def pk3095 : Packet EdenMoment.prices 3095 Bundle0386.v7 :=
  witness% EdenMoment.prices 3095 Zone386.valid7 Bundle0386.v7
private theorem check3095 : test 3095 Bundle0386.v7 (EdenMoment.prices 3095) pk3095.result = true := by decide +kernel
theorem ok3095 : Done EdenMoment.prices 3095 := ⟨Bundle0386.v7,pk3095,check3095⟩
theorem ready : Complete prices 3092 3096 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3092) (EdenMoment.single ok3093)) (EdenMoment.merge (EdenMoment.single ok3094) (EdenMoment.single ok3095)))
end TiltSeg0773
#print axioms TiltSeg0773.ready
