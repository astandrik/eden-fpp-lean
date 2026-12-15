import TiltDB
import TiltImport
import Zone0278
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0557

private noncomputable def pk2228 : Packet EdenMoment.prices 2228 Bundle0278.v4 :=
  witness% EdenMoment.prices 2228 Zone278.valid4 Bundle0278.v4
private theorem check2228 : test 2228 Bundle0278.v4 (EdenMoment.prices 2228) pk2228.result = true := by decide +kernel
theorem ok2228 : Done EdenMoment.prices 2228 := ⟨Bundle0278.v4,pk2228,check2228⟩

private noncomputable def pk2229 : Packet EdenMoment.prices 2229 Bundle0278.v5 :=
  witness% EdenMoment.prices 2229 Zone278.valid5 Bundle0278.v5
private theorem check2229 : test 2229 Bundle0278.v5 (EdenMoment.prices 2229) pk2229.result = true := by decide +kernel
theorem ok2229 : Done EdenMoment.prices 2229 := ⟨Bundle0278.v5,pk2229,check2229⟩

private noncomputable def pk2230 : Packet EdenMoment.prices 2230 Bundle0278.v6 :=
  witness% EdenMoment.prices 2230 Zone278.valid6 Bundle0278.v6
private theorem check2230 : test 2230 Bundle0278.v6 (EdenMoment.prices 2230) pk2230.result = true := by decide +kernel
theorem ok2230 : Done EdenMoment.prices 2230 := ⟨Bundle0278.v6,pk2230,check2230⟩

private noncomputable def pk2231 : Packet EdenMoment.prices 2231 Bundle0278.v7 :=
  witness% EdenMoment.prices 2231 Zone278.valid7 Bundle0278.v7
private theorem check2231 : test 2231 Bundle0278.v7 (EdenMoment.prices 2231) pk2231.result = true := by decide +kernel
theorem ok2231 : Done EdenMoment.prices 2231 := ⟨Bundle0278.v7,pk2231,check2231⟩
theorem ready : Complete prices 2228 2232 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2228) (EdenMoment.single ok2229)) (EdenMoment.merge (EdenMoment.single ok2230) (EdenMoment.single ok2231)))
end TiltSeg0557
#print axioms TiltSeg0557.ready
