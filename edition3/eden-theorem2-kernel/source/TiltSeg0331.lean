import TiltDB
import TiltImport
import Zone0165
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0331

private noncomputable def pk1324 : Packet EdenMoment.prices 1324 Bundle0165.v4 :=
  witness% EdenMoment.prices 1324 Zone165.valid4 Bundle0165.v4
private theorem check1324 : test 1324 Bundle0165.v4 (EdenMoment.prices 1324) pk1324.result = true := by decide +kernel
theorem ok1324 : Done EdenMoment.prices 1324 := ⟨Bundle0165.v4,pk1324,check1324⟩

private noncomputable def pk1325 : Packet EdenMoment.prices 1325 Bundle0165.v5 :=
  witness% EdenMoment.prices 1325 Zone165.valid5 Bundle0165.v5
private theorem check1325 : test 1325 Bundle0165.v5 (EdenMoment.prices 1325) pk1325.result = true := by decide +kernel
theorem ok1325 : Done EdenMoment.prices 1325 := ⟨Bundle0165.v5,pk1325,check1325⟩

private noncomputable def pk1326 : Packet EdenMoment.prices 1326 Bundle0165.v6 :=
  witness% EdenMoment.prices 1326 Zone165.valid6 Bundle0165.v6
private theorem check1326 : test 1326 Bundle0165.v6 (EdenMoment.prices 1326) pk1326.result = true := by decide +kernel
theorem ok1326 : Done EdenMoment.prices 1326 := ⟨Bundle0165.v6,pk1326,check1326⟩

private noncomputable def pk1327 : Packet EdenMoment.prices 1327 Bundle0165.v7 :=
  witness% EdenMoment.prices 1327 Zone165.valid7 Bundle0165.v7
private theorem check1327 : test 1327 Bundle0165.v7 (EdenMoment.prices 1327) pk1327.result = true := by decide +kernel
theorem ok1327 : Done EdenMoment.prices 1327 := ⟨Bundle0165.v7,pk1327,check1327⟩
theorem ready : Complete prices 1324 1328 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1324) (EdenMoment.single ok1325)) (EdenMoment.merge (EdenMoment.single ok1326) (EdenMoment.single ok1327)))
end TiltSeg0331
#print axioms TiltSeg0331.ready
