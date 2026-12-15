import TiltDB
import TiltImport
import Zone0487
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0974

private noncomputable def pk3896 : Packet EdenMoment.prices 3896 Bundle0487.v0 :=
  witness% EdenMoment.prices 3896 Zone487.valid0 Bundle0487.v0
private theorem check3896 : test 3896 Bundle0487.v0 (EdenMoment.prices 3896) pk3896.result = true := by decide +kernel
theorem ok3896 : Done EdenMoment.prices 3896 := ⟨Bundle0487.v0,pk3896,check3896⟩

private noncomputable def pk3897 : Packet EdenMoment.prices 3897 Bundle0487.v1 :=
  witness% EdenMoment.prices 3897 Zone487.valid1 Bundle0487.v1
private theorem check3897 : test 3897 Bundle0487.v1 (EdenMoment.prices 3897) pk3897.result = true := by decide +kernel
theorem ok3897 : Done EdenMoment.prices 3897 := ⟨Bundle0487.v1,pk3897,check3897⟩

private noncomputable def pk3898 : Packet EdenMoment.prices 3898 Bundle0487.v2 :=
  witness% EdenMoment.prices 3898 Zone487.valid2 Bundle0487.v2
private theorem check3898 : test 3898 Bundle0487.v2 (EdenMoment.prices 3898) pk3898.result = true := by decide +kernel
theorem ok3898 : Done EdenMoment.prices 3898 := ⟨Bundle0487.v2,pk3898,check3898⟩

private noncomputable def pk3899 : Packet EdenMoment.prices 3899 Bundle0487.v3 :=
  witness% EdenMoment.prices 3899 Zone487.valid3 Bundle0487.v3
private theorem check3899 : test 3899 Bundle0487.v3 (EdenMoment.prices 3899) pk3899.result = true := by decide +kernel
theorem ok3899 : Done EdenMoment.prices 3899 := ⟨Bundle0487.v3,pk3899,check3899⟩
theorem ready : Complete prices 3896 3900 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3896) (EdenMoment.single ok3897)) (EdenMoment.merge (EdenMoment.single ok3898) (EdenMoment.single ok3899)))
end TiltSeg0974
#print axioms TiltSeg0974.ready
