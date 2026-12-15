import TiltDB
import TiltImport
import Zone0801
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1602

private noncomputable def pk6408 : Packet EdenMoment.prices 6408 Bundle0801.v0 :=
  witness% EdenMoment.prices 6408 Zone801.valid0 Bundle0801.v0
private theorem check6408 : test 6408 Bundle0801.v0 (EdenMoment.prices 6408) pk6408.result = true := by decide +kernel
theorem ok6408 : Done EdenMoment.prices 6408 := ⟨Bundle0801.v0,pk6408,check6408⟩

private noncomputable def pk6409 : Packet EdenMoment.prices 6409 Bundle0801.v1 :=
  witness% EdenMoment.prices 6409 Zone801.valid1 Bundle0801.v1
private theorem check6409 : test 6409 Bundle0801.v1 (EdenMoment.prices 6409) pk6409.result = true := by decide +kernel
theorem ok6409 : Done EdenMoment.prices 6409 := ⟨Bundle0801.v1,pk6409,check6409⟩

private noncomputable def pk6410 : Packet EdenMoment.prices 6410 Bundle0801.v2 :=
  witness% EdenMoment.prices 6410 Zone801.valid2 Bundle0801.v2
private theorem check6410 : test 6410 Bundle0801.v2 (EdenMoment.prices 6410) pk6410.result = true := by decide +kernel
theorem ok6410 : Done EdenMoment.prices 6410 := ⟨Bundle0801.v2,pk6410,check6410⟩

private noncomputable def pk6411 : Packet EdenMoment.prices 6411 Bundle0801.v3 :=
  witness% EdenMoment.prices 6411 Zone801.valid3 Bundle0801.v3
private theorem check6411 : test 6411 Bundle0801.v3 (EdenMoment.prices 6411) pk6411.result = true := by decide +kernel
theorem ok6411 : Done EdenMoment.prices 6411 := ⟨Bundle0801.v3,pk6411,check6411⟩
theorem ready : Complete prices 6408 6412 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6408) (EdenMoment.single ok6409)) (EdenMoment.merge (EdenMoment.single ok6410) (EdenMoment.single ok6411)))
end TiltSeg1602
#print axioms TiltSeg1602.ready
