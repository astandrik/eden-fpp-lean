import TiltDB
import TiltImport
import Zone0803
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1607

private noncomputable def pk6428 : Packet EdenMoment.prices 6428 Bundle0803.v4 :=
  witness% EdenMoment.prices 6428 Zone803.valid4 Bundle0803.v4
private theorem check6428 : test 6428 Bundle0803.v4 (EdenMoment.prices 6428) pk6428.result = true := by decide +kernel
theorem ok6428 : Done EdenMoment.prices 6428 := ⟨Bundle0803.v4,pk6428,check6428⟩

private noncomputable def pk6429 : Packet EdenMoment.prices 6429 Bundle0803.v5 :=
  witness% EdenMoment.prices 6429 Zone803.valid5 Bundle0803.v5
private theorem check6429 : test 6429 Bundle0803.v5 (EdenMoment.prices 6429) pk6429.result = true := by decide +kernel
theorem ok6429 : Done EdenMoment.prices 6429 := ⟨Bundle0803.v5,pk6429,check6429⟩

private noncomputable def pk6430 : Packet EdenMoment.prices 6430 Bundle0803.v6 :=
  witness% EdenMoment.prices 6430 Zone803.valid6 Bundle0803.v6
private theorem check6430 : test 6430 Bundle0803.v6 (EdenMoment.prices 6430) pk6430.result = true := by decide +kernel
theorem ok6430 : Done EdenMoment.prices 6430 := ⟨Bundle0803.v6,pk6430,check6430⟩

private noncomputable def pk6431 : Packet EdenMoment.prices 6431 Bundle0803.v7 :=
  witness% EdenMoment.prices 6431 Zone803.valid7 Bundle0803.v7
private theorem check6431 : test 6431 Bundle0803.v7 (EdenMoment.prices 6431) pk6431.result = true := by decide +kernel
theorem ok6431 : Done EdenMoment.prices 6431 := ⟨Bundle0803.v7,pk6431,check6431⟩
theorem ready : Complete prices 6428 6432 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6428) (EdenMoment.single ok6429)) (EdenMoment.merge (EdenMoment.single ok6430) (EdenMoment.single ok6431)))
end TiltSeg1607
#print axioms TiltSeg1607.ready
