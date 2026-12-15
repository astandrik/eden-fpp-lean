import TiltDB
import TiltImport
import Zone0542
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1085

private noncomputable def pk4340 : Packet EdenMoment.prices 4340 Bundle0542.v4 :=
  witness% EdenMoment.prices 4340 Zone542.valid4 Bundle0542.v4
private theorem check4340 : test 4340 Bundle0542.v4 (EdenMoment.prices 4340) pk4340.result = true := by decide +kernel
theorem ok4340 : Done EdenMoment.prices 4340 := ⟨Bundle0542.v4,pk4340,check4340⟩

private noncomputable def pk4341 : Packet EdenMoment.prices 4341 Bundle0542.v5 :=
  witness% EdenMoment.prices 4341 Zone542.valid5 Bundle0542.v5
private theorem check4341 : test 4341 Bundle0542.v5 (EdenMoment.prices 4341) pk4341.result = true := by decide +kernel
theorem ok4341 : Done EdenMoment.prices 4341 := ⟨Bundle0542.v5,pk4341,check4341⟩

private noncomputable def pk4342 : Packet EdenMoment.prices 4342 Bundle0542.v6 :=
  witness% EdenMoment.prices 4342 Zone542.valid6 Bundle0542.v6
private theorem check4342 : test 4342 Bundle0542.v6 (EdenMoment.prices 4342) pk4342.result = true := by decide +kernel
theorem ok4342 : Done EdenMoment.prices 4342 := ⟨Bundle0542.v6,pk4342,check4342⟩

private noncomputable def pk4343 : Packet EdenMoment.prices 4343 Bundle0542.v7 :=
  witness% EdenMoment.prices 4343 Zone542.valid7 Bundle0542.v7
private theorem check4343 : test 4343 Bundle0542.v7 (EdenMoment.prices 4343) pk4343.result = true := by decide +kernel
theorem ok4343 : Done EdenMoment.prices 4343 := ⟨Bundle0542.v7,pk4343,check4343⟩
theorem ready : Complete prices 4340 4344 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4340) (EdenMoment.single ok4341)) (EdenMoment.merge (EdenMoment.single ok4342) (EdenMoment.single ok4343)))
end TiltSeg1085
#print axioms TiltSeg1085.ready
