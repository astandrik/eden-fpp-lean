import TiltDB
import TiltImport
import Zone0060
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0121

private noncomputable def pk484 : Packet EdenMoment.prices 484 Bundle0060.v4 :=
  witness% EdenMoment.prices 484 Zone60.valid4 Bundle0060.v4
private theorem check484 : test 484 Bundle0060.v4 (EdenMoment.prices 484) pk484.result = true := by decide +kernel
theorem ok484 : Done EdenMoment.prices 484 := ⟨Bundle0060.v4,pk484,check484⟩

private noncomputable def pk485 : Packet EdenMoment.prices 485 Bundle0060.v5 :=
  witness% EdenMoment.prices 485 Zone60.valid5 Bundle0060.v5
private theorem check485 : test 485 Bundle0060.v5 (EdenMoment.prices 485) pk485.result = true := by decide +kernel
theorem ok485 : Done EdenMoment.prices 485 := ⟨Bundle0060.v5,pk485,check485⟩

private noncomputable def pk486 : Packet EdenMoment.prices 486 Bundle0060.v6 :=
  witness% EdenMoment.prices 486 Zone60.valid6 Bundle0060.v6
private theorem check486 : test 486 Bundle0060.v6 (EdenMoment.prices 486) pk486.result = true := by decide +kernel
theorem ok486 : Done EdenMoment.prices 486 := ⟨Bundle0060.v6,pk486,check486⟩

private noncomputable def pk487 : Packet EdenMoment.prices 487 Bundle0060.v7 :=
  witness% EdenMoment.prices 487 Zone60.valid7 Bundle0060.v7
private theorem check487 : test 487 Bundle0060.v7 (EdenMoment.prices 487) pk487.result = true := by decide +kernel
theorem ok487 : Done EdenMoment.prices 487 := ⟨Bundle0060.v7,pk487,check487⟩
theorem ready : Complete prices 484 488 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok484) (EdenMoment.single ok485)) (EdenMoment.merge (EdenMoment.single ok486) (EdenMoment.single ok487)))
end TiltSeg0121
#print axioms TiltSeg0121.ready
