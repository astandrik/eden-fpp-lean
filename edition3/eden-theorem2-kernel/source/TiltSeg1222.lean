import TiltDB
import TiltImport
import Zone0611
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1222

private noncomputable def pk4888 : Packet EdenMoment.prices 4888 Bundle0611.v0 :=
  witness% EdenMoment.prices 4888 Zone611.valid0 Bundle0611.v0
private theorem check4888 : test 4888 Bundle0611.v0 (EdenMoment.prices 4888) pk4888.result = true := by decide +kernel
theorem ok4888 : Done EdenMoment.prices 4888 := ⟨Bundle0611.v0,pk4888,check4888⟩

private noncomputable def pk4889 : Packet EdenMoment.prices 4889 Bundle0611.v1 :=
  witness% EdenMoment.prices 4889 Zone611.valid1 Bundle0611.v1
private theorem check4889 : test 4889 Bundle0611.v1 (EdenMoment.prices 4889) pk4889.result = true := by decide +kernel
theorem ok4889 : Done EdenMoment.prices 4889 := ⟨Bundle0611.v1,pk4889,check4889⟩

private noncomputable def pk4890 : Packet EdenMoment.prices 4890 Bundle0611.v2 :=
  witness% EdenMoment.prices 4890 Zone611.valid2 Bundle0611.v2
private theorem check4890 : test 4890 Bundle0611.v2 (EdenMoment.prices 4890) pk4890.result = true := by decide +kernel
theorem ok4890 : Done EdenMoment.prices 4890 := ⟨Bundle0611.v2,pk4890,check4890⟩

private noncomputable def pk4891 : Packet EdenMoment.prices 4891 Bundle0611.v3 :=
  witness% EdenMoment.prices 4891 Zone611.valid3 Bundle0611.v3
private theorem check4891 : test 4891 Bundle0611.v3 (EdenMoment.prices 4891) pk4891.result = true := by decide +kernel
theorem ok4891 : Done EdenMoment.prices 4891 := ⟨Bundle0611.v3,pk4891,check4891⟩
theorem ready : Complete prices 4888 4892 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4888) (EdenMoment.single ok4889)) (EdenMoment.merge (EdenMoment.single ok4890) (EdenMoment.single ok4891)))
end TiltSeg1222
#print axioms TiltSeg1222.ready
