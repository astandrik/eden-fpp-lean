import TiltDB
import TiltImport
import Zone0575
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1150

private noncomputable def pk4600 : Packet EdenMoment.prices 4600 Bundle0575.v0 :=
  witness% EdenMoment.prices 4600 Zone575.valid0 Bundle0575.v0
private theorem check4600 : test 4600 Bundle0575.v0 (EdenMoment.prices 4600) pk4600.result = true := by decide +kernel
theorem ok4600 : Done EdenMoment.prices 4600 := ⟨Bundle0575.v0,pk4600,check4600⟩

private noncomputable def pk4601 : Packet EdenMoment.prices 4601 Bundle0575.v1 :=
  witness% EdenMoment.prices 4601 Zone575.valid1 Bundle0575.v1
private theorem check4601 : test 4601 Bundle0575.v1 (EdenMoment.prices 4601) pk4601.result = true := by decide +kernel
theorem ok4601 : Done EdenMoment.prices 4601 := ⟨Bundle0575.v1,pk4601,check4601⟩

private noncomputable def pk4602 : Packet EdenMoment.prices 4602 Bundle0575.v2 :=
  witness% EdenMoment.prices 4602 Zone575.valid2 Bundle0575.v2
private theorem check4602 : test 4602 Bundle0575.v2 (EdenMoment.prices 4602) pk4602.result = true := by decide +kernel
theorem ok4602 : Done EdenMoment.prices 4602 := ⟨Bundle0575.v2,pk4602,check4602⟩

private noncomputable def pk4603 : Packet EdenMoment.prices 4603 Bundle0575.v3 :=
  witness% EdenMoment.prices 4603 Zone575.valid3 Bundle0575.v3
private theorem check4603 : test 4603 Bundle0575.v3 (EdenMoment.prices 4603) pk4603.result = true := by decide +kernel
theorem ok4603 : Done EdenMoment.prices 4603 := ⟨Bundle0575.v3,pk4603,check4603⟩
theorem ready : Complete prices 4600 4604 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4600) (EdenMoment.single ok4601)) (EdenMoment.merge (EdenMoment.single ok4602) (EdenMoment.single ok4603)))
end TiltSeg1150
#print axioms TiltSeg1150.ready
