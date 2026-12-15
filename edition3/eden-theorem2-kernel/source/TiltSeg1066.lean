import TiltDB
import TiltImport
import Zone0533
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1066

private noncomputable def pk4264 : Packet EdenMoment.prices 4264 Bundle0533.v0 :=
  witness% EdenMoment.prices 4264 Zone533.valid0 Bundle0533.v0
private theorem check4264 : test 4264 Bundle0533.v0 (EdenMoment.prices 4264) pk4264.result = true := by decide +kernel
theorem ok4264 : Done EdenMoment.prices 4264 := ⟨Bundle0533.v0,pk4264,check4264⟩

private noncomputable def pk4265 : Packet EdenMoment.prices 4265 Bundle0533.v1 :=
  witness% EdenMoment.prices 4265 Zone533.valid1 Bundle0533.v1
private theorem check4265 : test 4265 Bundle0533.v1 (EdenMoment.prices 4265) pk4265.result = true := by decide +kernel
theorem ok4265 : Done EdenMoment.prices 4265 := ⟨Bundle0533.v1,pk4265,check4265⟩

private noncomputable def pk4266 : Packet EdenMoment.prices 4266 Bundle0533.v2 :=
  witness% EdenMoment.prices 4266 Zone533.valid2 Bundle0533.v2
private theorem check4266 : test 4266 Bundle0533.v2 (EdenMoment.prices 4266) pk4266.result = true := by decide +kernel
theorem ok4266 : Done EdenMoment.prices 4266 := ⟨Bundle0533.v2,pk4266,check4266⟩

private noncomputable def pk4267 : Packet EdenMoment.prices 4267 Bundle0533.v3 :=
  witness% EdenMoment.prices 4267 Zone533.valid3 Bundle0533.v3
private theorem check4267 : test 4267 Bundle0533.v3 (EdenMoment.prices 4267) pk4267.result = true := by decide +kernel
theorem ok4267 : Done EdenMoment.prices 4267 := ⟨Bundle0533.v3,pk4267,check4267⟩
theorem ready : Complete prices 4264 4268 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4264) (EdenMoment.single ok4265)) (EdenMoment.merge (EdenMoment.single ok4266) (EdenMoment.single ok4267)))
end TiltSeg1066
#print axioms TiltSeg1066.ready
