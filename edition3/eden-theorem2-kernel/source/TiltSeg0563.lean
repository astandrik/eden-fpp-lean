import TiltDB
import TiltImport
import Zone0281
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0563

private noncomputable def pk2252 : Packet EdenMoment.prices 2252 Bundle0281.v4 :=
  witness% EdenMoment.prices 2252 Zone281.valid4 Bundle0281.v4
private theorem check2252 : test 2252 Bundle0281.v4 (EdenMoment.prices 2252) pk2252.result = true := by decide +kernel
theorem ok2252 : Done EdenMoment.prices 2252 := ⟨Bundle0281.v4,pk2252,check2252⟩

private noncomputable def pk2253 : Packet EdenMoment.prices 2253 Bundle0281.v5 :=
  witness% EdenMoment.prices 2253 Zone281.valid5 Bundle0281.v5
private theorem check2253 : test 2253 Bundle0281.v5 (EdenMoment.prices 2253) pk2253.result = true := by decide +kernel
theorem ok2253 : Done EdenMoment.prices 2253 := ⟨Bundle0281.v5,pk2253,check2253⟩

private noncomputable def pk2254 : Packet EdenMoment.prices 2254 Bundle0281.v6 :=
  witness% EdenMoment.prices 2254 Zone281.valid6 Bundle0281.v6
private theorem check2254 : test 2254 Bundle0281.v6 (EdenMoment.prices 2254) pk2254.result = true := by decide +kernel
theorem ok2254 : Done EdenMoment.prices 2254 := ⟨Bundle0281.v6,pk2254,check2254⟩

private noncomputable def pk2255 : Packet EdenMoment.prices 2255 Bundle0281.v7 :=
  witness% EdenMoment.prices 2255 Zone281.valid7 Bundle0281.v7
private theorem check2255 : test 2255 Bundle0281.v7 (EdenMoment.prices 2255) pk2255.result = true := by decide +kernel
theorem ok2255 : Done EdenMoment.prices 2255 := ⟨Bundle0281.v7,pk2255,check2255⟩
theorem ready : Complete prices 2252 2256 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2252) (EdenMoment.single ok2253)) (EdenMoment.merge (EdenMoment.single ok2254) (EdenMoment.single ok2255)))
end TiltSeg0563
#print axioms TiltSeg0563.ready
