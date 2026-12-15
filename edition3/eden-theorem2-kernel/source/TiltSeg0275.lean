import TiltDB
import TiltImport
import Zone0137
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0275

private noncomputable def pk1100 : Packet EdenMoment.prices 1100 Bundle0137.v4 :=
  witness% EdenMoment.prices 1100 Zone137.valid4 Bundle0137.v4
private theorem check1100 : test 1100 Bundle0137.v4 (EdenMoment.prices 1100) pk1100.result = true := by decide +kernel
theorem ok1100 : Done EdenMoment.prices 1100 := ⟨Bundle0137.v4,pk1100,check1100⟩

private noncomputable def pk1101 : Packet EdenMoment.prices 1101 Bundle0137.v5 :=
  witness% EdenMoment.prices 1101 Zone137.valid5 Bundle0137.v5
private theorem check1101 : test 1101 Bundle0137.v5 (EdenMoment.prices 1101) pk1101.result = true := by decide +kernel
theorem ok1101 : Done EdenMoment.prices 1101 := ⟨Bundle0137.v5,pk1101,check1101⟩

private noncomputable def pk1102 : Packet EdenMoment.prices 1102 Bundle0137.v6 :=
  witness% EdenMoment.prices 1102 Zone137.valid6 Bundle0137.v6
private theorem check1102 : test 1102 Bundle0137.v6 (EdenMoment.prices 1102) pk1102.result = true := by decide +kernel
theorem ok1102 : Done EdenMoment.prices 1102 := ⟨Bundle0137.v6,pk1102,check1102⟩

private noncomputable def pk1103 : Packet EdenMoment.prices 1103 Bundle0137.v7 :=
  witness% EdenMoment.prices 1103 Zone137.valid7 Bundle0137.v7
private theorem check1103 : test 1103 Bundle0137.v7 (EdenMoment.prices 1103) pk1103.result = true := by decide +kernel
theorem ok1103 : Done EdenMoment.prices 1103 := ⟨Bundle0137.v7,pk1103,check1103⟩
theorem ready : Complete prices 1100 1104 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1100) (EdenMoment.single ok1101)) (EdenMoment.merge (EdenMoment.single ok1102) (EdenMoment.single ok1103)))
end TiltSeg0275
#print axioms TiltSeg0275.ready
