import TiltDB
import TiltImport
import Zone0292
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0585

private noncomputable def pk2340 : Packet EdenMoment.prices 2340 Bundle0292.v4 :=
  witness% EdenMoment.prices 2340 Zone292.valid4 Bundle0292.v4
private theorem check2340 : test 2340 Bundle0292.v4 (EdenMoment.prices 2340) pk2340.result = true := by decide +kernel
theorem ok2340 : Done EdenMoment.prices 2340 := ⟨Bundle0292.v4,pk2340,check2340⟩

private noncomputable def pk2341 : Packet EdenMoment.prices 2341 Bundle0292.v5 :=
  witness% EdenMoment.prices 2341 Zone292.valid5 Bundle0292.v5
private theorem check2341 : test 2341 Bundle0292.v5 (EdenMoment.prices 2341) pk2341.result = true := by decide +kernel
theorem ok2341 : Done EdenMoment.prices 2341 := ⟨Bundle0292.v5,pk2341,check2341⟩

private noncomputable def pk2342 : Packet EdenMoment.prices 2342 Bundle0292.v6 :=
  witness% EdenMoment.prices 2342 Zone292.valid6 Bundle0292.v6
private theorem check2342 : test 2342 Bundle0292.v6 (EdenMoment.prices 2342) pk2342.result = true := by decide +kernel
theorem ok2342 : Done EdenMoment.prices 2342 := ⟨Bundle0292.v6,pk2342,check2342⟩

private noncomputable def pk2343 : Packet EdenMoment.prices 2343 Bundle0292.v7 :=
  witness% EdenMoment.prices 2343 Zone292.valid7 Bundle0292.v7
private theorem check2343 : test 2343 Bundle0292.v7 (EdenMoment.prices 2343) pk2343.result = true := by decide +kernel
theorem ok2343 : Done EdenMoment.prices 2343 := ⟨Bundle0292.v7,pk2343,check2343⟩
theorem ready : Complete prices 2340 2344 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2340) (EdenMoment.single ok2341)) (EdenMoment.merge (EdenMoment.single ok2342) (EdenMoment.single ok2343)))
end TiltSeg0585
#print axioms TiltSeg0585.ready
