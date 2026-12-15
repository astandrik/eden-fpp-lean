import TiltDB
import TiltImport
import Zone0226
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0452

private noncomputable def pk1808 : Packet EdenMoment.prices 1808 Bundle0226.v0 :=
  witness% EdenMoment.prices 1808 Zone226.valid0 Bundle0226.v0
private theorem check1808 : test 1808 Bundle0226.v0 (EdenMoment.prices 1808) pk1808.result = true := by decide +kernel
theorem ok1808 : Done EdenMoment.prices 1808 := ⟨Bundle0226.v0,pk1808,check1808⟩

private noncomputable def pk1809 : Packet EdenMoment.prices 1809 Bundle0226.v1 :=
  witness% EdenMoment.prices 1809 Zone226.valid1 Bundle0226.v1
private theorem check1809 : test 1809 Bundle0226.v1 (EdenMoment.prices 1809) pk1809.result = true := by decide +kernel
theorem ok1809 : Done EdenMoment.prices 1809 := ⟨Bundle0226.v1,pk1809,check1809⟩

private noncomputable def pk1810 : Packet EdenMoment.prices 1810 Bundle0226.v2 :=
  witness% EdenMoment.prices 1810 Zone226.valid2 Bundle0226.v2
private theorem check1810 : test 1810 Bundle0226.v2 (EdenMoment.prices 1810) pk1810.result = true := by decide +kernel
theorem ok1810 : Done EdenMoment.prices 1810 := ⟨Bundle0226.v2,pk1810,check1810⟩

private noncomputable def pk1811 : Packet EdenMoment.prices 1811 Bundle0226.v3 :=
  witness% EdenMoment.prices 1811 Zone226.valid3 Bundle0226.v3
private theorem check1811 : test 1811 Bundle0226.v3 (EdenMoment.prices 1811) pk1811.result = true := by decide +kernel
theorem ok1811 : Done EdenMoment.prices 1811 := ⟨Bundle0226.v3,pk1811,check1811⟩
theorem ready : Complete prices 1808 1812 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1808) (EdenMoment.single ok1809)) (EdenMoment.merge (EdenMoment.single ok1810) (EdenMoment.single ok1811)))
end TiltSeg0452
#print axioms TiltSeg0452.ready
