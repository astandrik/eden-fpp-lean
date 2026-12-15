import TiltDB
import TiltImport
import Zone0553
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1106

private noncomputable def pk4424 : Packet EdenMoment.prices 4424 Bundle0553.v0 :=
  witness% EdenMoment.prices 4424 Zone553.valid0 Bundle0553.v0
private theorem check4424 : test 4424 Bundle0553.v0 (EdenMoment.prices 4424) pk4424.result = true := by decide +kernel
theorem ok4424 : Done EdenMoment.prices 4424 := ⟨Bundle0553.v0,pk4424,check4424⟩

private noncomputable def pk4425 : Packet EdenMoment.prices 4425 Bundle0553.v1 :=
  witness% EdenMoment.prices 4425 Zone553.valid1 Bundle0553.v1
private theorem check4425 : test 4425 Bundle0553.v1 (EdenMoment.prices 4425) pk4425.result = true := by decide +kernel
theorem ok4425 : Done EdenMoment.prices 4425 := ⟨Bundle0553.v1,pk4425,check4425⟩

private noncomputable def pk4426 : Packet EdenMoment.prices 4426 Bundle0553.v2 :=
  witness% EdenMoment.prices 4426 Zone553.valid2 Bundle0553.v2
private theorem check4426 : test 4426 Bundle0553.v2 (EdenMoment.prices 4426) pk4426.result = true := by decide +kernel
theorem ok4426 : Done EdenMoment.prices 4426 := ⟨Bundle0553.v2,pk4426,check4426⟩

private noncomputable def pk4427 : Packet EdenMoment.prices 4427 Bundle0553.v3 :=
  witness% EdenMoment.prices 4427 Zone553.valid3 Bundle0553.v3
private theorem check4427 : test 4427 Bundle0553.v3 (EdenMoment.prices 4427) pk4427.result = true := by decide +kernel
theorem ok4427 : Done EdenMoment.prices 4427 := ⟨Bundle0553.v3,pk4427,check4427⟩
theorem ready : Complete prices 4424 4428 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4424) (EdenMoment.single ok4425)) (EdenMoment.merge (EdenMoment.single ok4426) (EdenMoment.single ok4427)))
end TiltSeg1106
#print axioms TiltSeg1106.ready
