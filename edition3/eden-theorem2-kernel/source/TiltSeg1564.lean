import TiltDB
import TiltImport
import Zone0782
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1564

private noncomputable def pk6256 : Packet EdenMoment.prices 6256 Bundle0782.v0 :=
  witness% EdenMoment.prices 6256 Zone782.valid0 Bundle0782.v0
private theorem check6256 : test 6256 Bundle0782.v0 (EdenMoment.prices 6256) pk6256.result = true := by decide +kernel
theorem ok6256 : Done EdenMoment.prices 6256 := ⟨Bundle0782.v0,pk6256,check6256⟩

private noncomputable def pk6257 : Packet EdenMoment.prices 6257 Bundle0782.v1 :=
  witness% EdenMoment.prices 6257 Zone782.valid1 Bundle0782.v1
private theorem check6257 : test 6257 Bundle0782.v1 (EdenMoment.prices 6257) pk6257.result = true := by decide +kernel
theorem ok6257 : Done EdenMoment.prices 6257 := ⟨Bundle0782.v1,pk6257,check6257⟩

private noncomputable def pk6258 : Packet EdenMoment.prices 6258 Bundle0782.v2 :=
  witness% EdenMoment.prices 6258 Zone782.valid2 Bundle0782.v2
private theorem check6258 : test 6258 Bundle0782.v2 (EdenMoment.prices 6258) pk6258.result = true := by decide +kernel
theorem ok6258 : Done EdenMoment.prices 6258 := ⟨Bundle0782.v2,pk6258,check6258⟩

private noncomputable def pk6259 : Packet EdenMoment.prices 6259 Bundle0782.v3 :=
  witness% EdenMoment.prices 6259 Zone782.valid3 Bundle0782.v3
private theorem check6259 : test 6259 Bundle0782.v3 (EdenMoment.prices 6259) pk6259.result = true := by decide +kernel
theorem ok6259 : Done EdenMoment.prices 6259 := ⟨Bundle0782.v3,pk6259,check6259⟩
theorem ready : Complete prices 6256 6260 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6256) (EdenMoment.single ok6257)) (EdenMoment.merge (EdenMoment.single ok6258) (EdenMoment.single ok6259)))
end TiltSeg1564
#print axioms TiltSeg1564.ready
