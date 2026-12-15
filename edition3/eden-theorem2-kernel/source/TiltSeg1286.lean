import TiltDB
import TiltImport
import Zone0643
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1286

private noncomputable def pk5144 : Packet EdenMoment.prices 5144 Bundle0643.v0 :=
  witness% EdenMoment.prices 5144 Zone643.valid0 Bundle0643.v0
private theorem check5144 : test 5144 Bundle0643.v0 (EdenMoment.prices 5144) pk5144.result = true := by decide +kernel
theorem ok5144 : Done EdenMoment.prices 5144 := ⟨Bundle0643.v0,pk5144,check5144⟩

private noncomputable def pk5145 : Packet EdenMoment.prices 5145 Bundle0643.v1 :=
  witness% EdenMoment.prices 5145 Zone643.valid1 Bundle0643.v1
private theorem check5145 : test 5145 Bundle0643.v1 (EdenMoment.prices 5145) pk5145.result = true := by decide +kernel
theorem ok5145 : Done EdenMoment.prices 5145 := ⟨Bundle0643.v1,pk5145,check5145⟩

private noncomputable def pk5146 : Packet EdenMoment.prices 5146 Bundle0643.v2 :=
  witness% EdenMoment.prices 5146 Zone643.valid2 Bundle0643.v2
private theorem check5146 : test 5146 Bundle0643.v2 (EdenMoment.prices 5146) pk5146.result = true := by decide +kernel
theorem ok5146 : Done EdenMoment.prices 5146 := ⟨Bundle0643.v2,pk5146,check5146⟩

private noncomputable def pk5147 : Packet EdenMoment.prices 5147 Bundle0643.v3 :=
  witness% EdenMoment.prices 5147 Zone643.valid3 Bundle0643.v3
private theorem check5147 : test 5147 Bundle0643.v3 (EdenMoment.prices 5147) pk5147.result = true := by decide +kernel
theorem ok5147 : Done EdenMoment.prices 5147 := ⟨Bundle0643.v3,pk5147,check5147⟩
theorem ready : Complete prices 5144 5148 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5144) (EdenMoment.single ok5145)) (EdenMoment.merge (EdenMoment.single ok5146) (EdenMoment.single ok5147)))
end TiltSeg1286
#print axioms TiltSeg1286.ready
