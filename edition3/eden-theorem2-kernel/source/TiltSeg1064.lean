import TiltDB
import TiltImport
import Zone0532
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1064

private noncomputable def pk4256 : Packet EdenMoment.prices 4256 Bundle0532.v0 :=
  witness% EdenMoment.prices 4256 Zone532.valid0 Bundle0532.v0
private theorem check4256 : test 4256 Bundle0532.v0 (EdenMoment.prices 4256) pk4256.result = true := by decide +kernel
theorem ok4256 : Done EdenMoment.prices 4256 := ⟨Bundle0532.v0,pk4256,check4256⟩

private noncomputable def pk4257 : Packet EdenMoment.prices 4257 Bundle0532.v1 :=
  witness% EdenMoment.prices 4257 Zone532.valid1 Bundle0532.v1
private theorem check4257 : test 4257 Bundle0532.v1 (EdenMoment.prices 4257) pk4257.result = true := by decide +kernel
theorem ok4257 : Done EdenMoment.prices 4257 := ⟨Bundle0532.v1,pk4257,check4257⟩

private noncomputable def pk4258 : Packet EdenMoment.prices 4258 Bundle0532.v2 :=
  witness% EdenMoment.prices 4258 Zone532.valid2 Bundle0532.v2
private theorem check4258 : test 4258 Bundle0532.v2 (EdenMoment.prices 4258) pk4258.result = true := by decide +kernel
theorem ok4258 : Done EdenMoment.prices 4258 := ⟨Bundle0532.v2,pk4258,check4258⟩

private noncomputable def pk4259 : Packet EdenMoment.prices 4259 Bundle0532.v3 :=
  witness% EdenMoment.prices 4259 Zone532.valid3 Bundle0532.v3
private theorem check4259 : test 4259 Bundle0532.v3 (EdenMoment.prices 4259) pk4259.result = true := by decide +kernel
theorem ok4259 : Done EdenMoment.prices 4259 := ⟨Bundle0532.v3,pk4259,check4259⟩
theorem ready : Complete prices 4256 4260 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4256) (EdenMoment.single ok4257)) (EdenMoment.merge (EdenMoment.single ok4258) (EdenMoment.single ok4259)))
end TiltSeg1064
#print axioms TiltSeg1064.ready
