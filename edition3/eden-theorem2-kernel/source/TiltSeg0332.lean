import TiltDB
import TiltImport
import Zone0166
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0332

private noncomputable def pk1328 : Packet EdenMoment.prices 1328 Bundle0166.v0 :=
  witness% EdenMoment.prices 1328 Zone166.valid0 Bundle0166.v0
private theorem check1328 : test 1328 Bundle0166.v0 (EdenMoment.prices 1328) pk1328.result = true := by decide +kernel
theorem ok1328 : Done EdenMoment.prices 1328 := ⟨Bundle0166.v0,pk1328,check1328⟩

private noncomputable def pk1329 : Packet EdenMoment.prices 1329 Bundle0166.v1 :=
  witness% EdenMoment.prices 1329 Zone166.valid1 Bundle0166.v1
private theorem check1329 : test 1329 Bundle0166.v1 (EdenMoment.prices 1329) pk1329.result = true := by decide +kernel
theorem ok1329 : Done EdenMoment.prices 1329 := ⟨Bundle0166.v1,pk1329,check1329⟩

private noncomputable def pk1330 : Packet EdenMoment.prices 1330 Bundle0166.v2 :=
  witness% EdenMoment.prices 1330 Zone166.valid2 Bundle0166.v2
private theorem check1330 : test 1330 Bundle0166.v2 (EdenMoment.prices 1330) pk1330.result = true := by decide +kernel
theorem ok1330 : Done EdenMoment.prices 1330 := ⟨Bundle0166.v2,pk1330,check1330⟩

private noncomputable def pk1331 : Packet EdenMoment.prices 1331 Bundle0166.v3 :=
  witness% EdenMoment.prices 1331 Zone166.valid3 Bundle0166.v3
private theorem check1331 : test 1331 Bundle0166.v3 (EdenMoment.prices 1331) pk1331.result = true := by decide +kernel
theorem ok1331 : Done EdenMoment.prices 1331 := ⟨Bundle0166.v3,pk1331,check1331⟩
theorem ready : Complete prices 1328 1332 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1328) (EdenMoment.single ok1329)) (EdenMoment.merge (EdenMoment.single ok1330) (EdenMoment.single ok1331)))
end TiltSeg0332
#print axioms TiltSeg0332.ready
