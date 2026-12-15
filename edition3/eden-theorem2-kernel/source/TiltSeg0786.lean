import TiltDB
import TiltImport
import Zone0393
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0786

private noncomputable def pk3144 : Packet EdenMoment.prices 3144 Bundle0393.v0 :=
  witness% EdenMoment.prices 3144 Zone393.valid0 Bundle0393.v0
private theorem check3144 : test 3144 Bundle0393.v0 (EdenMoment.prices 3144) pk3144.result = true := by decide +kernel
theorem ok3144 : Done EdenMoment.prices 3144 := ⟨Bundle0393.v0,pk3144,check3144⟩

private noncomputable def pk3145 : Packet EdenMoment.prices 3145 Bundle0393.v1 :=
  witness% EdenMoment.prices 3145 Zone393.valid1 Bundle0393.v1
private theorem check3145 : test 3145 Bundle0393.v1 (EdenMoment.prices 3145) pk3145.result = true := by decide +kernel
theorem ok3145 : Done EdenMoment.prices 3145 := ⟨Bundle0393.v1,pk3145,check3145⟩

private noncomputable def pk3146 : Packet EdenMoment.prices 3146 Bundle0393.v2 :=
  witness% EdenMoment.prices 3146 Zone393.valid2 Bundle0393.v2
private theorem check3146 : test 3146 Bundle0393.v2 (EdenMoment.prices 3146) pk3146.result = true := by decide +kernel
theorem ok3146 : Done EdenMoment.prices 3146 := ⟨Bundle0393.v2,pk3146,check3146⟩

private noncomputable def pk3147 : Packet EdenMoment.prices 3147 Bundle0393.v3 :=
  witness% EdenMoment.prices 3147 Zone393.valid3 Bundle0393.v3
private theorem check3147 : test 3147 Bundle0393.v3 (EdenMoment.prices 3147) pk3147.result = true := by decide +kernel
theorem ok3147 : Done EdenMoment.prices 3147 := ⟨Bundle0393.v3,pk3147,check3147⟩
theorem ready : Complete prices 3144 3148 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3144) (EdenMoment.single ok3145)) (EdenMoment.merge (EdenMoment.single ok3146) (EdenMoment.single ok3147)))
end TiltSeg0786
#print axioms TiltSeg0786.ready
