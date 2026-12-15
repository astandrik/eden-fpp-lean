import TiltDB
import TiltImport
import Zone0043
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0086

private noncomputable def pk344 : Packet EdenMoment.prices 344 Bundle0043.v0 :=
  witness% EdenMoment.prices 344 Zone43.valid0 Bundle0043.v0
private theorem check344 : test 344 Bundle0043.v0 (EdenMoment.prices 344) pk344.result = true := by decide +kernel
theorem ok344 : Done EdenMoment.prices 344 := ⟨Bundle0043.v0,pk344,check344⟩

private noncomputable def pk345 : Packet EdenMoment.prices 345 Bundle0043.v1 :=
  witness% EdenMoment.prices 345 Zone43.valid1 Bundle0043.v1
private theorem check345 : test 345 Bundle0043.v1 (EdenMoment.prices 345) pk345.result = true := by decide +kernel
theorem ok345 : Done EdenMoment.prices 345 := ⟨Bundle0043.v1,pk345,check345⟩

private noncomputable def pk346 : Packet EdenMoment.prices 346 Bundle0043.v2 :=
  witness% EdenMoment.prices 346 Zone43.valid2 Bundle0043.v2
private theorem check346 : test 346 Bundle0043.v2 (EdenMoment.prices 346) pk346.result = true := by decide +kernel
theorem ok346 : Done EdenMoment.prices 346 := ⟨Bundle0043.v2,pk346,check346⟩

private noncomputable def pk347 : Packet EdenMoment.prices 347 Bundle0043.v3 :=
  witness% EdenMoment.prices 347 Zone43.valid3 Bundle0043.v3
private theorem check347 : test 347 Bundle0043.v3 (EdenMoment.prices 347) pk347.result = true := by decide +kernel
theorem ok347 : Done EdenMoment.prices 347 := ⟨Bundle0043.v3,pk347,check347⟩
theorem ready : Complete prices 344 348 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok344) (EdenMoment.single ok345)) (EdenMoment.merge (EdenMoment.single ok346) (EdenMoment.single ok347)))
end TiltSeg0086
#print axioms TiltSeg0086.ready
