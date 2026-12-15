import TiltDB
import TiltImport
import Zone0535
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1071

private noncomputable def pk4284 : Packet EdenMoment.prices 4284 Bundle0535.v4 :=
  witness% EdenMoment.prices 4284 Zone535.valid4 Bundle0535.v4
private theorem check4284 : test 4284 Bundle0535.v4 (EdenMoment.prices 4284) pk4284.result = true := by decide +kernel
theorem ok4284 : Done EdenMoment.prices 4284 := ⟨Bundle0535.v4,pk4284,check4284⟩

private noncomputable def pk4285 : Packet EdenMoment.prices 4285 Bundle0535.v5 :=
  witness% EdenMoment.prices 4285 Zone535.valid5 Bundle0535.v5
private theorem check4285 : test 4285 Bundle0535.v5 (EdenMoment.prices 4285) pk4285.result = true := by decide +kernel
theorem ok4285 : Done EdenMoment.prices 4285 := ⟨Bundle0535.v5,pk4285,check4285⟩

private noncomputable def pk4286 : Packet EdenMoment.prices 4286 Bundle0535.v6 :=
  witness% EdenMoment.prices 4286 Zone535.valid6 Bundle0535.v6
private theorem check4286 : test 4286 Bundle0535.v6 (EdenMoment.prices 4286) pk4286.result = true := by decide +kernel
theorem ok4286 : Done EdenMoment.prices 4286 := ⟨Bundle0535.v6,pk4286,check4286⟩

private noncomputable def pk4287 : Packet EdenMoment.prices 4287 Bundle0535.v7 :=
  witness% EdenMoment.prices 4287 Zone535.valid7 Bundle0535.v7
private theorem check4287 : test 4287 Bundle0535.v7 (EdenMoment.prices 4287) pk4287.result = true := by decide +kernel
theorem ok4287 : Done EdenMoment.prices 4287 := ⟨Bundle0535.v7,pk4287,check4287⟩
theorem ready : Complete prices 4284 4288 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4284) (EdenMoment.single ok4285)) (EdenMoment.merge (EdenMoment.single ok4286) (EdenMoment.single ok4287)))
end TiltSeg1071
#print axioms TiltSeg1071.ready
