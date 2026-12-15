import TiltDB
import TiltImport
import Zone0552
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1105

private noncomputable def pk4420 : Packet EdenMoment.prices 4420 Bundle0552.v4 :=
  witness% EdenMoment.prices 4420 Zone552.valid4 Bundle0552.v4
private theorem check4420 : test 4420 Bundle0552.v4 (EdenMoment.prices 4420) pk4420.result = true := by decide +kernel
theorem ok4420 : Done EdenMoment.prices 4420 := ⟨Bundle0552.v4,pk4420,check4420⟩

private noncomputable def pk4421 : Packet EdenMoment.prices 4421 Bundle0552.v5 :=
  witness% EdenMoment.prices 4421 Zone552.valid5 Bundle0552.v5
private theorem check4421 : test 4421 Bundle0552.v5 (EdenMoment.prices 4421) pk4421.result = true := by decide +kernel
theorem ok4421 : Done EdenMoment.prices 4421 := ⟨Bundle0552.v5,pk4421,check4421⟩

private noncomputable def pk4422 : Packet EdenMoment.prices 4422 Bundle0552.v6 :=
  witness% EdenMoment.prices 4422 Zone552.valid6 Bundle0552.v6
private theorem check4422 : test 4422 Bundle0552.v6 (EdenMoment.prices 4422) pk4422.result = true := by decide +kernel
theorem ok4422 : Done EdenMoment.prices 4422 := ⟨Bundle0552.v6,pk4422,check4422⟩

private noncomputable def pk4423 : Packet EdenMoment.prices 4423 Bundle0552.v7 :=
  witness% EdenMoment.prices 4423 Zone552.valid7 Bundle0552.v7
private theorem check4423 : test 4423 Bundle0552.v7 (EdenMoment.prices 4423) pk4423.result = true := by decide +kernel
theorem ok4423 : Done EdenMoment.prices 4423 := ⟨Bundle0552.v7,pk4423,check4423⟩
theorem ready : Complete prices 4420 4424 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4420) (EdenMoment.single ok4421)) (EdenMoment.merge (EdenMoment.single ok4422) (EdenMoment.single ok4423)))
end TiltSeg1105
#print axioms TiltSeg1105.ready
