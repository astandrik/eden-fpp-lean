import TiltDB
import TiltImport
import Zone0612
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1224

private noncomputable def pk4896 : Packet EdenMoment.prices 4896 Bundle0612.v0 :=
  witness% EdenMoment.prices 4896 Zone612.valid0 Bundle0612.v0
private theorem check4896 : test 4896 Bundle0612.v0 (EdenMoment.prices 4896) pk4896.result = true := by decide +kernel
theorem ok4896 : Done EdenMoment.prices 4896 := ⟨Bundle0612.v0,pk4896,check4896⟩

private noncomputable def pk4897 : Packet EdenMoment.prices 4897 Bundle0612.v1 :=
  witness% EdenMoment.prices 4897 Zone612.valid1 Bundle0612.v1
private theorem check4897 : test 4897 Bundle0612.v1 (EdenMoment.prices 4897) pk4897.result = true := by decide +kernel
theorem ok4897 : Done EdenMoment.prices 4897 := ⟨Bundle0612.v1,pk4897,check4897⟩

private noncomputable def pk4898 : Packet EdenMoment.prices 4898 Bundle0612.v2 :=
  witness% EdenMoment.prices 4898 Zone612.valid2 Bundle0612.v2
private theorem check4898 : test 4898 Bundle0612.v2 (EdenMoment.prices 4898) pk4898.result = true := by decide +kernel
theorem ok4898 : Done EdenMoment.prices 4898 := ⟨Bundle0612.v2,pk4898,check4898⟩

private noncomputable def pk4899 : Packet EdenMoment.prices 4899 Bundle0612.v3 :=
  witness% EdenMoment.prices 4899 Zone612.valid3 Bundle0612.v3
private theorem check4899 : test 4899 Bundle0612.v3 (EdenMoment.prices 4899) pk4899.result = true := by decide +kernel
theorem ok4899 : Done EdenMoment.prices 4899 := ⟨Bundle0612.v3,pk4899,check4899⟩
theorem ready : Complete prices 4896 4900 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4896) (EdenMoment.single ok4897)) (EdenMoment.merge (EdenMoment.single ok4898) (EdenMoment.single ok4899)))
end TiltSeg1224
#print axioms TiltSeg1224.ready
