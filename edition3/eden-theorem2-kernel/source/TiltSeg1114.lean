import TiltDB
import TiltImport
import Zone0557
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1114

private noncomputable def pk4456 : Packet EdenMoment.prices 4456 Bundle0557.v0 :=
  witness% EdenMoment.prices 4456 Zone557.valid0 Bundle0557.v0
private theorem check4456 : test 4456 Bundle0557.v0 (EdenMoment.prices 4456) pk4456.result = true := by decide +kernel
theorem ok4456 : Done EdenMoment.prices 4456 := ⟨Bundle0557.v0,pk4456,check4456⟩

private noncomputable def pk4457 : Packet EdenMoment.prices 4457 Bundle0557.v1 :=
  witness% EdenMoment.prices 4457 Zone557.valid1 Bundle0557.v1
private theorem check4457 : test 4457 Bundle0557.v1 (EdenMoment.prices 4457) pk4457.result = true := by decide +kernel
theorem ok4457 : Done EdenMoment.prices 4457 := ⟨Bundle0557.v1,pk4457,check4457⟩

private noncomputable def pk4458 : Packet EdenMoment.prices 4458 Bundle0557.v2 :=
  witness% EdenMoment.prices 4458 Zone557.valid2 Bundle0557.v2
private theorem check4458 : test 4458 Bundle0557.v2 (EdenMoment.prices 4458) pk4458.result = true := by decide +kernel
theorem ok4458 : Done EdenMoment.prices 4458 := ⟨Bundle0557.v2,pk4458,check4458⟩

private noncomputable def pk4459 : Packet EdenMoment.prices 4459 Bundle0557.v3 :=
  witness% EdenMoment.prices 4459 Zone557.valid3 Bundle0557.v3
private theorem check4459 : test 4459 Bundle0557.v3 (EdenMoment.prices 4459) pk4459.result = true := by decide +kernel
theorem ok4459 : Done EdenMoment.prices 4459 := ⟨Bundle0557.v3,pk4459,check4459⟩
theorem ready : Complete prices 4456 4460 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4456) (EdenMoment.single ok4457)) (EdenMoment.merge (EdenMoment.single ok4458) (EdenMoment.single ok4459)))
end TiltSeg1114
#print axioms TiltSeg1114.ready
