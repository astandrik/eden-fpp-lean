import TiltDB
import TiltImport
import Zone0673
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1346

private noncomputable def pk5384 : Packet EdenMoment.prices 5384 Bundle0673.v0 :=
  witness% EdenMoment.prices 5384 Zone673.valid0 Bundle0673.v0
private theorem check5384 : test 5384 Bundle0673.v0 (EdenMoment.prices 5384) pk5384.result = true := by decide +kernel
theorem ok5384 : Done EdenMoment.prices 5384 := ⟨Bundle0673.v0,pk5384,check5384⟩

private noncomputable def pk5385 : Packet EdenMoment.prices 5385 Bundle0673.v1 :=
  witness% EdenMoment.prices 5385 Zone673.valid1 Bundle0673.v1
private theorem check5385 : test 5385 Bundle0673.v1 (EdenMoment.prices 5385) pk5385.result = true := by decide +kernel
theorem ok5385 : Done EdenMoment.prices 5385 := ⟨Bundle0673.v1,pk5385,check5385⟩

private noncomputable def pk5386 : Packet EdenMoment.prices 5386 Bundle0673.v2 :=
  witness% EdenMoment.prices 5386 Zone673.valid2 Bundle0673.v2
private theorem check5386 : test 5386 Bundle0673.v2 (EdenMoment.prices 5386) pk5386.result = true := by decide +kernel
theorem ok5386 : Done EdenMoment.prices 5386 := ⟨Bundle0673.v2,pk5386,check5386⟩

private noncomputable def pk5387 : Packet EdenMoment.prices 5387 Bundle0673.v3 :=
  witness% EdenMoment.prices 5387 Zone673.valid3 Bundle0673.v3
private theorem check5387 : test 5387 Bundle0673.v3 (EdenMoment.prices 5387) pk5387.result = true := by decide +kernel
theorem ok5387 : Done EdenMoment.prices 5387 := ⟨Bundle0673.v3,pk5387,check5387⟩
theorem ready : Complete prices 5384 5388 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5384) (EdenMoment.single ok5385)) (EdenMoment.merge (EdenMoment.single ok5386) (EdenMoment.single ok5387)))
end TiltSeg1346
#print axioms TiltSeg1346.ready
