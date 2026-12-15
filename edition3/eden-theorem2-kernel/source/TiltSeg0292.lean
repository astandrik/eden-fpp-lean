import TiltDB
import TiltImport
import Zone0146
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0292

private noncomputable def pk1168 : Packet EdenMoment.prices 1168 Bundle0146.v0 :=
  witness% EdenMoment.prices 1168 Zone146.valid0 Bundle0146.v0
private theorem check1168 : test 1168 Bundle0146.v0 (EdenMoment.prices 1168) pk1168.result = true := by decide +kernel
theorem ok1168 : Done EdenMoment.prices 1168 := ⟨Bundle0146.v0,pk1168,check1168⟩

private noncomputable def pk1169 : Packet EdenMoment.prices 1169 Bundle0146.v1 :=
  witness% EdenMoment.prices 1169 Zone146.valid1 Bundle0146.v1
private theorem check1169 : test 1169 Bundle0146.v1 (EdenMoment.prices 1169) pk1169.result = true := by decide +kernel
theorem ok1169 : Done EdenMoment.prices 1169 := ⟨Bundle0146.v1,pk1169,check1169⟩

private noncomputable def pk1170 : Packet EdenMoment.prices 1170 Bundle0146.v2 :=
  witness% EdenMoment.prices 1170 Zone146.valid2 Bundle0146.v2
private theorem check1170 : test 1170 Bundle0146.v2 (EdenMoment.prices 1170) pk1170.result = true := by decide +kernel
theorem ok1170 : Done EdenMoment.prices 1170 := ⟨Bundle0146.v2,pk1170,check1170⟩

private noncomputable def pk1171 : Packet EdenMoment.prices 1171 Bundle0146.v3 :=
  witness% EdenMoment.prices 1171 Zone146.valid3 Bundle0146.v3
private theorem check1171 : test 1171 Bundle0146.v3 (EdenMoment.prices 1171) pk1171.result = true := by decide +kernel
theorem ok1171 : Done EdenMoment.prices 1171 := ⟨Bundle0146.v3,pk1171,check1171⟩
theorem ready : Complete prices 1168 1172 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1168) (EdenMoment.single ok1169)) (EdenMoment.merge (EdenMoment.single ok1170) (EdenMoment.single ok1171)))
end TiltSeg0292
#print axioms TiltSeg0292.ready
