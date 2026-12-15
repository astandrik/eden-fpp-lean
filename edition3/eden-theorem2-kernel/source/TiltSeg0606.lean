import TiltDB
import TiltImport
import Zone0303
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0606

private noncomputable def pk2424 : Packet EdenMoment.prices 2424 Bundle0303.v0 :=
  witness% EdenMoment.prices 2424 Zone303.valid0 Bundle0303.v0
private theorem check2424 : test 2424 Bundle0303.v0 (EdenMoment.prices 2424) pk2424.result = true := by decide +kernel
theorem ok2424 : Done EdenMoment.prices 2424 := ⟨Bundle0303.v0,pk2424,check2424⟩

private noncomputable def pk2425 : Packet EdenMoment.prices 2425 Bundle0303.v1 :=
  witness% EdenMoment.prices 2425 Zone303.valid1 Bundle0303.v1
private theorem check2425 : test 2425 Bundle0303.v1 (EdenMoment.prices 2425) pk2425.result = true := by decide +kernel
theorem ok2425 : Done EdenMoment.prices 2425 := ⟨Bundle0303.v1,pk2425,check2425⟩

private noncomputable def pk2426 : Packet EdenMoment.prices 2426 Bundle0303.v2 :=
  witness% EdenMoment.prices 2426 Zone303.valid2 Bundle0303.v2
private theorem check2426 : test 2426 Bundle0303.v2 (EdenMoment.prices 2426) pk2426.result = true := by decide +kernel
theorem ok2426 : Done EdenMoment.prices 2426 := ⟨Bundle0303.v2,pk2426,check2426⟩

private noncomputable def pk2427 : Packet EdenMoment.prices 2427 Bundle0303.v3 :=
  witness% EdenMoment.prices 2427 Zone303.valid3 Bundle0303.v3
private theorem check2427 : test 2427 Bundle0303.v3 (EdenMoment.prices 2427) pk2427.result = true := by decide +kernel
theorem ok2427 : Done EdenMoment.prices 2427 := ⟨Bundle0303.v3,pk2427,check2427⟩
theorem ready : Complete prices 2424 2428 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2424) (EdenMoment.single ok2425)) (EdenMoment.merge (EdenMoment.single ok2426) (EdenMoment.single ok2427)))
end TiltSeg0606
#print axioms TiltSeg0606.ready
