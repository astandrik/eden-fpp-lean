import TiltDB
import TiltImport
import Zone0635
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1270

private noncomputable def pk5080 : Packet EdenMoment.prices 5080 Bundle0635.v0 :=
  witness% EdenMoment.prices 5080 Zone635.valid0 Bundle0635.v0
private theorem check5080 : test 5080 Bundle0635.v0 (EdenMoment.prices 5080) pk5080.result = true := by decide +kernel
theorem ok5080 : Done EdenMoment.prices 5080 := ⟨Bundle0635.v0,pk5080,check5080⟩

private noncomputable def pk5081 : Packet EdenMoment.prices 5081 Bundle0635.v1 :=
  witness% EdenMoment.prices 5081 Zone635.valid1 Bundle0635.v1
private theorem check5081 : test 5081 Bundle0635.v1 (EdenMoment.prices 5081) pk5081.result = true := by decide +kernel
theorem ok5081 : Done EdenMoment.prices 5081 := ⟨Bundle0635.v1,pk5081,check5081⟩

private noncomputable def pk5082 : Packet EdenMoment.prices 5082 Bundle0635.v2 :=
  witness% EdenMoment.prices 5082 Zone635.valid2 Bundle0635.v2
private theorem check5082 : test 5082 Bundle0635.v2 (EdenMoment.prices 5082) pk5082.result = true := by decide +kernel
theorem ok5082 : Done EdenMoment.prices 5082 := ⟨Bundle0635.v2,pk5082,check5082⟩

private noncomputable def pk5083 : Packet EdenMoment.prices 5083 Bundle0635.v3 :=
  witness% EdenMoment.prices 5083 Zone635.valid3 Bundle0635.v3
private theorem check5083 : test 5083 Bundle0635.v3 (EdenMoment.prices 5083) pk5083.result = true := by decide +kernel
theorem ok5083 : Done EdenMoment.prices 5083 := ⟨Bundle0635.v3,pk5083,check5083⟩
theorem ready : Complete prices 5080 5084 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5080) (EdenMoment.single ok5081)) (EdenMoment.merge (EdenMoment.single ok5082) (EdenMoment.single ok5083)))
end TiltSeg1270
#print axioms TiltSeg1270.ready
