import TiltDB
import TiltImport
import Zone0025
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0050

private noncomputable def pk200 : Packet EdenMoment.prices 200 Bundle0025.v0 :=
  witness% EdenMoment.prices 200 Zone25.valid0 Bundle0025.v0
private theorem check200 : test 200 Bundle0025.v0 (EdenMoment.prices 200) pk200.result = true := by decide +kernel
theorem ok200 : Done EdenMoment.prices 200 := ⟨Bundle0025.v0,pk200,check200⟩

private noncomputable def pk201 : Packet EdenMoment.prices 201 Bundle0025.v1 :=
  witness% EdenMoment.prices 201 Zone25.valid1 Bundle0025.v1
private theorem check201 : test 201 Bundle0025.v1 (EdenMoment.prices 201) pk201.result = true := by decide +kernel
theorem ok201 : Done EdenMoment.prices 201 := ⟨Bundle0025.v1,pk201,check201⟩

private noncomputable def pk202 : Packet EdenMoment.prices 202 Bundle0025.v2 :=
  witness% EdenMoment.prices 202 Zone25.valid2 Bundle0025.v2
private theorem check202 : test 202 Bundle0025.v2 (EdenMoment.prices 202) pk202.result = true := by decide +kernel
theorem ok202 : Done EdenMoment.prices 202 := ⟨Bundle0025.v2,pk202,check202⟩

private noncomputable def pk203 : Packet EdenMoment.prices 203 Bundle0025.v3 :=
  witness% EdenMoment.prices 203 Zone25.valid3 Bundle0025.v3
private theorem check203 : test 203 Bundle0025.v3 (EdenMoment.prices 203) pk203.result = true := by decide +kernel
theorem ok203 : Done EdenMoment.prices 203 := ⟨Bundle0025.v3,pk203,check203⟩
theorem ready : Complete prices 200 204 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok200) (EdenMoment.single ok201)) (EdenMoment.merge (EdenMoment.single ok202) (EdenMoment.single ok203)))
end TiltSeg0050
#print axioms TiltSeg0050.ready
