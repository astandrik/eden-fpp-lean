import TiltDB
import TiltImport
import Zone0157
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0314

private noncomputable def pk1256 : Packet EdenMoment.prices 1256 Bundle0157.v0 :=
  witness% EdenMoment.prices 1256 Zone157.valid0 Bundle0157.v0
private theorem check1256 : test 1256 Bundle0157.v0 (EdenMoment.prices 1256) pk1256.result = true := by decide +kernel
theorem ok1256 : Done EdenMoment.prices 1256 := ⟨Bundle0157.v0,pk1256,check1256⟩

private noncomputable def pk1257 : Packet EdenMoment.prices 1257 Bundle0157.v1 :=
  witness% EdenMoment.prices 1257 Zone157.valid1 Bundle0157.v1
private theorem check1257 : test 1257 Bundle0157.v1 (EdenMoment.prices 1257) pk1257.result = true := by decide +kernel
theorem ok1257 : Done EdenMoment.prices 1257 := ⟨Bundle0157.v1,pk1257,check1257⟩

private noncomputable def pk1258 : Packet EdenMoment.prices 1258 Bundle0157.v2 :=
  witness% EdenMoment.prices 1258 Zone157.valid2 Bundle0157.v2
private theorem check1258 : test 1258 Bundle0157.v2 (EdenMoment.prices 1258) pk1258.result = true := by decide +kernel
theorem ok1258 : Done EdenMoment.prices 1258 := ⟨Bundle0157.v2,pk1258,check1258⟩

private noncomputable def pk1259 : Packet EdenMoment.prices 1259 Bundle0157.v3 :=
  witness% EdenMoment.prices 1259 Zone157.valid3 Bundle0157.v3
private theorem check1259 : test 1259 Bundle0157.v3 (EdenMoment.prices 1259) pk1259.result = true := by decide +kernel
theorem ok1259 : Done EdenMoment.prices 1259 := ⟨Bundle0157.v3,pk1259,check1259⟩
theorem ready : Complete prices 1256 1260 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1256) (EdenMoment.single ok1257)) (EdenMoment.merge (EdenMoment.single ok1258) (EdenMoment.single ok1259)))
end TiltSeg0314
#print axioms TiltSeg0314.ready
