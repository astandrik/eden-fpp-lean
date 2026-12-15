import TiltDB
import TiltImport
import Zone0700
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1400

private noncomputable def pk5600 : Packet EdenMoment.prices 5600 Bundle0700.v0 :=
  witness% EdenMoment.prices 5600 Zone700.valid0 Bundle0700.v0
private theorem check5600 : test 5600 Bundle0700.v0 (EdenMoment.prices 5600) pk5600.result = true := by decide +kernel
theorem ok5600 : Done EdenMoment.prices 5600 := ⟨Bundle0700.v0,pk5600,check5600⟩

private noncomputable def pk5601 : Packet EdenMoment.prices 5601 Bundle0700.v1 :=
  witness% EdenMoment.prices 5601 Zone700.valid1 Bundle0700.v1
private theorem check5601 : test 5601 Bundle0700.v1 (EdenMoment.prices 5601) pk5601.result = true := by decide +kernel
theorem ok5601 : Done EdenMoment.prices 5601 := ⟨Bundle0700.v1,pk5601,check5601⟩

private noncomputable def pk5602 : Packet EdenMoment.prices 5602 Bundle0700.v2 :=
  witness% EdenMoment.prices 5602 Zone700.valid2 Bundle0700.v2
private theorem check5602 : test 5602 Bundle0700.v2 (EdenMoment.prices 5602) pk5602.result = true := by decide +kernel
theorem ok5602 : Done EdenMoment.prices 5602 := ⟨Bundle0700.v2,pk5602,check5602⟩

private noncomputable def pk5603 : Packet EdenMoment.prices 5603 Bundle0700.v3 :=
  witness% EdenMoment.prices 5603 Zone700.valid3 Bundle0700.v3
private theorem check5603 : test 5603 Bundle0700.v3 (EdenMoment.prices 5603) pk5603.result = true := by decide +kernel
theorem ok5603 : Done EdenMoment.prices 5603 := ⟨Bundle0700.v3,pk5603,check5603⟩
theorem ready : Complete prices 5600 5604 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5600) (EdenMoment.single ok5601)) (EdenMoment.merge (EdenMoment.single ok5602) (EdenMoment.single ok5603)))
end TiltSeg1400
#print axioms TiltSeg1400.ready
