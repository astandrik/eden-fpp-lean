import TiltDB
import TiltImport
import Zone0643
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1287

private noncomputable def pk5148 : Packet EdenMoment.prices 5148 Bundle0643.v4 :=
  witness% EdenMoment.prices 5148 Zone643.valid4 Bundle0643.v4
private theorem check5148 : test 5148 Bundle0643.v4 (EdenMoment.prices 5148) pk5148.result = true := by decide +kernel
theorem ok5148 : Done EdenMoment.prices 5148 := ⟨Bundle0643.v4,pk5148,check5148⟩

private noncomputable def pk5149 : Packet EdenMoment.prices 5149 Bundle0643.v5 :=
  witness% EdenMoment.prices 5149 Zone643.valid5 Bundle0643.v5
private theorem check5149 : test 5149 Bundle0643.v5 (EdenMoment.prices 5149) pk5149.result = true := by decide +kernel
theorem ok5149 : Done EdenMoment.prices 5149 := ⟨Bundle0643.v5,pk5149,check5149⟩

private noncomputable def pk5150 : Packet EdenMoment.prices 5150 Bundle0643.v6 :=
  witness% EdenMoment.prices 5150 Zone643.valid6 Bundle0643.v6
private theorem check5150 : test 5150 Bundle0643.v6 (EdenMoment.prices 5150) pk5150.result = true := by decide +kernel
theorem ok5150 : Done EdenMoment.prices 5150 := ⟨Bundle0643.v6,pk5150,check5150⟩

private noncomputable def pk5151 : Packet EdenMoment.prices 5151 Bundle0643.v7 :=
  witness% EdenMoment.prices 5151 Zone643.valid7 Bundle0643.v7
private theorem check5151 : test 5151 Bundle0643.v7 (EdenMoment.prices 5151) pk5151.result = true := by decide +kernel
theorem ok5151 : Done EdenMoment.prices 5151 := ⟨Bundle0643.v7,pk5151,check5151⟩
theorem ready : Complete prices 5148 5152 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5148) (EdenMoment.single ok5149)) (EdenMoment.merge (EdenMoment.single ok5150) (EdenMoment.single ok5151)))
end TiltSeg1287
#print axioms TiltSeg1287.ready
