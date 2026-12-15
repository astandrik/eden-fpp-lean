import TiltDB
import TiltImport
import Zone0495
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0990

private noncomputable def pk3960 : Packet EdenMoment.prices 3960 Bundle0495.v0 :=
  witness% EdenMoment.prices 3960 Zone495.valid0 Bundle0495.v0
private theorem check3960 : test 3960 Bundle0495.v0 (EdenMoment.prices 3960) pk3960.result = true := by decide +kernel
theorem ok3960 : Done EdenMoment.prices 3960 := ⟨Bundle0495.v0,pk3960,check3960⟩

private noncomputable def pk3961 : Packet EdenMoment.prices 3961 Bundle0495.v1 :=
  witness% EdenMoment.prices 3961 Zone495.valid1 Bundle0495.v1
private theorem check3961 : test 3961 Bundle0495.v1 (EdenMoment.prices 3961) pk3961.result = true := by decide +kernel
theorem ok3961 : Done EdenMoment.prices 3961 := ⟨Bundle0495.v1,pk3961,check3961⟩

private noncomputable def pk3962 : Packet EdenMoment.prices 3962 Bundle0495.v2 :=
  witness% EdenMoment.prices 3962 Zone495.valid2 Bundle0495.v2
private theorem check3962 : test 3962 Bundle0495.v2 (EdenMoment.prices 3962) pk3962.result = true := by decide +kernel
theorem ok3962 : Done EdenMoment.prices 3962 := ⟨Bundle0495.v2,pk3962,check3962⟩

private noncomputable def pk3963 : Packet EdenMoment.prices 3963 Bundle0495.v3 :=
  witness% EdenMoment.prices 3963 Zone495.valid3 Bundle0495.v3
private theorem check3963 : test 3963 Bundle0495.v3 (EdenMoment.prices 3963) pk3963.result = true := by decide +kernel
theorem ok3963 : Done EdenMoment.prices 3963 := ⟨Bundle0495.v3,pk3963,check3963⟩
theorem ready : Complete prices 3960 3964 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3960) (EdenMoment.single ok3961)) (EdenMoment.merge (EdenMoment.single ok3962) (EdenMoment.single ok3963)))
end TiltSeg0990
#print axioms TiltSeg0990.ready
