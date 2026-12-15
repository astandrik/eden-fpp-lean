import TiltDB
import TiltImport
import Zone0257
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0514

private noncomputable def pk2056 : Packet EdenMoment.prices 2056 Bundle0257.v0 :=
  witness% EdenMoment.prices 2056 Zone257.valid0 Bundle0257.v0
private theorem check2056 : test 2056 Bundle0257.v0 (EdenMoment.prices 2056) pk2056.result = true := by decide +kernel
theorem ok2056 : Done EdenMoment.prices 2056 := ⟨Bundle0257.v0,pk2056,check2056⟩

private noncomputable def pk2057 : Packet EdenMoment.prices 2057 Bundle0257.v1 :=
  witness% EdenMoment.prices 2057 Zone257.valid1 Bundle0257.v1
private theorem check2057 : test 2057 Bundle0257.v1 (EdenMoment.prices 2057) pk2057.result = true := by decide +kernel
theorem ok2057 : Done EdenMoment.prices 2057 := ⟨Bundle0257.v1,pk2057,check2057⟩

private noncomputable def pk2058 : Packet EdenMoment.prices 2058 Bundle0257.v2 :=
  witness% EdenMoment.prices 2058 Zone257.valid2 Bundle0257.v2
private theorem check2058 : test 2058 Bundle0257.v2 (EdenMoment.prices 2058) pk2058.result = true := by decide +kernel
theorem ok2058 : Done EdenMoment.prices 2058 := ⟨Bundle0257.v2,pk2058,check2058⟩

private noncomputable def pk2059 : Packet EdenMoment.prices 2059 Bundle0257.v3 :=
  witness% EdenMoment.prices 2059 Zone257.valid3 Bundle0257.v3
private theorem check2059 : test 2059 Bundle0257.v3 (EdenMoment.prices 2059) pk2059.result = true := by decide +kernel
theorem ok2059 : Done EdenMoment.prices 2059 := ⟨Bundle0257.v3,pk2059,check2059⟩
theorem ready : Complete prices 2056 2060 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2056) (EdenMoment.single ok2057)) (EdenMoment.merge (EdenMoment.single ok2058) (EdenMoment.single ok2059)))
end TiltSeg0514
#print axioms TiltSeg0514.ready
