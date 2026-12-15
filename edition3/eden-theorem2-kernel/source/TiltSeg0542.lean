import TiltDB
import TiltImport
import Zone0271
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0542

private noncomputable def pk2168 : Packet EdenMoment.prices 2168 Bundle0271.v0 :=
  witness% EdenMoment.prices 2168 Zone271.valid0 Bundle0271.v0
private theorem check2168 : test 2168 Bundle0271.v0 (EdenMoment.prices 2168) pk2168.result = true := by decide +kernel
theorem ok2168 : Done EdenMoment.prices 2168 := ⟨Bundle0271.v0,pk2168,check2168⟩

private noncomputable def pk2169 : Packet EdenMoment.prices 2169 Bundle0271.v1 :=
  witness% EdenMoment.prices 2169 Zone271.valid1 Bundle0271.v1
private theorem check2169 : test 2169 Bundle0271.v1 (EdenMoment.prices 2169) pk2169.result = true := by decide +kernel
theorem ok2169 : Done EdenMoment.prices 2169 := ⟨Bundle0271.v1,pk2169,check2169⟩

private noncomputable def pk2170 : Packet EdenMoment.prices 2170 Bundle0271.v2 :=
  witness% EdenMoment.prices 2170 Zone271.valid2 Bundle0271.v2
private theorem check2170 : test 2170 Bundle0271.v2 (EdenMoment.prices 2170) pk2170.result = true := by decide +kernel
theorem ok2170 : Done EdenMoment.prices 2170 := ⟨Bundle0271.v2,pk2170,check2170⟩

private noncomputable def pk2171 : Packet EdenMoment.prices 2171 Bundle0271.v3 :=
  witness% EdenMoment.prices 2171 Zone271.valid3 Bundle0271.v3
private theorem check2171 : test 2171 Bundle0271.v3 (EdenMoment.prices 2171) pk2171.result = true := by decide +kernel
theorem ok2171 : Done EdenMoment.prices 2171 := ⟨Bundle0271.v3,pk2171,check2171⟩
theorem ready : Complete prices 2168 2172 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2168) (EdenMoment.single ok2169)) (EdenMoment.merge (EdenMoment.single ok2170) (EdenMoment.single ok2171)))
end TiltSeg0542
#print axioms TiltSeg0542.ready
