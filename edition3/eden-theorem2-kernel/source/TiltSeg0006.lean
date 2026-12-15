import TiltDB
import TiltImport
import Zone0003
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0006

private noncomputable def pk24 : Packet EdenMoment.prices 24 Bundle0003.v0 :=
  witness% EdenMoment.prices 24 Zone3.valid0 Bundle0003.v0
private theorem check24 : test 24 Bundle0003.v0 (EdenMoment.prices 24) pk24.result = true := by decide +kernel
theorem ok24 : Done EdenMoment.prices 24 := ⟨Bundle0003.v0,pk24,check24⟩

private noncomputable def pk25 : Packet EdenMoment.prices 25 Bundle0003.v1 :=
  witness% EdenMoment.prices 25 Zone3.valid1 Bundle0003.v1
private theorem check25 : test 25 Bundle0003.v1 (EdenMoment.prices 25) pk25.result = true := by decide +kernel
theorem ok25 : Done EdenMoment.prices 25 := ⟨Bundle0003.v1,pk25,check25⟩

private noncomputable def pk26 : Packet EdenMoment.prices 26 Bundle0003.v2 :=
  witness% EdenMoment.prices 26 Zone3.valid2 Bundle0003.v2
private theorem check26 : test 26 Bundle0003.v2 (EdenMoment.prices 26) pk26.result = true := by decide +kernel
theorem ok26 : Done EdenMoment.prices 26 := ⟨Bundle0003.v2,pk26,check26⟩

private noncomputable def pk27 : Packet EdenMoment.prices 27 Bundle0003.v3 :=
  witness% EdenMoment.prices 27 Zone3.valid3 Bundle0003.v3
private theorem check27 : test 27 Bundle0003.v3 (EdenMoment.prices 27) pk27.result = true := by decide +kernel
theorem ok27 : Done EdenMoment.prices 27 := ⟨Bundle0003.v3,pk27,check27⟩
theorem ready : Complete prices 24 28 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok24) (EdenMoment.single ok25)) (EdenMoment.merge (EdenMoment.single ok26) (EdenMoment.single ok27)))
end TiltSeg0006
#print axioms TiltSeg0006.ready
