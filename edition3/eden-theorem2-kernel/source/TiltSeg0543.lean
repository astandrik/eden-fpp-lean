import TiltDB
import TiltImport
import Zone0271
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0543

private noncomputable def pk2172 : Packet EdenMoment.prices 2172 Bundle0271.v4 :=
  witness% EdenMoment.prices 2172 Zone271.valid4 Bundle0271.v4
private theorem check2172 : test 2172 Bundle0271.v4 (EdenMoment.prices 2172) pk2172.result = true := by decide +kernel
theorem ok2172 : Done EdenMoment.prices 2172 := ⟨Bundle0271.v4,pk2172,check2172⟩

private noncomputable def pk2173 : Packet EdenMoment.prices 2173 Bundle0271.v5 :=
  witness% EdenMoment.prices 2173 Zone271.valid5 Bundle0271.v5
private theorem check2173 : test 2173 Bundle0271.v5 (EdenMoment.prices 2173) pk2173.result = true := by decide +kernel
theorem ok2173 : Done EdenMoment.prices 2173 := ⟨Bundle0271.v5,pk2173,check2173⟩

private noncomputable def pk2174 : Packet EdenMoment.prices 2174 Bundle0271.v6 :=
  witness% EdenMoment.prices 2174 Zone271.valid6 Bundle0271.v6
private theorem check2174 : test 2174 Bundle0271.v6 (EdenMoment.prices 2174) pk2174.result = true := by decide +kernel
theorem ok2174 : Done EdenMoment.prices 2174 := ⟨Bundle0271.v6,pk2174,check2174⟩

private noncomputable def pk2175 : Packet EdenMoment.prices 2175 Bundle0271.v7 :=
  witness% EdenMoment.prices 2175 Zone271.valid7 Bundle0271.v7
private theorem check2175 : test 2175 Bundle0271.v7 (EdenMoment.prices 2175) pk2175.result = true := by decide +kernel
theorem ok2175 : Done EdenMoment.prices 2175 := ⟨Bundle0271.v7,pk2175,check2175⟩
theorem ready : Complete prices 2172 2176 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2172) (EdenMoment.single ok2173)) (EdenMoment.merge (EdenMoment.single ok2174) (EdenMoment.single ok2175)))
end TiltSeg0543
#print axioms TiltSeg0543.ready
