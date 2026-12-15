import TiltDB
import TiltImport
import Zone0274
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0548

private noncomputable def pk2192 : Packet EdenMoment.prices 2192 Bundle0274.v0 :=
  witness% EdenMoment.prices 2192 Zone274.valid0 Bundle0274.v0
private theorem check2192 : test 2192 Bundle0274.v0 (EdenMoment.prices 2192) pk2192.result = true := by decide +kernel
theorem ok2192 : Done EdenMoment.prices 2192 := ⟨Bundle0274.v0,pk2192,check2192⟩

private noncomputable def pk2193 : Packet EdenMoment.prices 2193 Bundle0274.v1 :=
  witness% EdenMoment.prices 2193 Zone274.valid1 Bundle0274.v1
private theorem check2193 : test 2193 Bundle0274.v1 (EdenMoment.prices 2193) pk2193.result = true := by decide +kernel
theorem ok2193 : Done EdenMoment.prices 2193 := ⟨Bundle0274.v1,pk2193,check2193⟩

private noncomputable def pk2194 : Packet EdenMoment.prices 2194 Bundle0274.v2 :=
  witness% EdenMoment.prices 2194 Zone274.valid2 Bundle0274.v2
private theorem check2194 : test 2194 Bundle0274.v2 (EdenMoment.prices 2194) pk2194.result = true := by decide +kernel
theorem ok2194 : Done EdenMoment.prices 2194 := ⟨Bundle0274.v2,pk2194,check2194⟩

private noncomputable def pk2195 : Packet EdenMoment.prices 2195 Bundle0274.v3 :=
  witness% EdenMoment.prices 2195 Zone274.valid3 Bundle0274.v3
private theorem check2195 : test 2195 Bundle0274.v3 (EdenMoment.prices 2195) pk2195.result = true := by decide +kernel
theorem ok2195 : Done EdenMoment.prices 2195 := ⟨Bundle0274.v3,pk2195,check2195⟩
theorem ready : Complete prices 2192 2196 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2192) (EdenMoment.single ok2193)) (EdenMoment.merge (EdenMoment.single ok2194) (EdenMoment.single ok2195)))
end TiltSeg0548
#print axioms TiltSeg0548.ready
