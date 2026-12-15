import TiltDB
import TiltImport
import Zone0774
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1549

private noncomputable def pk6196 : Packet EdenMoment.prices 6196 Bundle0774.v4 :=
  witness% EdenMoment.prices 6196 Zone774.valid4 Bundle0774.v4
private theorem check6196 : test 6196 Bundle0774.v4 (EdenMoment.prices 6196) pk6196.result = true := by decide +kernel
theorem ok6196 : Done EdenMoment.prices 6196 := ⟨Bundle0774.v4,pk6196,check6196⟩

private noncomputable def pk6197 : Packet EdenMoment.prices 6197 Bundle0774.v5 :=
  witness% EdenMoment.prices 6197 Zone774.valid5 Bundle0774.v5
private theorem check6197 : test 6197 Bundle0774.v5 (EdenMoment.prices 6197) pk6197.result = true := by decide +kernel
theorem ok6197 : Done EdenMoment.prices 6197 := ⟨Bundle0774.v5,pk6197,check6197⟩

private noncomputable def pk6198 : Packet EdenMoment.prices 6198 Bundle0774.v6 :=
  witness% EdenMoment.prices 6198 Zone774.valid6 Bundle0774.v6
private theorem check6198 : test 6198 Bundle0774.v6 (EdenMoment.prices 6198) pk6198.result = true := by decide +kernel
theorem ok6198 : Done EdenMoment.prices 6198 := ⟨Bundle0774.v6,pk6198,check6198⟩

private noncomputable def pk6199 : Packet EdenMoment.prices 6199 Bundle0774.v7 :=
  witness% EdenMoment.prices 6199 Zone774.valid7 Bundle0774.v7
private theorem check6199 : test 6199 Bundle0774.v7 (EdenMoment.prices 6199) pk6199.result = true := by decide +kernel
theorem ok6199 : Done EdenMoment.prices 6199 := ⟨Bundle0774.v7,pk6199,check6199⟩
theorem ready : Complete prices 6196 6200 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6196) (EdenMoment.single ok6197)) (EdenMoment.merge (EdenMoment.single ok6198) (EdenMoment.single ok6199)))
end TiltSeg1549
#print axioms TiltSeg1549.ready
