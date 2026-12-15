import TiltDB
import TiltImport
import Zone0365
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0730

private noncomputable def pk2920 : Packet EdenMoment.prices 2920 Bundle0365.v0 :=
  witness% EdenMoment.prices 2920 Zone365.valid0 Bundle0365.v0
private theorem check2920 : test 2920 Bundle0365.v0 (EdenMoment.prices 2920) pk2920.result = true := by decide +kernel
theorem ok2920 : Done EdenMoment.prices 2920 := ⟨Bundle0365.v0,pk2920,check2920⟩

private noncomputable def pk2921 : Packet EdenMoment.prices 2921 Bundle0365.v1 :=
  witness% EdenMoment.prices 2921 Zone365.valid1 Bundle0365.v1
private theorem check2921 : test 2921 Bundle0365.v1 (EdenMoment.prices 2921) pk2921.result = true := by decide +kernel
theorem ok2921 : Done EdenMoment.prices 2921 := ⟨Bundle0365.v1,pk2921,check2921⟩

private noncomputable def pk2922 : Packet EdenMoment.prices 2922 Bundle0365.v2 :=
  witness% EdenMoment.prices 2922 Zone365.valid2 Bundle0365.v2
private theorem check2922 : test 2922 Bundle0365.v2 (EdenMoment.prices 2922) pk2922.result = true := by decide +kernel
theorem ok2922 : Done EdenMoment.prices 2922 := ⟨Bundle0365.v2,pk2922,check2922⟩

private noncomputable def pk2923 : Packet EdenMoment.prices 2923 Bundle0365.v3 :=
  witness% EdenMoment.prices 2923 Zone365.valid3 Bundle0365.v3
private theorem check2923 : test 2923 Bundle0365.v3 (EdenMoment.prices 2923) pk2923.result = true := by decide +kernel
theorem ok2923 : Done EdenMoment.prices 2923 := ⟨Bundle0365.v3,pk2923,check2923⟩
theorem ready : Complete prices 2920 2924 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2920) (EdenMoment.single ok2921)) (EdenMoment.merge (EdenMoment.single ok2922) (EdenMoment.single ok2923)))
end TiltSeg0730
#print axioms TiltSeg0730.ready
