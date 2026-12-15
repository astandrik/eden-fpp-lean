import TiltDB
import TiltImport
import Zone0375
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0750

private noncomputable def pk3000 : Packet EdenMoment.prices 3000 Bundle0375.v0 :=
  witness% EdenMoment.prices 3000 Zone375.valid0 Bundle0375.v0
private theorem check3000 : test 3000 Bundle0375.v0 (EdenMoment.prices 3000) pk3000.result = true := by decide +kernel
theorem ok3000 : Done EdenMoment.prices 3000 := ⟨Bundle0375.v0,pk3000,check3000⟩

private noncomputable def pk3001 : Packet EdenMoment.prices 3001 Bundle0375.v1 :=
  witness% EdenMoment.prices 3001 Zone375.valid1 Bundle0375.v1
private theorem check3001 : test 3001 Bundle0375.v1 (EdenMoment.prices 3001) pk3001.result = true := by decide +kernel
theorem ok3001 : Done EdenMoment.prices 3001 := ⟨Bundle0375.v1,pk3001,check3001⟩

private noncomputable def pk3002 : Packet EdenMoment.prices 3002 Bundle0375.v2 :=
  witness% EdenMoment.prices 3002 Zone375.valid2 Bundle0375.v2
private theorem check3002 : test 3002 Bundle0375.v2 (EdenMoment.prices 3002) pk3002.result = true := by decide +kernel
theorem ok3002 : Done EdenMoment.prices 3002 := ⟨Bundle0375.v2,pk3002,check3002⟩

private noncomputable def pk3003 : Packet EdenMoment.prices 3003 Bundle0375.v3 :=
  witness% EdenMoment.prices 3003 Zone375.valid3 Bundle0375.v3
private theorem check3003 : test 3003 Bundle0375.v3 (EdenMoment.prices 3003) pk3003.result = true := by decide +kernel
theorem ok3003 : Done EdenMoment.prices 3003 := ⟨Bundle0375.v3,pk3003,check3003⟩
theorem ready : Complete prices 3000 3004 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3000) (EdenMoment.single ok3001)) (EdenMoment.merge (EdenMoment.single ok3002) (EdenMoment.single ok3003)))
end TiltSeg0750
#print axioms TiltSeg0750.ready
