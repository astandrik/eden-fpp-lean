import TiltDB
import TiltImport
import Zone0816
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1632

private noncomputable def pk6528 : Packet EdenMoment.prices 6528 Bundle0816.v0 :=
  witness% EdenMoment.prices 6528 Zone816.valid0 Bundle0816.v0
private theorem check6528 : test 6528 Bundle0816.v0 (EdenMoment.prices 6528) pk6528.result = true := by decide +kernel
theorem ok6528 : Done EdenMoment.prices 6528 := ⟨Bundle0816.v0,pk6528,check6528⟩

private noncomputable def pk6529 : Packet EdenMoment.prices 6529 Bundle0816.v1 :=
  witness% EdenMoment.prices 6529 Zone816.valid1 Bundle0816.v1
private theorem check6529 : test 6529 Bundle0816.v1 (EdenMoment.prices 6529) pk6529.result = true := by decide +kernel
theorem ok6529 : Done EdenMoment.prices 6529 := ⟨Bundle0816.v1,pk6529,check6529⟩

private noncomputable def pk6530 : Packet EdenMoment.prices 6530 Bundle0816.v2 :=
  witness% EdenMoment.prices 6530 Zone816.valid2 Bundle0816.v2
private theorem check6530 : test 6530 Bundle0816.v2 (EdenMoment.prices 6530) pk6530.result = true := by decide +kernel
theorem ok6530 : Done EdenMoment.prices 6530 := ⟨Bundle0816.v2,pk6530,check6530⟩

private noncomputable def pk6531 : Packet EdenMoment.prices 6531 Bundle0816.v3 :=
  witness% EdenMoment.prices 6531 Zone816.valid3 Bundle0816.v3
private theorem check6531 : test 6531 Bundle0816.v3 (EdenMoment.prices 6531) pk6531.result = true := by decide +kernel
theorem ok6531 : Done EdenMoment.prices 6531 := ⟨Bundle0816.v3,pk6531,check6531⟩
theorem ready : Complete prices 6528 6532 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6528) (EdenMoment.single ok6529)) (EdenMoment.merge (EdenMoment.single ok6530) (EdenMoment.single ok6531)))
end TiltSeg1632
#print axioms TiltSeg1632.ready
