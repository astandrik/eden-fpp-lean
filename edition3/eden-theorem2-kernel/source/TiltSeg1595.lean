import TiltDB
import TiltImport
import Zone0797
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1595

private noncomputable def pk6380 : Packet EdenMoment.prices 6380 Bundle0797.v4 :=
  witness% EdenMoment.prices 6380 Zone797.valid4 Bundle0797.v4
private theorem check6380 : test 6380 Bundle0797.v4 (EdenMoment.prices 6380) pk6380.result = true := by decide +kernel
theorem ok6380 : Done EdenMoment.prices 6380 := ⟨Bundle0797.v4,pk6380,check6380⟩

private noncomputable def pk6381 : Packet EdenMoment.prices 6381 Bundle0797.v5 :=
  witness% EdenMoment.prices 6381 Zone797.valid5 Bundle0797.v5
private theorem check6381 : test 6381 Bundle0797.v5 (EdenMoment.prices 6381) pk6381.result = true := by decide +kernel
theorem ok6381 : Done EdenMoment.prices 6381 := ⟨Bundle0797.v5,pk6381,check6381⟩

private noncomputable def pk6382 : Packet EdenMoment.prices 6382 Bundle0797.v6 :=
  witness% EdenMoment.prices 6382 Zone797.valid6 Bundle0797.v6
private theorem check6382 : test 6382 Bundle0797.v6 (EdenMoment.prices 6382) pk6382.result = true := by decide +kernel
theorem ok6382 : Done EdenMoment.prices 6382 := ⟨Bundle0797.v6,pk6382,check6382⟩

private noncomputable def pk6383 : Packet EdenMoment.prices 6383 Bundle0797.v7 :=
  witness% EdenMoment.prices 6383 Zone797.valid7 Bundle0797.v7
private theorem check6383 : test 6383 Bundle0797.v7 (EdenMoment.prices 6383) pk6383.result = true := by decide +kernel
theorem ok6383 : Done EdenMoment.prices 6383 := ⟨Bundle0797.v7,pk6383,check6383⟩
theorem ready : Complete prices 6380 6384 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6380) (EdenMoment.single ok6381)) (EdenMoment.merge (EdenMoment.single ok6382) (EdenMoment.single ok6383)))
end TiltSeg1595
#print axioms TiltSeg1595.ready
