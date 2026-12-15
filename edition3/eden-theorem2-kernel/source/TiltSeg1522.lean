import TiltDB
import TiltImport
import Zone0761
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1522

private noncomputable def pk6088 : Packet EdenMoment.prices 6088 Bundle0761.v0 :=
  witness% EdenMoment.prices 6088 Zone761.valid0 Bundle0761.v0
private theorem check6088 : test 6088 Bundle0761.v0 (EdenMoment.prices 6088) pk6088.result = true := by decide +kernel
theorem ok6088 : Done EdenMoment.prices 6088 := ⟨Bundle0761.v0,pk6088,check6088⟩

private noncomputable def pk6089 : Packet EdenMoment.prices 6089 Bundle0761.v1 :=
  witness% EdenMoment.prices 6089 Zone761.valid1 Bundle0761.v1
private theorem check6089 : test 6089 Bundle0761.v1 (EdenMoment.prices 6089) pk6089.result = true := by decide +kernel
theorem ok6089 : Done EdenMoment.prices 6089 := ⟨Bundle0761.v1,pk6089,check6089⟩

private noncomputable def pk6090 : Packet EdenMoment.prices 6090 Bundle0761.v2 :=
  witness% EdenMoment.prices 6090 Zone761.valid2 Bundle0761.v2
private theorem check6090 : test 6090 Bundle0761.v2 (EdenMoment.prices 6090) pk6090.result = true := by decide +kernel
theorem ok6090 : Done EdenMoment.prices 6090 := ⟨Bundle0761.v2,pk6090,check6090⟩

private noncomputable def pk6091 : Packet EdenMoment.prices 6091 Bundle0761.v3 :=
  witness% EdenMoment.prices 6091 Zone761.valid3 Bundle0761.v3
private theorem check6091 : test 6091 Bundle0761.v3 (EdenMoment.prices 6091) pk6091.result = true := by decide +kernel
theorem ok6091 : Done EdenMoment.prices 6091 := ⟨Bundle0761.v3,pk6091,check6091⟩
theorem ready : Complete prices 6088 6092 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6088) (EdenMoment.single ok6089)) (EdenMoment.merge (EdenMoment.single ok6090) (EdenMoment.single ok6091)))
end TiltSeg1522
#print axioms TiltSeg1522.ready
