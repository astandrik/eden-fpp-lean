import TiltDB
import TiltImport
import Zone0182
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0365

private noncomputable def pk1460 : Packet EdenMoment.prices 1460 Bundle0182.v4 :=
  witness% EdenMoment.prices 1460 Zone182.valid4 Bundle0182.v4
private theorem check1460 : test 1460 Bundle0182.v4 (EdenMoment.prices 1460) pk1460.result = true := by decide +kernel
theorem ok1460 : Done EdenMoment.prices 1460 := ⟨Bundle0182.v4,pk1460,check1460⟩

private noncomputable def pk1461 : Packet EdenMoment.prices 1461 Bundle0182.v5 :=
  witness% EdenMoment.prices 1461 Zone182.valid5 Bundle0182.v5
private theorem check1461 : test 1461 Bundle0182.v5 (EdenMoment.prices 1461) pk1461.result = true := by decide +kernel
theorem ok1461 : Done EdenMoment.prices 1461 := ⟨Bundle0182.v5,pk1461,check1461⟩

private noncomputable def pk1462 : Packet EdenMoment.prices 1462 Bundle0182.v6 :=
  witness% EdenMoment.prices 1462 Zone182.valid6 Bundle0182.v6
private theorem check1462 : test 1462 Bundle0182.v6 (EdenMoment.prices 1462) pk1462.result = true := by decide +kernel
theorem ok1462 : Done EdenMoment.prices 1462 := ⟨Bundle0182.v6,pk1462,check1462⟩

private noncomputable def pk1463 : Packet EdenMoment.prices 1463 Bundle0182.v7 :=
  witness% EdenMoment.prices 1463 Zone182.valid7 Bundle0182.v7
private theorem check1463 : test 1463 Bundle0182.v7 (EdenMoment.prices 1463) pk1463.result = true := by decide +kernel
theorem ok1463 : Done EdenMoment.prices 1463 := ⟨Bundle0182.v7,pk1463,check1463⟩
theorem ready : Complete prices 1460 1464 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1460) (EdenMoment.single ok1461)) (EdenMoment.merge (EdenMoment.single ok1462) (EdenMoment.single ok1463)))
end TiltSeg0365
#print axioms TiltSeg0365.ready
