import TiltDB
import TiltImport
import Zone0112
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0224

private noncomputable def pk896 : Packet EdenMoment.prices 896 Bundle0112.v0 :=
  witness% EdenMoment.prices 896 Zone112.valid0 Bundle0112.v0
private theorem check896 : test 896 Bundle0112.v0 (EdenMoment.prices 896) pk896.result = true := by decide +kernel
theorem ok896 : Done EdenMoment.prices 896 := ⟨Bundle0112.v0,pk896,check896⟩

private noncomputable def pk897 : Packet EdenMoment.prices 897 Bundle0112.v1 :=
  witness% EdenMoment.prices 897 Zone112.valid1 Bundle0112.v1
private theorem check897 : test 897 Bundle0112.v1 (EdenMoment.prices 897) pk897.result = true := by decide +kernel
theorem ok897 : Done EdenMoment.prices 897 := ⟨Bundle0112.v1,pk897,check897⟩

private noncomputable def pk898 : Packet EdenMoment.prices 898 Bundle0112.v2 :=
  witness% EdenMoment.prices 898 Zone112.valid2 Bundle0112.v2
private theorem check898 : test 898 Bundle0112.v2 (EdenMoment.prices 898) pk898.result = true := by decide +kernel
theorem ok898 : Done EdenMoment.prices 898 := ⟨Bundle0112.v2,pk898,check898⟩

private noncomputable def pk899 : Packet EdenMoment.prices 899 Bundle0112.v3 :=
  witness% EdenMoment.prices 899 Zone112.valid3 Bundle0112.v3
private theorem check899 : test 899 Bundle0112.v3 (EdenMoment.prices 899) pk899.result = true := by decide +kernel
theorem ok899 : Done EdenMoment.prices 899 := ⟨Bundle0112.v3,pk899,check899⟩
theorem ready : Complete prices 896 900 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok896) (EdenMoment.single ok897)) (EdenMoment.merge (EdenMoment.single ok898) (EdenMoment.single ok899)))
end TiltSeg0224
#print axioms TiltSeg0224.ready
