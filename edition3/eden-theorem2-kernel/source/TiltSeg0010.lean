import TiltDB
import TiltImport
import Zone0005
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0010

private noncomputable def pk40 : Packet EdenMoment.prices 40 Bundle0005.v0 :=
  witness% EdenMoment.prices 40 Zone5.valid0 Bundle0005.v0
private theorem check40 : test 40 Bundle0005.v0 (EdenMoment.prices 40) pk40.result = true := by decide +kernel
theorem ok40 : Done EdenMoment.prices 40 := ⟨Bundle0005.v0,pk40,check40⟩

private noncomputable def pk41 : Packet EdenMoment.prices 41 Bundle0005.v1 :=
  witness% EdenMoment.prices 41 Zone5.valid1 Bundle0005.v1
private theorem check41 : test 41 Bundle0005.v1 (EdenMoment.prices 41) pk41.result = true := by decide +kernel
theorem ok41 : Done EdenMoment.prices 41 := ⟨Bundle0005.v1,pk41,check41⟩

private noncomputable def pk42 : Packet EdenMoment.prices 42 Bundle0005.v2 :=
  witness% EdenMoment.prices 42 Zone5.valid2 Bundle0005.v2
private theorem check42 : test 42 Bundle0005.v2 (EdenMoment.prices 42) pk42.result = true := by decide +kernel
theorem ok42 : Done EdenMoment.prices 42 := ⟨Bundle0005.v2,pk42,check42⟩

private noncomputable def pk43 : Packet EdenMoment.prices 43 Bundle0005.v3 :=
  witness% EdenMoment.prices 43 Zone5.valid3 Bundle0005.v3
private theorem check43 : test 43 Bundle0005.v3 (EdenMoment.prices 43) pk43.result = true := by decide +kernel
theorem ok43 : Done EdenMoment.prices 43 := ⟨Bundle0005.v3,pk43,check43⟩
theorem ready : Complete prices 40 44 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok40) (EdenMoment.single ok41)) (EdenMoment.merge (EdenMoment.single ok42) (EdenMoment.single ok43)))
end TiltSeg0010
#print axioms TiltSeg0010.ready
