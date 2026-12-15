import TiltDB
import TiltImport
import Zone0067
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0135

private noncomputable def pk540 : Packet EdenMoment.prices 540 Bundle0067.v4 :=
  witness% EdenMoment.prices 540 Zone67.valid4 Bundle0067.v4
private theorem check540 : test 540 Bundle0067.v4 (EdenMoment.prices 540) pk540.result = true := by decide +kernel
theorem ok540 : Done EdenMoment.prices 540 := ⟨Bundle0067.v4,pk540,check540⟩

private noncomputable def pk541 : Packet EdenMoment.prices 541 Bundle0067.v5 :=
  witness% EdenMoment.prices 541 Zone67.valid5 Bundle0067.v5
private theorem check541 : test 541 Bundle0067.v5 (EdenMoment.prices 541) pk541.result = true := by decide +kernel
theorem ok541 : Done EdenMoment.prices 541 := ⟨Bundle0067.v5,pk541,check541⟩

private noncomputable def pk542 : Packet EdenMoment.prices 542 Bundle0067.v6 :=
  witness% EdenMoment.prices 542 Zone67.valid6 Bundle0067.v6
private theorem check542 : test 542 Bundle0067.v6 (EdenMoment.prices 542) pk542.result = true := by decide +kernel
theorem ok542 : Done EdenMoment.prices 542 := ⟨Bundle0067.v6,pk542,check542⟩

private noncomputable def pk543 : Packet EdenMoment.prices 543 Bundle0067.v7 :=
  witness% EdenMoment.prices 543 Zone67.valid7 Bundle0067.v7
private theorem check543 : test 543 Bundle0067.v7 (EdenMoment.prices 543) pk543.result = true := by decide +kernel
theorem ok543 : Done EdenMoment.prices 543 := ⟨Bundle0067.v7,pk543,check543⟩
theorem ready : Complete prices 540 544 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok540) (EdenMoment.single ok541)) (EdenMoment.merge (EdenMoment.single ok542) (EdenMoment.single ok543)))
end TiltSeg0135
#print axioms TiltSeg0135.ready
