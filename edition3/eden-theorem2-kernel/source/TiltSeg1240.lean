import TiltDB
import TiltImport
import Zone0620
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1240

private noncomputable def pk4960 : Packet EdenMoment.prices 4960 Bundle0620.v0 :=
  witness% EdenMoment.prices 4960 Zone620.valid0 Bundle0620.v0
private theorem check4960 : test 4960 Bundle0620.v0 (EdenMoment.prices 4960) pk4960.result = true := by decide +kernel
theorem ok4960 : Done EdenMoment.prices 4960 := ⟨Bundle0620.v0,pk4960,check4960⟩

private noncomputable def pk4961 : Packet EdenMoment.prices 4961 Bundle0620.v1 :=
  witness% EdenMoment.prices 4961 Zone620.valid1 Bundle0620.v1
private theorem check4961 : test 4961 Bundle0620.v1 (EdenMoment.prices 4961) pk4961.result = true := by decide +kernel
theorem ok4961 : Done EdenMoment.prices 4961 := ⟨Bundle0620.v1,pk4961,check4961⟩

private noncomputable def pk4962 : Packet EdenMoment.prices 4962 Bundle0620.v2 :=
  witness% EdenMoment.prices 4962 Zone620.valid2 Bundle0620.v2
private theorem check4962 : test 4962 Bundle0620.v2 (EdenMoment.prices 4962) pk4962.result = true := by decide +kernel
theorem ok4962 : Done EdenMoment.prices 4962 := ⟨Bundle0620.v2,pk4962,check4962⟩

private noncomputable def pk4963 : Packet EdenMoment.prices 4963 Bundle0620.v3 :=
  witness% EdenMoment.prices 4963 Zone620.valid3 Bundle0620.v3
private theorem check4963 : test 4963 Bundle0620.v3 (EdenMoment.prices 4963) pk4963.result = true := by decide +kernel
theorem ok4963 : Done EdenMoment.prices 4963 := ⟨Bundle0620.v3,pk4963,check4963⟩
theorem ready : Complete prices 4960 4964 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4960) (EdenMoment.single ok4961)) (EdenMoment.merge (EdenMoment.single ok4962) (EdenMoment.single ok4963)))
end TiltSeg1240
#print axioms TiltSeg1240.ready
