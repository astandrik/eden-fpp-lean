import TiltDB
import TiltImport
import Zone0540
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1081

private noncomputable def pk4324 : Packet EdenMoment.prices 4324 Bundle0540.v4 :=
  witness% EdenMoment.prices 4324 Zone540.valid4 Bundle0540.v4
private theorem check4324 : test 4324 Bundle0540.v4 (EdenMoment.prices 4324) pk4324.result = true := by decide +kernel
theorem ok4324 : Done EdenMoment.prices 4324 := ⟨Bundle0540.v4,pk4324,check4324⟩

private noncomputable def pk4325 : Packet EdenMoment.prices 4325 Bundle0540.v5 :=
  witness% EdenMoment.prices 4325 Zone540.valid5 Bundle0540.v5
private theorem check4325 : test 4325 Bundle0540.v5 (EdenMoment.prices 4325) pk4325.result = true := by decide +kernel
theorem ok4325 : Done EdenMoment.prices 4325 := ⟨Bundle0540.v5,pk4325,check4325⟩

private noncomputable def pk4326 : Packet EdenMoment.prices 4326 Bundle0540.v6 :=
  witness% EdenMoment.prices 4326 Zone540.valid6 Bundle0540.v6
private theorem check4326 : test 4326 Bundle0540.v6 (EdenMoment.prices 4326) pk4326.result = true := by decide +kernel
theorem ok4326 : Done EdenMoment.prices 4326 := ⟨Bundle0540.v6,pk4326,check4326⟩

private noncomputable def pk4327 : Packet EdenMoment.prices 4327 Bundle0540.v7 :=
  witness% EdenMoment.prices 4327 Zone540.valid7 Bundle0540.v7
private theorem check4327 : test 4327 Bundle0540.v7 (EdenMoment.prices 4327) pk4327.result = true := by decide +kernel
theorem ok4327 : Done EdenMoment.prices 4327 := ⟨Bundle0540.v7,pk4327,check4327⟩
theorem ready : Complete prices 4324 4328 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4324) (EdenMoment.single ok4325)) (EdenMoment.merge (EdenMoment.single ok4326) (EdenMoment.single ok4327)))
end TiltSeg1081
#print axioms TiltSeg1081.ready
