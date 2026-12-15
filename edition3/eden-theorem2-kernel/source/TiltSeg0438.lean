import TiltDB
import TiltImport
import Zone0219
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0438

private noncomputable def pk1752 : Packet EdenMoment.prices 1752 Bundle0219.v0 :=
  witness% EdenMoment.prices 1752 Zone219.valid0 Bundle0219.v0
private theorem check1752 : test 1752 Bundle0219.v0 (EdenMoment.prices 1752) pk1752.result = true := by decide +kernel
theorem ok1752 : Done EdenMoment.prices 1752 := ⟨Bundle0219.v0,pk1752,check1752⟩

private noncomputable def pk1753 : Packet EdenMoment.prices 1753 Bundle0219.v1 :=
  witness% EdenMoment.prices 1753 Zone219.valid1 Bundle0219.v1
private theorem check1753 : test 1753 Bundle0219.v1 (EdenMoment.prices 1753) pk1753.result = true := by decide +kernel
theorem ok1753 : Done EdenMoment.prices 1753 := ⟨Bundle0219.v1,pk1753,check1753⟩

private noncomputable def pk1754 : Packet EdenMoment.prices 1754 Bundle0219.v2 :=
  witness% EdenMoment.prices 1754 Zone219.valid2 Bundle0219.v2
private theorem check1754 : test 1754 Bundle0219.v2 (EdenMoment.prices 1754) pk1754.result = true := by decide +kernel
theorem ok1754 : Done EdenMoment.prices 1754 := ⟨Bundle0219.v2,pk1754,check1754⟩

private noncomputable def pk1755 : Packet EdenMoment.prices 1755 Bundle0219.v3 :=
  witness% EdenMoment.prices 1755 Zone219.valid3 Bundle0219.v3
private theorem check1755 : test 1755 Bundle0219.v3 (EdenMoment.prices 1755) pk1755.result = true := by decide +kernel
theorem ok1755 : Done EdenMoment.prices 1755 := ⟨Bundle0219.v3,pk1755,check1755⟩
theorem ready : Complete prices 1752 1756 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1752) (EdenMoment.single ok1753)) (EdenMoment.merge (EdenMoment.single ok1754) (EdenMoment.single ok1755)))
end TiltSeg0438
#print axioms TiltSeg0438.ready
