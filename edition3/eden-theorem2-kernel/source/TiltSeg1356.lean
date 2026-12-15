import TiltDB
import TiltImport
import Zone0678
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1356

private noncomputable def pk5424 : Packet EdenMoment.prices 5424 Bundle0678.v0 :=
  witness% EdenMoment.prices 5424 Zone678.valid0 Bundle0678.v0
private theorem check5424 : test 5424 Bundle0678.v0 (EdenMoment.prices 5424) pk5424.result = true := by decide +kernel
theorem ok5424 : Done EdenMoment.prices 5424 := ⟨Bundle0678.v0,pk5424,check5424⟩

private noncomputable def pk5425 : Packet EdenMoment.prices 5425 Bundle0678.v1 :=
  witness% EdenMoment.prices 5425 Zone678.valid1 Bundle0678.v1
private theorem check5425 : test 5425 Bundle0678.v1 (EdenMoment.prices 5425) pk5425.result = true := by decide +kernel
theorem ok5425 : Done EdenMoment.prices 5425 := ⟨Bundle0678.v1,pk5425,check5425⟩

private noncomputable def pk5426 : Packet EdenMoment.prices 5426 Bundle0678.v2 :=
  witness% EdenMoment.prices 5426 Zone678.valid2 Bundle0678.v2
private theorem check5426 : test 5426 Bundle0678.v2 (EdenMoment.prices 5426) pk5426.result = true := by decide +kernel
theorem ok5426 : Done EdenMoment.prices 5426 := ⟨Bundle0678.v2,pk5426,check5426⟩

private noncomputable def pk5427 : Packet EdenMoment.prices 5427 Bundle0678.v3 :=
  witness% EdenMoment.prices 5427 Zone678.valid3 Bundle0678.v3
private theorem check5427 : test 5427 Bundle0678.v3 (EdenMoment.prices 5427) pk5427.result = true := by decide +kernel
theorem ok5427 : Done EdenMoment.prices 5427 := ⟨Bundle0678.v3,pk5427,check5427⟩
theorem ready : Complete prices 5424 5428 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5424) (EdenMoment.single ok5425)) (EdenMoment.merge (EdenMoment.single ok5426) (EdenMoment.single ok5427)))
end TiltSeg1356
#print axioms TiltSeg1356.ready
