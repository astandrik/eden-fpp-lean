import TiltDB
import TiltImport
import Zone0052
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0105

private noncomputable def pk420 : Packet EdenMoment.prices 420 Bundle0052.v4 :=
  witness% EdenMoment.prices 420 Zone52.valid4 Bundle0052.v4
private theorem check420 : test 420 Bundle0052.v4 (EdenMoment.prices 420) pk420.result = true := by decide +kernel
theorem ok420 : Done EdenMoment.prices 420 := ⟨Bundle0052.v4,pk420,check420⟩

private noncomputable def pk421 : Packet EdenMoment.prices 421 Bundle0052.v5 :=
  witness% EdenMoment.prices 421 Zone52.valid5 Bundle0052.v5
private theorem check421 : test 421 Bundle0052.v5 (EdenMoment.prices 421) pk421.result = true := by decide +kernel
theorem ok421 : Done EdenMoment.prices 421 := ⟨Bundle0052.v5,pk421,check421⟩

private noncomputable def pk422 : Packet EdenMoment.prices 422 Bundle0052.v6 :=
  witness% EdenMoment.prices 422 Zone52.valid6 Bundle0052.v6
private theorem check422 : test 422 Bundle0052.v6 (EdenMoment.prices 422) pk422.result = true := by decide +kernel
theorem ok422 : Done EdenMoment.prices 422 := ⟨Bundle0052.v6,pk422,check422⟩

private noncomputable def pk423 : Packet EdenMoment.prices 423 Bundle0052.v7 :=
  witness% EdenMoment.prices 423 Zone52.valid7 Bundle0052.v7
private theorem check423 : test 423 Bundle0052.v7 (EdenMoment.prices 423) pk423.result = true := by decide +kernel
theorem ok423 : Done EdenMoment.prices 423 := ⟨Bundle0052.v7,pk423,check423⟩
theorem ready : Complete prices 420 424 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok420) (EdenMoment.single ok421)) (EdenMoment.merge (EdenMoment.single ok422) (EdenMoment.single ok423)))
end TiltSeg0105
#print axioms TiltSeg0105.ready
