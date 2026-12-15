import TiltDB
import TiltImport
import Zone0030
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0061

private noncomputable def pk244 : Packet EdenMoment.prices 244 Bundle0030.v4 :=
  witness% EdenMoment.prices 244 Zone30.valid4 Bundle0030.v4
private theorem check244 : test 244 Bundle0030.v4 (EdenMoment.prices 244) pk244.result = true := by decide +kernel
theorem ok244 : Done EdenMoment.prices 244 := ⟨Bundle0030.v4,pk244,check244⟩

private noncomputable def pk245 : Packet EdenMoment.prices 245 Bundle0030.v5 :=
  witness% EdenMoment.prices 245 Zone30.valid5 Bundle0030.v5
private theorem check245 : test 245 Bundle0030.v5 (EdenMoment.prices 245) pk245.result = true := by decide +kernel
theorem ok245 : Done EdenMoment.prices 245 := ⟨Bundle0030.v5,pk245,check245⟩

private noncomputable def pk246 : Packet EdenMoment.prices 246 Bundle0030.v6 :=
  witness% EdenMoment.prices 246 Zone30.valid6 Bundle0030.v6
private theorem check246 : test 246 Bundle0030.v6 (EdenMoment.prices 246) pk246.result = true := by decide +kernel
theorem ok246 : Done EdenMoment.prices 246 := ⟨Bundle0030.v6,pk246,check246⟩

private noncomputable def pk247 : Packet EdenMoment.prices 247 Bundle0030.v7 :=
  witness% EdenMoment.prices 247 Zone30.valid7 Bundle0030.v7
private theorem check247 : test 247 Bundle0030.v7 (EdenMoment.prices 247) pk247.result = true := by decide +kernel
theorem ok247 : Done EdenMoment.prices 247 := ⟨Bundle0030.v7,pk247,check247⟩
theorem ready : Complete prices 244 248 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok244) (EdenMoment.single ok245)) (EdenMoment.merge (EdenMoment.single ok246) (EdenMoment.single ok247)))
end TiltSeg0061
#print axioms TiltSeg0061.ready
