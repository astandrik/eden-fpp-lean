import TiltDB
import TiltImport
import Zone0362
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0724

private noncomputable def pk2896 : Packet EdenMoment.prices 2896 Bundle0362.v0 :=
  witness% EdenMoment.prices 2896 Zone362.valid0 Bundle0362.v0
private theorem check2896 : test 2896 Bundle0362.v0 (EdenMoment.prices 2896) pk2896.result = true := by decide +kernel
theorem ok2896 : Done EdenMoment.prices 2896 := ⟨Bundle0362.v0,pk2896,check2896⟩

private noncomputable def pk2897 : Packet EdenMoment.prices 2897 Bundle0362.v1 :=
  witness% EdenMoment.prices 2897 Zone362.valid1 Bundle0362.v1
private theorem check2897 : test 2897 Bundle0362.v1 (EdenMoment.prices 2897) pk2897.result = true := by decide +kernel
theorem ok2897 : Done EdenMoment.prices 2897 := ⟨Bundle0362.v1,pk2897,check2897⟩

private noncomputable def pk2898 : Packet EdenMoment.prices 2898 Bundle0362.v2 :=
  witness% EdenMoment.prices 2898 Zone362.valid2 Bundle0362.v2
private theorem check2898 : test 2898 Bundle0362.v2 (EdenMoment.prices 2898) pk2898.result = true := by decide +kernel
theorem ok2898 : Done EdenMoment.prices 2898 := ⟨Bundle0362.v2,pk2898,check2898⟩

private noncomputable def pk2899 : Packet EdenMoment.prices 2899 Bundle0362.v3 :=
  witness% EdenMoment.prices 2899 Zone362.valid3 Bundle0362.v3
private theorem check2899 : test 2899 Bundle0362.v3 (EdenMoment.prices 2899) pk2899.result = true := by decide +kernel
theorem ok2899 : Done EdenMoment.prices 2899 := ⟨Bundle0362.v3,pk2899,check2899⟩
theorem ready : Complete prices 2896 2900 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2896) (EdenMoment.single ok2897)) (EdenMoment.merge (EdenMoment.single ok2898) (EdenMoment.single ok2899)))
end TiltSeg0724
#print axioms TiltSeg0724.ready
