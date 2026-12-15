import TiltDB
import TiltImport
import Zone0781
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1563

private noncomputable def pk6252 : Packet EdenMoment.prices 6252 Bundle0781.v4 :=
  witness% EdenMoment.prices 6252 Zone781.valid4 Bundle0781.v4
private theorem check6252 : test 6252 Bundle0781.v4 (EdenMoment.prices 6252) pk6252.result = true := by decide +kernel
theorem ok6252 : Done EdenMoment.prices 6252 := ⟨Bundle0781.v4,pk6252,check6252⟩

private noncomputable def pk6253 : Packet EdenMoment.prices 6253 Bundle0781.v5 :=
  witness% EdenMoment.prices 6253 Zone781.valid5 Bundle0781.v5
private theorem check6253 : test 6253 Bundle0781.v5 (EdenMoment.prices 6253) pk6253.result = true := by decide +kernel
theorem ok6253 : Done EdenMoment.prices 6253 := ⟨Bundle0781.v5,pk6253,check6253⟩

private noncomputable def pk6254 : Packet EdenMoment.prices 6254 Bundle0781.v6 :=
  witness% EdenMoment.prices 6254 Zone781.valid6 Bundle0781.v6
private theorem check6254 : test 6254 Bundle0781.v6 (EdenMoment.prices 6254) pk6254.result = true := by decide +kernel
theorem ok6254 : Done EdenMoment.prices 6254 := ⟨Bundle0781.v6,pk6254,check6254⟩

private noncomputable def pk6255 : Packet EdenMoment.prices 6255 Bundle0781.v7 :=
  witness% EdenMoment.prices 6255 Zone781.valid7 Bundle0781.v7
private theorem check6255 : test 6255 Bundle0781.v7 (EdenMoment.prices 6255) pk6255.result = true := by decide +kernel
theorem ok6255 : Done EdenMoment.prices 6255 := ⟨Bundle0781.v7,pk6255,check6255⟩
theorem ready : Complete prices 6252 6256 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6252) (EdenMoment.single ok6253)) (EdenMoment.merge (EdenMoment.single ok6254) (EdenMoment.single ok6255)))
end TiltSeg1563
#print axioms TiltSeg1563.ready
