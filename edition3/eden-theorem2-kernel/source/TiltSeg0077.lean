import TiltDB
import TiltImport
import Zone0038
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0077

private noncomputable def pk308 : Packet EdenMoment.prices 308 Bundle0038.v4 :=
  witness% EdenMoment.prices 308 Zone38.valid4 Bundle0038.v4
private theorem check308 : test 308 Bundle0038.v4 (EdenMoment.prices 308) pk308.result = true := by decide +kernel
theorem ok308 : Done EdenMoment.prices 308 := ⟨Bundle0038.v4,pk308,check308⟩

private noncomputable def pk309 : Packet EdenMoment.prices 309 Bundle0038.v5 :=
  witness% EdenMoment.prices 309 Zone38.valid5 Bundle0038.v5
private theorem check309 : test 309 Bundle0038.v5 (EdenMoment.prices 309) pk309.result = true := by decide +kernel
theorem ok309 : Done EdenMoment.prices 309 := ⟨Bundle0038.v5,pk309,check309⟩

private noncomputable def pk310 : Packet EdenMoment.prices 310 Bundle0038.v6 :=
  witness% EdenMoment.prices 310 Zone38.valid6 Bundle0038.v6
private theorem check310 : test 310 Bundle0038.v6 (EdenMoment.prices 310) pk310.result = true := by decide +kernel
theorem ok310 : Done EdenMoment.prices 310 := ⟨Bundle0038.v6,pk310,check310⟩

private noncomputable def pk311 : Packet EdenMoment.prices 311 Bundle0038.v7 :=
  witness% EdenMoment.prices 311 Zone38.valid7 Bundle0038.v7
private theorem check311 : test 311 Bundle0038.v7 (EdenMoment.prices 311) pk311.result = true := by decide +kernel
theorem ok311 : Done EdenMoment.prices 311 := ⟨Bundle0038.v7,pk311,check311⟩
theorem ready : Complete prices 308 312 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok308) (EdenMoment.single ok309)) (EdenMoment.merge (EdenMoment.single ok310) (EdenMoment.single ok311)))
end TiltSeg0077
#print axioms TiltSeg0077.ready
