import TiltDB
import TiltImport
import Zone0163
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0327

private noncomputable def pk1308 : Packet EdenMoment.prices 1308 Bundle0163.v4 :=
  witness% EdenMoment.prices 1308 Zone163.valid4 Bundle0163.v4
private theorem check1308 : test 1308 Bundle0163.v4 (EdenMoment.prices 1308) pk1308.result = true := by decide +kernel
theorem ok1308 : Done EdenMoment.prices 1308 := ⟨Bundle0163.v4,pk1308,check1308⟩

private noncomputable def pk1309 : Packet EdenMoment.prices 1309 Bundle0163.v5 :=
  witness% EdenMoment.prices 1309 Zone163.valid5 Bundle0163.v5
private theorem check1309 : test 1309 Bundle0163.v5 (EdenMoment.prices 1309) pk1309.result = true := by decide +kernel
theorem ok1309 : Done EdenMoment.prices 1309 := ⟨Bundle0163.v5,pk1309,check1309⟩

private noncomputable def pk1310 : Packet EdenMoment.prices 1310 Bundle0163.v6 :=
  witness% EdenMoment.prices 1310 Zone163.valid6 Bundle0163.v6
private theorem check1310 : test 1310 Bundle0163.v6 (EdenMoment.prices 1310) pk1310.result = true := by decide +kernel
theorem ok1310 : Done EdenMoment.prices 1310 := ⟨Bundle0163.v6,pk1310,check1310⟩

private noncomputable def pk1311 : Packet EdenMoment.prices 1311 Bundle0163.v7 :=
  witness% EdenMoment.prices 1311 Zone163.valid7 Bundle0163.v7
private theorem check1311 : test 1311 Bundle0163.v7 (EdenMoment.prices 1311) pk1311.result = true := by decide +kernel
theorem ok1311 : Done EdenMoment.prices 1311 := ⟨Bundle0163.v7,pk1311,check1311⟩
theorem ready : Complete prices 1308 1312 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1308) (EdenMoment.single ok1309)) (EdenMoment.merge (EdenMoment.single ok1310) (EdenMoment.single ok1311)))
end TiltSeg0327
#print axioms TiltSeg0327.ready
