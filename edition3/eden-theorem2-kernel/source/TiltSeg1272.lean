import TiltDB
import TiltImport
import Zone0636
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1272

private noncomputable def pk5088 : Packet EdenMoment.prices 5088 Bundle0636.v0 :=
  witness% EdenMoment.prices 5088 Zone636.valid0 Bundle0636.v0
private theorem check5088 : test 5088 Bundle0636.v0 (EdenMoment.prices 5088) pk5088.result = true := by decide +kernel
theorem ok5088 : Done EdenMoment.prices 5088 := ⟨Bundle0636.v0,pk5088,check5088⟩

private noncomputable def pk5089 : Packet EdenMoment.prices 5089 Bundle0636.v1 :=
  witness% EdenMoment.prices 5089 Zone636.valid1 Bundle0636.v1
private theorem check5089 : test 5089 Bundle0636.v1 (EdenMoment.prices 5089) pk5089.result = true := by decide +kernel
theorem ok5089 : Done EdenMoment.prices 5089 := ⟨Bundle0636.v1,pk5089,check5089⟩

private noncomputable def pk5090 : Packet EdenMoment.prices 5090 Bundle0636.v2 :=
  witness% EdenMoment.prices 5090 Zone636.valid2 Bundle0636.v2
private theorem check5090 : test 5090 Bundle0636.v2 (EdenMoment.prices 5090) pk5090.result = true := by decide +kernel
theorem ok5090 : Done EdenMoment.prices 5090 := ⟨Bundle0636.v2,pk5090,check5090⟩

private noncomputable def pk5091 : Packet EdenMoment.prices 5091 Bundle0636.v3 :=
  witness% EdenMoment.prices 5091 Zone636.valid3 Bundle0636.v3
private theorem check5091 : test 5091 Bundle0636.v3 (EdenMoment.prices 5091) pk5091.result = true := by decide +kernel
theorem ok5091 : Done EdenMoment.prices 5091 := ⟨Bundle0636.v3,pk5091,check5091⟩
theorem ready : Complete prices 5088 5092 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5088) (EdenMoment.single ok5089)) (EdenMoment.merge (EdenMoment.single ok5090) (EdenMoment.single ok5091)))
end TiltSeg1272
#print axioms TiltSeg1272.ready
