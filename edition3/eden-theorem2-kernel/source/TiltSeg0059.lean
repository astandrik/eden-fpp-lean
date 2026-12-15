import TiltDB
import TiltImport
import Zone0029
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0059

private noncomputable def pk236 : Packet EdenMoment.prices 236 Bundle0029.v4 :=
  witness% EdenMoment.prices 236 Zone29.valid4 Bundle0029.v4
private theorem check236 : test 236 Bundle0029.v4 (EdenMoment.prices 236) pk236.result = true := by decide +kernel
theorem ok236 : Done EdenMoment.prices 236 := ⟨Bundle0029.v4,pk236,check236⟩

private noncomputable def pk237 : Packet EdenMoment.prices 237 Bundle0029.v5 :=
  witness% EdenMoment.prices 237 Zone29.valid5 Bundle0029.v5
private theorem check237 : test 237 Bundle0029.v5 (EdenMoment.prices 237) pk237.result = true := by decide +kernel
theorem ok237 : Done EdenMoment.prices 237 := ⟨Bundle0029.v5,pk237,check237⟩

private noncomputable def pk238 : Packet EdenMoment.prices 238 Bundle0029.v6 :=
  witness% EdenMoment.prices 238 Zone29.valid6 Bundle0029.v6
private theorem check238 : test 238 Bundle0029.v6 (EdenMoment.prices 238) pk238.result = true := by decide +kernel
theorem ok238 : Done EdenMoment.prices 238 := ⟨Bundle0029.v6,pk238,check238⟩

private noncomputable def pk239 : Packet EdenMoment.prices 239 Bundle0029.v7 :=
  witness% EdenMoment.prices 239 Zone29.valid7 Bundle0029.v7
private theorem check239 : test 239 Bundle0029.v7 (EdenMoment.prices 239) pk239.result = true := by decide +kernel
theorem ok239 : Done EdenMoment.prices 239 := ⟨Bundle0029.v7,pk239,check239⟩
theorem ready : Complete prices 236 240 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok236) (EdenMoment.single ok237)) (EdenMoment.merge (EdenMoment.single ok238) (EdenMoment.single ok239)))
end TiltSeg0059
#print axioms TiltSeg0059.ready
