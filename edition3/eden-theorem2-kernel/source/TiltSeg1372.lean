import TiltDB
import TiltImport
import Zone0686
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1372

private noncomputable def pk5488 : Packet EdenMoment.prices 5488 Bundle0686.v0 :=
  witness% EdenMoment.prices 5488 Zone686.valid0 Bundle0686.v0
private theorem check5488 : test 5488 Bundle0686.v0 (EdenMoment.prices 5488) pk5488.result = true := by decide +kernel
theorem ok5488 : Done EdenMoment.prices 5488 := ⟨Bundle0686.v0,pk5488,check5488⟩

private noncomputable def pk5489 : Packet EdenMoment.prices 5489 Bundle0686.v1 :=
  witness% EdenMoment.prices 5489 Zone686.valid1 Bundle0686.v1
private theorem check5489 : test 5489 Bundle0686.v1 (EdenMoment.prices 5489) pk5489.result = true := by decide +kernel
theorem ok5489 : Done EdenMoment.prices 5489 := ⟨Bundle0686.v1,pk5489,check5489⟩

private noncomputable def pk5490 : Packet EdenMoment.prices 5490 Bundle0686.v2 :=
  witness% EdenMoment.prices 5490 Zone686.valid2 Bundle0686.v2
private theorem check5490 : test 5490 Bundle0686.v2 (EdenMoment.prices 5490) pk5490.result = true := by decide +kernel
theorem ok5490 : Done EdenMoment.prices 5490 := ⟨Bundle0686.v2,pk5490,check5490⟩

private noncomputable def pk5491 : Packet EdenMoment.prices 5491 Bundle0686.v3 :=
  witness% EdenMoment.prices 5491 Zone686.valid3 Bundle0686.v3
private theorem check5491 : test 5491 Bundle0686.v3 (EdenMoment.prices 5491) pk5491.result = true := by decide +kernel
theorem ok5491 : Done EdenMoment.prices 5491 := ⟨Bundle0686.v3,pk5491,check5491⟩
theorem ready : Complete prices 5488 5492 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5488) (EdenMoment.single ok5489)) (EdenMoment.merge (EdenMoment.single ok5490) (EdenMoment.single ok5491)))
end TiltSeg1372
#print axioms TiltSeg1372.ready
