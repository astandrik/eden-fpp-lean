import TiltDB
import TiltImport
import Zone0744
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1488

private noncomputable def pk5952 : Packet EdenMoment.prices 5952 Bundle0744.v0 :=
  witness% EdenMoment.prices 5952 Zone744.valid0 Bundle0744.v0
private theorem check5952 : test 5952 Bundle0744.v0 (EdenMoment.prices 5952) pk5952.result = true := by decide +kernel
theorem ok5952 : Done EdenMoment.prices 5952 := ⟨Bundle0744.v0,pk5952,check5952⟩

private noncomputable def pk5953 : Packet EdenMoment.prices 5953 Bundle0744.v1 :=
  witness% EdenMoment.prices 5953 Zone744.valid1 Bundle0744.v1
private theorem check5953 : test 5953 Bundle0744.v1 (EdenMoment.prices 5953) pk5953.result = true := by decide +kernel
theorem ok5953 : Done EdenMoment.prices 5953 := ⟨Bundle0744.v1,pk5953,check5953⟩

private noncomputable def pk5954 : Packet EdenMoment.prices 5954 Bundle0744.v2 :=
  witness% EdenMoment.prices 5954 Zone744.valid2 Bundle0744.v2
private theorem check5954 : test 5954 Bundle0744.v2 (EdenMoment.prices 5954) pk5954.result = true := by decide +kernel
theorem ok5954 : Done EdenMoment.prices 5954 := ⟨Bundle0744.v2,pk5954,check5954⟩

private noncomputable def pk5955 : Packet EdenMoment.prices 5955 Bundle0744.v3 :=
  witness% EdenMoment.prices 5955 Zone744.valid3 Bundle0744.v3
private theorem check5955 : test 5955 Bundle0744.v3 (EdenMoment.prices 5955) pk5955.result = true := by decide +kernel
theorem ok5955 : Done EdenMoment.prices 5955 := ⟨Bundle0744.v3,pk5955,check5955⟩
theorem ready : Complete prices 5952 5956 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5952) (EdenMoment.single ok5953)) (EdenMoment.merge (EdenMoment.single ok5954) (EdenMoment.single ok5955)))
end TiltSeg1488
#print axioms TiltSeg1488.ready
