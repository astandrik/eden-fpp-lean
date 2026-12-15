import TiltDB
import TiltImport
import Zone0740
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1480

private noncomputable def pk5920 : Packet EdenMoment.prices 5920 Bundle0740.v0 :=
  witness% EdenMoment.prices 5920 Zone740.valid0 Bundle0740.v0
private theorem check5920 : test 5920 Bundle0740.v0 (EdenMoment.prices 5920) pk5920.result = true := by decide +kernel
theorem ok5920 : Done EdenMoment.prices 5920 := ⟨Bundle0740.v0,pk5920,check5920⟩

private noncomputable def pk5921 : Packet EdenMoment.prices 5921 Bundle0740.v1 :=
  witness% EdenMoment.prices 5921 Zone740.valid1 Bundle0740.v1
private theorem check5921 : test 5921 Bundle0740.v1 (EdenMoment.prices 5921) pk5921.result = true := by decide +kernel
theorem ok5921 : Done EdenMoment.prices 5921 := ⟨Bundle0740.v1,pk5921,check5921⟩

private noncomputable def pk5922 : Packet EdenMoment.prices 5922 Bundle0740.v2 :=
  witness% EdenMoment.prices 5922 Zone740.valid2 Bundle0740.v2
private theorem check5922 : test 5922 Bundle0740.v2 (EdenMoment.prices 5922) pk5922.result = true := by decide +kernel
theorem ok5922 : Done EdenMoment.prices 5922 := ⟨Bundle0740.v2,pk5922,check5922⟩

private noncomputable def pk5923 : Packet EdenMoment.prices 5923 Bundle0740.v3 :=
  witness% EdenMoment.prices 5923 Zone740.valid3 Bundle0740.v3
private theorem check5923 : test 5923 Bundle0740.v3 (EdenMoment.prices 5923) pk5923.result = true := by decide +kernel
theorem ok5923 : Done EdenMoment.prices 5923 := ⟨Bundle0740.v3,pk5923,check5923⟩
theorem ready : Complete prices 5920 5924 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5920) (EdenMoment.single ok5921)) (EdenMoment.merge (EdenMoment.single ok5922) (EdenMoment.single ok5923)))
end TiltSeg1480
#print axioms TiltSeg1480.ready
