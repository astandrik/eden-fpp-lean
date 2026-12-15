import TiltDB
import TiltImport
import Zone0791
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1582

private noncomputable def pk6328 : Packet EdenMoment.prices 6328 Bundle0791.v0 :=
  witness% EdenMoment.prices 6328 Zone791.valid0 Bundle0791.v0
private theorem check6328 : test 6328 Bundle0791.v0 (EdenMoment.prices 6328) pk6328.result = true := by decide +kernel
theorem ok6328 : Done EdenMoment.prices 6328 := ⟨Bundle0791.v0,pk6328,check6328⟩

private noncomputable def pk6329 : Packet EdenMoment.prices 6329 Bundle0791.v1 :=
  witness% EdenMoment.prices 6329 Zone791.valid1 Bundle0791.v1
private theorem check6329 : test 6329 Bundle0791.v1 (EdenMoment.prices 6329) pk6329.result = true := by decide +kernel
theorem ok6329 : Done EdenMoment.prices 6329 := ⟨Bundle0791.v1,pk6329,check6329⟩

private noncomputable def pk6330 : Packet EdenMoment.prices 6330 Bundle0791.v2 :=
  witness% EdenMoment.prices 6330 Zone791.valid2 Bundle0791.v2
private theorem check6330 : test 6330 Bundle0791.v2 (EdenMoment.prices 6330) pk6330.result = true := by decide +kernel
theorem ok6330 : Done EdenMoment.prices 6330 := ⟨Bundle0791.v2,pk6330,check6330⟩

private noncomputable def pk6331 : Packet EdenMoment.prices 6331 Bundle0791.v3 :=
  witness% EdenMoment.prices 6331 Zone791.valid3 Bundle0791.v3
private theorem check6331 : test 6331 Bundle0791.v3 (EdenMoment.prices 6331) pk6331.result = true := by decide +kernel
theorem ok6331 : Done EdenMoment.prices 6331 := ⟨Bundle0791.v3,pk6331,check6331⟩
theorem ready : Complete prices 6328 6332 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6328) (EdenMoment.single ok6329)) (EdenMoment.merge (EdenMoment.single ok6330) (EdenMoment.single ok6331)))
end TiltSeg1582
#print axioms TiltSeg1582.ready
