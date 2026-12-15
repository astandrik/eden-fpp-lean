import TiltDB
import TiltImport
import Zone0167
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0335

private noncomputable def pk1340 : Packet EdenMoment.prices 1340 Bundle0167.v4 :=
  witness% EdenMoment.prices 1340 Zone167.valid4 Bundle0167.v4
private theorem check1340 : test 1340 Bundle0167.v4 (EdenMoment.prices 1340) pk1340.result = true := by decide +kernel
theorem ok1340 : Done EdenMoment.prices 1340 := ⟨Bundle0167.v4,pk1340,check1340⟩

private noncomputable def pk1341 : Packet EdenMoment.prices 1341 Bundle0167.v5 :=
  witness% EdenMoment.prices 1341 Zone167.valid5 Bundle0167.v5
private theorem check1341 : test 1341 Bundle0167.v5 (EdenMoment.prices 1341) pk1341.result = true := by decide +kernel
theorem ok1341 : Done EdenMoment.prices 1341 := ⟨Bundle0167.v5,pk1341,check1341⟩

private noncomputable def pk1342 : Packet EdenMoment.prices 1342 Bundle0167.v6 :=
  witness% EdenMoment.prices 1342 Zone167.valid6 Bundle0167.v6
private theorem check1342 : test 1342 Bundle0167.v6 (EdenMoment.prices 1342) pk1342.result = true := by decide +kernel
theorem ok1342 : Done EdenMoment.prices 1342 := ⟨Bundle0167.v6,pk1342,check1342⟩

private noncomputable def pk1343 : Packet EdenMoment.prices 1343 Bundle0167.v7 :=
  witness% EdenMoment.prices 1343 Zone167.valid7 Bundle0167.v7
private theorem check1343 : test 1343 Bundle0167.v7 (EdenMoment.prices 1343) pk1343.result = true := by decide +kernel
theorem ok1343 : Done EdenMoment.prices 1343 := ⟨Bundle0167.v7,pk1343,check1343⟩
theorem ready : Complete prices 1340 1344 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1340) (EdenMoment.single ok1341)) (EdenMoment.merge (EdenMoment.single ok1342) (EdenMoment.single ok1343)))
end TiltSeg0335
#print axioms TiltSeg0335.ready
