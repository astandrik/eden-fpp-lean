import TiltDB
import TiltImport
import Zone0683
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1366

private noncomputable def pk5464 : Packet EdenMoment.prices 5464 Bundle0683.v0 :=
  witness% EdenMoment.prices 5464 Zone683.valid0 Bundle0683.v0
private theorem check5464 : test 5464 Bundle0683.v0 (EdenMoment.prices 5464) pk5464.result = true := by decide +kernel
theorem ok5464 : Done EdenMoment.prices 5464 := ⟨Bundle0683.v0,pk5464,check5464⟩

private noncomputable def pk5465 : Packet EdenMoment.prices 5465 Bundle0683.v1 :=
  witness% EdenMoment.prices 5465 Zone683.valid1 Bundle0683.v1
private theorem check5465 : test 5465 Bundle0683.v1 (EdenMoment.prices 5465) pk5465.result = true := by decide +kernel
theorem ok5465 : Done EdenMoment.prices 5465 := ⟨Bundle0683.v1,pk5465,check5465⟩

private noncomputable def pk5466 : Packet EdenMoment.prices 5466 Bundle0683.v2 :=
  witness% EdenMoment.prices 5466 Zone683.valid2 Bundle0683.v2
private theorem check5466 : test 5466 Bundle0683.v2 (EdenMoment.prices 5466) pk5466.result = true := by decide +kernel
theorem ok5466 : Done EdenMoment.prices 5466 := ⟨Bundle0683.v2,pk5466,check5466⟩

private noncomputable def pk5467 : Packet EdenMoment.prices 5467 Bundle0683.v3 :=
  witness% EdenMoment.prices 5467 Zone683.valid3 Bundle0683.v3
private theorem check5467 : test 5467 Bundle0683.v3 (EdenMoment.prices 5467) pk5467.result = true := by decide +kernel
theorem ok5467 : Done EdenMoment.prices 5467 := ⟨Bundle0683.v3,pk5467,check5467⟩
theorem ready : Complete prices 5464 5468 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5464) (EdenMoment.single ok5465)) (EdenMoment.merge (EdenMoment.single ok5466) (EdenMoment.single ok5467)))
end TiltSeg1366
#print axioms TiltSeg1366.ready
