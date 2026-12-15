import TiltDB
import TiltImport
import Zone0601
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1202

private noncomputable def pk4808 : Packet EdenMoment.prices 4808 Bundle0601.v0 :=
  witness% EdenMoment.prices 4808 Zone601.valid0 Bundle0601.v0
private theorem check4808 : test 4808 Bundle0601.v0 (EdenMoment.prices 4808) pk4808.result = true := by decide +kernel
theorem ok4808 : Done EdenMoment.prices 4808 := ⟨Bundle0601.v0,pk4808,check4808⟩

private noncomputable def pk4809 : Packet EdenMoment.prices 4809 Bundle0601.v1 :=
  witness% EdenMoment.prices 4809 Zone601.valid1 Bundle0601.v1
private theorem check4809 : test 4809 Bundle0601.v1 (EdenMoment.prices 4809) pk4809.result = true := by decide +kernel
theorem ok4809 : Done EdenMoment.prices 4809 := ⟨Bundle0601.v1,pk4809,check4809⟩

private noncomputable def pk4810 : Packet EdenMoment.prices 4810 Bundle0601.v2 :=
  witness% EdenMoment.prices 4810 Zone601.valid2 Bundle0601.v2
private theorem check4810 : test 4810 Bundle0601.v2 (EdenMoment.prices 4810) pk4810.result = true := by decide +kernel
theorem ok4810 : Done EdenMoment.prices 4810 := ⟨Bundle0601.v2,pk4810,check4810⟩

private noncomputable def pk4811 : Packet EdenMoment.prices 4811 Bundle0601.v3 :=
  witness% EdenMoment.prices 4811 Zone601.valid3 Bundle0601.v3
private theorem check4811 : test 4811 Bundle0601.v3 (EdenMoment.prices 4811) pk4811.result = true := by decide +kernel
theorem ok4811 : Done EdenMoment.prices 4811 := ⟨Bundle0601.v3,pk4811,check4811⟩
theorem ready : Complete prices 4808 4812 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4808) (EdenMoment.single ok4809)) (EdenMoment.merge (EdenMoment.single ok4810) (EdenMoment.single ok4811)))
end TiltSeg1202
#print axioms TiltSeg1202.ready
