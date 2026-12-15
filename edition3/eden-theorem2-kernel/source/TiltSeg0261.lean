import TiltDB
import TiltImport
import Zone0130
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0261

private noncomputable def pk1044 : Packet EdenMoment.prices 1044 Bundle0130.v4 :=
  witness% EdenMoment.prices 1044 Zone130.valid4 Bundle0130.v4
private theorem check1044 : test 1044 Bundle0130.v4 (EdenMoment.prices 1044) pk1044.result = true := by decide +kernel
theorem ok1044 : Done EdenMoment.prices 1044 := ⟨Bundle0130.v4,pk1044,check1044⟩

private noncomputable def pk1045 : Packet EdenMoment.prices 1045 Bundle0130.v5 :=
  witness% EdenMoment.prices 1045 Zone130.valid5 Bundle0130.v5
private theorem check1045 : test 1045 Bundle0130.v5 (EdenMoment.prices 1045) pk1045.result = true := by decide +kernel
theorem ok1045 : Done EdenMoment.prices 1045 := ⟨Bundle0130.v5,pk1045,check1045⟩

private noncomputable def pk1046 : Packet EdenMoment.prices 1046 Bundle0130.v6 :=
  witness% EdenMoment.prices 1046 Zone130.valid6 Bundle0130.v6
private theorem check1046 : test 1046 Bundle0130.v6 (EdenMoment.prices 1046) pk1046.result = true := by decide +kernel
theorem ok1046 : Done EdenMoment.prices 1046 := ⟨Bundle0130.v6,pk1046,check1046⟩

private noncomputable def pk1047 : Packet EdenMoment.prices 1047 Bundle0130.v7 :=
  witness% EdenMoment.prices 1047 Zone130.valid7 Bundle0130.v7
private theorem check1047 : test 1047 Bundle0130.v7 (EdenMoment.prices 1047) pk1047.result = true := by decide +kernel
theorem ok1047 : Done EdenMoment.prices 1047 := ⟨Bundle0130.v7,pk1047,check1047⟩
theorem ready : Complete prices 1044 1048 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1044) (EdenMoment.single ok1045)) (EdenMoment.merge (EdenMoment.single ok1046) (EdenMoment.single ok1047)))
end TiltSeg0261
#print axioms TiltSeg0261.ready
