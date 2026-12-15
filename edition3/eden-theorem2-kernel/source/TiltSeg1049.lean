import TiltDB
import TiltImport
import Zone0524
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1049

private noncomputable def pk4196 : Packet EdenMoment.prices 4196 Bundle0524.v4 :=
  witness% EdenMoment.prices 4196 Zone524.valid4 Bundle0524.v4
private theorem check4196 : test 4196 Bundle0524.v4 (EdenMoment.prices 4196) pk4196.result = true := by decide +kernel
theorem ok4196 : Done EdenMoment.prices 4196 := ⟨Bundle0524.v4,pk4196,check4196⟩

private noncomputable def pk4197 : Packet EdenMoment.prices 4197 Bundle0524.v5 :=
  witness% EdenMoment.prices 4197 Zone524.valid5 Bundle0524.v5
private theorem check4197 : test 4197 Bundle0524.v5 (EdenMoment.prices 4197) pk4197.result = true := by decide +kernel
theorem ok4197 : Done EdenMoment.prices 4197 := ⟨Bundle0524.v5,pk4197,check4197⟩

private noncomputable def pk4198 : Packet EdenMoment.prices 4198 Bundle0524.v6 :=
  witness% EdenMoment.prices 4198 Zone524.valid6 Bundle0524.v6
private theorem check4198 : test 4198 Bundle0524.v6 (EdenMoment.prices 4198) pk4198.result = true := by decide +kernel
theorem ok4198 : Done EdenMoment.prices 4198 := ⟨Bundle0524.v6,pk4198,check4198⟩

private noncomputable def pk4199 : Packet EdenMoment.prices 4199 Bundle0524.v7 :=
  witness% EdenMoment.prices 4199 Zone524.valid7 Bundle0524.v7
private theorem check4199 : test 4199 Bundle0524.v7 (EdenMoment.prices 4199) pk4199.result = true := by decide +kernel
theorem ok4199 : Done EdenMoment.prices 4199 := ⟨Bundle0524.v7,pk4199,check4199⟩
theorem ready : Complete prices 4196 4200 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4196) (EdenMoment.single ok4197)) (EdenMoment.merge (EdenMoment.single ok4198) (EdenMoment.single ok4199)))
end TiltSeg1049
#print axioms TiltSeg1049.ready
