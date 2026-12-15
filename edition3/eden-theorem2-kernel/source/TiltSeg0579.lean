import TiltDB
import TiltImport
import Zone0289
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0579

private noncomputable def pk2316 : Packet EdenMoment.prices 2316 Bundle0289.v4 :=
  witness% EdenMoment.prices 2316 Zone289.valid4 Bundle0289.v4
private theorem check2316 : test 2316 Bundle0289.v4 (EdenMoment.prices 2316) pk2316.result = true := by decide +kernel
theorem ok2316 : Done EdenMoment.prices 2316 := ⟨Bundle0289.v4,pk2316,check2316⟩

private noncomputable def pk2317 : Packet EdenMoment.prices 2317 Bundle0289.v5 :=
  witness% EdenMoment.prices 2317 Zone289.valid5 Bundle0289.v5
private theorem check2317 : test 2317 Bundle0289.v5 (EdenMoment.prices 2317) pk2317.result = true := by decide +kernel
theorem ok2317 : Done EdenMoment.prices 2317 := ⟨Bundle0289.v5,pk2317,check2317⟩

private noncomputable def pk2318 : Packet EdenMoment.prices 2318 Bundle0289.v6 :=
  witness% EdenMoment.prices 2318 Zone289.valid6 Bundle0289.v6
private theorem check2318 : test 2318 Bundle0289.v6 (EdenMoment.prices 2318) pk2318.result = true := by decide +kernel
theorem ok2318 : Done EdenMoment.prices 2318 := ⟨Bundle0289.v6,pk2318,check2318⟩

private noncomputable def pk2319 : Packet EdenMoment.prices 2319 Bundle0289.v7 :=
  witness% EdenMoment.prices 2319 Zone289.valid7 Bundle0289.v7
private theorem check2319 : test 2319 Bundle0289.v7 (EdenMoment.prices 2319) pk2319.result = true := by decide +kernel
theorem ok2319 : Done EdenMoment.prices 2319 := ⟨Bundle0289.v7,pk2319,check2319⟩
theorem ready : Complete prices 2316 2320 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2316) (EdenMoment.single ok2317)) (EdenMoment.merge (EdenMoment.single ok2318) (EdenMoment.single ok2319)))
end TiltSeg0579
#print axioms TiltSeg0579.ready
