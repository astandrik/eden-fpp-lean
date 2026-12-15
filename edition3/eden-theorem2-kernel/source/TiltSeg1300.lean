import TiltDB
import TiltImport
import Zone0650
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1300

private noncomputable def pk5200 : Packet EdenMoment.prices 5200 Bundle0650.v0 :=
  witness% EdenMoment.prices 5200 Zone650.valid0 Bundle0650.v0
private theorem check5200 : test 5200 Bundle0650.v0 (EdenMoment.prices 5200) pk5200.result = true := by decide +kernel
theorem ok5200 : Done EdenMoment.prices 5200 := ⟨Bundle0650.v0,pk5200,check5200⟩

private noncomputable def pk5201 : Packet EdenMoment.prices 5201 Bundle0650.v1 :=
  witness% EdenMoment.prices 5201 Zone650.valid1 Bundle0650.v1
private theorem check5201 : test 5201 Bundle0650.v1 (EdenMoment.prices 5201) pk5201.result = true := by decide +kernel
theorem ok5201 : Done EdenMoment.prices 5201 := ⟨Bundle0650.v1,pk5201,check5201⟩

private noncomputable def pk5202 : Packet EdenMoment.prices 5202 Bundle0650.v2 :=
  witness% EdenMoment.prices 5202 Zone650.valid2 Bundle0650.v2
private theorem check5202 : test 5202 Bundle0650.v2 (EdenMoment.prices 5202) pk5202.result = true := by decide +kernel
theorem ok5202 : Done EdenMoment.prices 5202 := ⟨Bundle0650.v2,pk5202,check5202⟩

private noncomputable def pk5203 : Packet EdenMoment.prices 5203 Bundle0650.v3 :=
  witness% EdenMoment.prices 5203 Zone650.valid3 Bundle0650.v3
private theorem check5203 : test 5203 Bundle0650.v3 (EdenMoment.prices 5203) pk5203.result = true := by decide +kernel
theorem ok5203 : Done EdenMoment.prices 5203 := ⟨Bundle0650.v3,pk5203,check5203⟩
theorem ready : Complete prices 5200 5204 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5200) (EdenMoment.single ok5201)) (EdenMoment.merge (EdenMoment.single ok5202) (EdenMoment.single ok5203)))
end TiltSeg1300
#print axioms TiltSeg1300.ready
