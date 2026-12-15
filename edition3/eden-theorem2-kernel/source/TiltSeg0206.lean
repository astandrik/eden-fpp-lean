import TiltDB
import TiltImport
import Zone0103
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0206

private noncomputable def pk824 : Packet EdenMoment.prices 824 Bundle0103.v0 :=
  witness% EdenMoment.prices 824 Zone103.valid0 Bundle0103.v0
private theorem check824 : test 824 Bundle0103.v0 (EdenMoment.prices 824) pk824.result = true := by decide +kernel
theorem ok824 : Done EdenMoment.prices 824 := ⟨Bundle0103.v0,pk824,check824⟩

private noncomputable def pk825 : Packet EdenMoment.prices 825 Bundle0103.v1 :=
  witness% EdenMoment.prices 825 Zone103.valid1 Bundle0103.v1
private theorem check825 : test 825 Bundle0103.v1 (EdenMoment.prices 825) pk825.result = true := by decide +kernel
theorem ok825 : Done EdenMoment.prices 825 := ⟨Bundle0103.v1,pk825,check825⟩

private noncomputable def pk826 : Packet EdenMoment.prices 826 Bundle0103.v2 :=
  witness% EdenMoment.prices 826 Zone103.valid2 Bundle0103.v2
private theorem check826 : test 826 Bundle0103.v2 (EdenMoment.prices 826) pk826.result = true := by decide +kernel
theorem ok826 : Done EdenMoment.prices 826 := ⟨Bundle0103.v2,pk826,check826⟩

private noncomputable def pk827 : Packet EdenMoment.prices 827 Bundle0103.v3 :=
  witness% EdenMoment.prices 827 Zone103.valid3 Bundle0103.v3
private theorem check827 : test 827 Bundle0103.v3 (EdenMoment.prices 827) pk827.result = true := by decide +kernel
theorem ok827 : Done EdenMoment.prices 827 := ⟨Bundle0103.v3,pk827,check827⟩
theorem ready : Complete prices 824 828 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok824) (EdenMoment.single ok825)) (EdenMoment.merge (EdenMoment.single ok826) (EdenMoment.single ok827)))
end TiltSeg0206
#print axioms TiltSeg0206.ready
