import TiltDB
import TiltImport
import Zone0771
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1543

private noncomputable def pk6172 : Packet EdenMoment.prices 6172 Bundle0771.v4 :=
  witness% EdenMoment.prices 6172 Zone771.valid4 Bundle0771.v4
private theorem check6172 : test 6172 Bundle0771.v4 (EdenMoment.prices 6172) pk6172.result = true := by decide +kernel
theorem ok6172 : Done EdenMoment.prices 6172 := ⟨Bundle0771.v4,pk6172,check6172⟩

private noncomputable def pk6173 : Packet EdenMoment.prices 6173 Bundle0771.v5 :=
  witness% EdenMoment.prices 6173 Zone771.valid5 Bundle0771.v5
private theorem check6173 : test 6173 Bundle0771.v5 (EdenMoment.prices 6173) pk6173.result = true := by decide +kernel
theorem ok6173 : Done EdenMoment.prices 6173 := ⟨Bundle0771.v5,pk6173,check6173⟩

private noncomputable def pk6174 : Packet EdenMoment.prices 6174 Bundle0771.v6 :=
  witness% EdenMoment.prices 6174 Zone771.valid6 Bundle0771.v6
private theorem check6174 : test 6174 Bundle0771.v6 (EdenMoment.prices 6174) pk6174.result = true := by decide +kernel
theorem ok6174 : Done EdenMoment.prices 6174 := ⟨Bundle0771.v6,pk6174,check6174⟩

private noncomputable def pk6175 : Packet EdenMoment.prices 6175 Bundle0771.v7 :=
  witness% EdenMoment.prices 6175 Zone771.valid7 Bundle0771.v7
private theorem check6175 : test 6175 Bundle0771.v7 (EdenMoment.prices 6175) pk6175.result = true := by decide +kernel
theorem ok6175 : Done EdenMoment.prices 6175 := ⟨Bundle0771.v7,pk6175,check6175⟩
theorem ready : Complete prices 6172 6176 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6172) (EdenMoment.single ok6173)) (EdenMoment.merge (EdenMoment.single ok6174) (EdenMoment.single ok6175)))
end TiltSeg1543
#print axioms TiltSeg1543.ready
