import TiltDB
import TiltImport
import Zone0008
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0017

private noncomputable def pk68 : Packet EdenMoment.prices 68 Bundle0008.v4 :=
  witness% EdenMoment.prices 68 Zone8.valid4 Bundle0008.v4
private theorem check68 : test 68 Bundle0008.v4 (EdenMoment.prices 68) pk68.result = true := by decide +kernel
theorem ok68 : Done EdenMoment.prices 68 := ⟨Bundle0008.v4,pk68,check68⟩

private noncomputable def pk69 : Packet EdenMoment.prices 69 Bundle0008.v5 :=
  witness% EdenMoment.prices 69 Zone8.valid5 Bundle0008.v5
private theorem check69 : test 69 Bundle0008.v5 (EdenMoment.prices 69) pk69.result = true := by decide +kernel
theorem ok69 : Done EdenMoment.prices 69 := ⟨Bundle0008.v5,pk69,check69⟩

private noncomputable def pk70 : Packet EdenMoment.prices 70 Bundle0008.v6 :=
  witness% EdenMoment.prices 70 Zone8.valid6 Bundle0008.v6
private theorem check70 : test 70 Bundle0008.v6 (EdenMoment.prices 70) pk70.result = true := by decide +kernel
theorem ok70 : Done EdenMoment.prices 70 := ⟨Bundle0008.v6,pk70,check70⟩

private noncomputable def pk71 : Packet EdenMoment.prices 71 Bundle0008.v7 :=
  witness% EdenMoment.prices 71 Zone8.valid7 Bundle0008.v7
private theorem check71 : test 71 Bundle0008.v7 (EdenMoment.prices 71) pk71.result = true := by decide +kernel
theorem ok71 : Done EdenMoment.prices 71 := ⟨Bundle0008.v7,pk71,check71⟩
theorem ready : Complete prices 68 72 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok68) (EdenMoment.single ok69)) (EdenMoment.merge (EdenMoment.single ok70) (EdenMoment.single ok71)))
end TiltSeg0017
#print axioms TiltSeg0017.ready
