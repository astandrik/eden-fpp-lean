import TiltDB
import TiltImport
import Zone0031
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0063

private noncomputable def pk252 : Packet EdenMoment.prices 252 Bundle0031.v4 :=
  witness% EdenMoment.prices 252 Zone31.valid4 Bundle0031.v4
private theorem check252 : test 252 Bundle0031.v4 (EdenMoment.prices 252) pk252.result = true := by decide +kernel
theorem ok252 : Done EdenMoment.prices 252 := ⟨Bundle0031.v4,pk252,check252⟩

private noncomputable def pk253 : Packet EdenMoment.prices 253 Bundle0031.v5 :=
  witness% EdenMoment.prices 253 Zone31.valid5 Bundle0031.v5
private theorem check253 : test 253 Bundle0031.v5 (EdenMoment.prices 253) pk253.result = true := by decide +kernel
theorem ok253 : Done EdenMoment.prices 253 := ⟨Bundle0031.v5,pk253,check253⟩

private noncomputable def pk254 : Packet EdenMoment.prices 254 Bundle0031.v6 :=
  witness% EdenMoment.prices 254 Zone31.valid6 Bundle0031.v6
private theorem check254 : test 254 Bundle0031.v6 (EdenMoment.prices 254) pk254.result = true := by decide +kernel
theorem ok254 : Done EdenMoment.prices 254 := ⟨Bundle0031.v6,pk254,check254⟩

private noncomputable def pk255 : Packet EdenMoment.prices 255 Bundle0031.v7 :=
  witness% EdenMoment.prices 255 Zone31.valid7 Bundle0031.v7
private theorem check255 : test 255 Bundle0031.v7 (EdenMoment.prices 255) pk255.result = true := by decide +kernel
theorem ok255 : Done EdenMoment.prices 255 := ⟨Bundle0031.v7,pk255,check255⟩
theorem ready : Complete prices 252 256 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok252) (EdenMoment.single ok253)) (EdenMoment.merge (EdenMoment.single ok254) (EdenMoment.single ok255)))
end TiltSeg0063
#print axioms TiltSeg0063.ready
