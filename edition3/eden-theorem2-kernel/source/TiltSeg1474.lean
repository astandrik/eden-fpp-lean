import TiltDB
import TiltImport
import Zone0737
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1474

private noncomputable def pk5896 : Packet EdenMoment.prices 5896 Bundle0737.v0 :=
  witness% EdenMoment.prices 5896 Zone737.valid0 Bundle0737.v0
private theorem check5896 : test 5896 Bundle0737.v0 (EdenMoment.prices 5896) pk5896.result = true := by decide +kernel
theorem ok5896 : Done EdenMoment.prices 5896 := ⟨Bundle0737.v0,pk5896,check5896⟩

private noncomputable def pk5897 : Packet EdenMoment.prices 5897 Bundle0737.v1 :=
  witness% EdenMoment.prices 5897 Zone737.valid1 Bundle0737.v1
private theorem check5897 : test 5897 Bundle0737.v1 (EdenMoment.prices 5897) pk5897.result = true := by decide +kernel
theorem ok5897 : Done EdenMoment.prices 5897 := ⟨Bundle0737.v1,pk5897,check5897⟩

private noncomputable def pk5898 : Packet EdenMoment.prices 5898 Bundle0737.v2 :=
  witness% EdenMoment.prices 5898 Zone737.valid2 Bundle0737.v2
private theorem check5898 : test 5898 Bundle0737.v2 (EdenMoment.prices 5898) pk5898.result = true := by decide +kernel
theorem ok5898 : Done EdenMoment.prices 5898 := ⟨Bundle0737.v2,pk5898,check5898⟩

private noncomputable def pk5899 : Packet EdenMoment.prices 5899 Bundle0737.v3 :=
  witness% EdenMoment.prices 5899 Zone737.valid3 Bundle0737.v3
private theorem check5899 : test 5899 Bundle0737.v3 (EdenMoment.prices 5899) pk5899.result = true := by decide +kernel
theorem ok5899 : Done EdenMoment.prices 5899 := ⟨Bundle0737.v3,pk5899,check5899⟩
theorem ready : Complete prices 5896 5900 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5896) (EdenMoment.single ok5897)) (EdenMoment.merge (EdenMoment.single ok5898) (EdenMoment.single ok5899)))
end TiltSeg1474
#print axioms TiltSeg1474.ready
