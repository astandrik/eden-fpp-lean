import TiltDB
import TiltImport
import Zone0354
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0708

private noncomputable def pk2832 : Packet EdenMoment.prices 2832 Bundle0354.v0 :=
  witness% EdenMoment.prices 2832 Zone354.valid0 Bundle0354.v0
private theorem check2832 : test 2832 Bundle0354.v0 (EdenMoment.prices 2832) pk2832.result = true := by decide +kernel
theorem ok2832 : Done EdenMoment.prices 2832 := ⟨Bundle0354.v0,pk2832,check2832⟩

private noncomputable def pk2833 : Packet EdenMoment.prices 2833 Bundle0354.v1 :=
  witness% EdenMoment.prices 2833 Zone354.valid1 Bundle0354.v1
private theorem check2833 : test 2833 Bundle0354.v1 (EdenMoment.prices 2833) pk2833.result = true := by decide +kernel
theorem ok2833 : Done EdenMoment.prices 2833 := ⟨Bundle0354.v1,pk2833,check2833⟩

private noncomputable def pk2834 : Packet EdenMoment.prices 2834 Bundle0354.v2 :=
  witness% EdenMoment.prices 2834 Zone354.valid2 Bundle0354.v2
private theorem check2834 : test 2834 Bundle0354.v2 (EdenMoment.prices 2834) pk2834.result = true := by decide +kernel
theorem ok2834 : Done EdenMoment.prices 2834 := ⟨Bundle0354.v2,pk2834,check2834⟩

private noncomputable def pk2835 : Packet EdenMoment.prices 2835 Bundle0354.v3 :=
  witness% EdenMoment.prices 2835 Zone354.valid3 Bundle0354.v3
private theorem check2835 : test 2835 Bundle0354.v3 (EdenMoment.prices 2835) pk2835.result = true := by decide +kernel
theorem ok2835 : Done EdenMoment.prices 2835 := ⟨Bundle0354.v3,pk2835,check2835⟩
theorem ready : Complete prices 2832 2836 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2832) (EdenMoment.single ok2833)) (EdenMoment.merge (EdenMoment.single ok2834) (EdenMoment.single ok2835)))
end TiltSeg0708
#print axioms TiltSeg0708.ready
