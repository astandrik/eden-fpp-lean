import TiltDB
import TiltImport
import Zone0290
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0581

private noncomputable def pk2324 : Packet EdenMoment.prices 2324 Bundle0290.v4 :=
  witness% EdenMoment.prices 2324 Zone290.valid4 Bundle0290.v4
private theorem check2324 : test 2324 Bundle0290.v4 (EdenMoment.prices 2324) pk2324.result = true := by decide +kernel
theorem ok2324 : Done EdenMoment.prices 2324 := ⟨Bundle0290.v4,pk2324,check2324⟩

private noncomputable def pk2325 : Packet EdenMoment.prices 2325 Bundle0290.v5 :=
  witness% EdenMoment.prices 2325 Zone290.valid5 Bundle0290.v5
private theorem check2325 : test 2325 Bundle0290.v5 (EdenMoment.prices 2325) pk2325.result = true := by decide +kernel
theorem ok2325 : Done EdenMoment.prices 2325 := ⟨Bundle0290.v5,pk2325,check2325⟩

private noncomputable def pk2326 : Packet EdenMoment.prices 2326 Bundle0290.v6 :=
  witness% EdenMoment.prices 2326 Zone290.valid6 Bundle0290.v6
private theorem check2326 : test 2326 Bundle0290.v6 (EdenMoment.prices 2326) pk2326.result = true := by decide +kernel
theorem ok2326 : Done EdenMoment.prices 2326 := ⟨Bundle0290.v6,pk2326,check2326⟩

private noncomputable def pk2327 : Packet EdenMoment.prices 2327 Bundle0290.v7 :=
  witness% EdenMoment.prices 2327 Zone290.valid7 Bundle0290.v7
private theorem check2327 : test 2327 Bundle0290.v7 (EdenMoment.prices 2327) pk2327.result = true := by decide +kernel
theorem ok2327 : Done EdenMoment.prices 2327 := ⟨Bundle0290.v7,pk2327,check2327⟩
theorem ready : Complete prices 2324 2328 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2324) (EdenMoment.single ok2325)) (EdenMoment.merge (EdenMoment.single ok2326) (EdenMoment.single ok2327)))
end TiltSeg0581
#print axioms TiltSeg0581.ready
