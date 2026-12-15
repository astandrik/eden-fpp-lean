import TiltDB
import TiltImport
import Zone0261
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0522

private noncomputable def pk2088 : Packet EdenMoment.prices 2088 Bundle0261.v0 :=
  witness% EdenMoment.prices 2088 Zone261.valid0 Bundle0261.v0
private theorem check2088 : test 2088 Bundle0261.v0 (EdenMoment.prices 2088) pk2088.result = true := by decide +kernel
theorem ok2088 : Done EdenMoment.prices 2088 := ⟨Bundle0261.v0,pk2088,check2088⟩

private noncomputable def pk2089 : Packet EdenMoment.prices 2089 Bundle0261.v1 :=
  witness% EdenMoment.prices 2089 Zone261.valid1 Bundle0261.v1
private theorem check2089 : test 2089 Bundle0261.v1 (EdenMoment.prices 2089) pk2089.result = true := by decide +kernel
theorem ok2089 : Done EdenMoment.prices 2089 := ⟨Bundle0261.v1,pk2089,check2089⟩

private noncomputable def pk2090 : Packet EdenMoment.prices 2090 Bundle0261.v2 :=
  witness% EdenMoment.prices 2090 Zone261.valid2 Bundle0261.v2
private theorem check2090 : test 2090 Bundle0261.v2 (EdenMoment.prices 2090) pk2090.result = true := by decide +kernel
theorem ok2090 : Done EdenMoment.prices 2090 := ⟨Bundle0261.v2,pk2090,check2090⟩

private noncomputable def pk2091 : Packet EdenMoment.prices 2091 Bundle0261.v3 :=
  witness% EdenMoment.prices 2091 Zone261.valid3 Bundle0261.v3
private theorem check2091 : test 2091 Bundle0261.v3 (EdenMoment.prices 2091) pk2091.result = true := by decide +kernel
theorem ok2091 : Done EdenMoment.prices 2091 := ⟨Bundle0261.v3,pk2091,check2091⟩
theorem ready : Complete prices 2088 2092 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2088) (EdenMoment.single ok2089)) (EdenMoment.merge (EdenMoment.single ok2090) (EdenMoment.single ok2091)))
end TiltSeg0522
#print axioms TiltSeg0522.ready
