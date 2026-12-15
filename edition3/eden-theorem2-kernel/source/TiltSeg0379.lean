import TiltDB
import TiltImport
import Zone0189
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0379

private noncomputable def pk1516 : Packet EdenMoment.prices 1516 Bundle0189.v4 :=
  witness% EdenMoment.prices 1516 Zone189.valid4 Bundle0189.v4
private theorem check1516 : test 1516 Bundle0189.v4 (EdenMoment.prices 1516) pk1516.result = true := by decide +kernel
theorem ok1516 : Done EdenMoment.prices 1516 := ⟨Bundle0189.v4,pk1516,check1516⟩

private noncomputable def pk1517 : Packet EdenMoment.prices 1517 Bundle0189.v5 :=
  witness% EdenMoment.prices 1517 Zone189.valid5 Bundle0189.v5
private theorem check1517 : test 1517 Bundle0189.v5 (EdenMoment.prices 1517) pk1517.result = true := by decide +kernel
theorem ok1517 : Done EdenMoment.prices 1517 := ⟨Bundle0189.v5,pk1517,check1517⟩

private noncomputable def pk1518 : Packet EdenMoment.prices 1518 Bundle0189.v6 :=
  witness% EdenMoment.prices 1518 Zone189.valid6 Bundle0189.v6
private theorem check1518 : test 1518 Bundle0189.v6 (EdenMoment.prices 1518) pk1518.result = true := by decide +kernel
theorem ok1518 : Done EdenMoment.prices 1518 := ⟨Bundle0189.v6,pk1518,check1518⟩

private noncomputable def pk1519 : Packet EdenMoment.prices 1519 Bundle0189.v7 :=
  witness% EdenMoment.prices 1519 Zone189.valid7 Bundle0189.v7
private theorem check1519 : test 1519 Bundle0189.v7 (EdenMoment.prices 1519) pk1519.result = true := by decide +kernel
theorem ok1519 : Done EdenMoment.prices 1519 := ⟨Bundle0189.v7,pk1519,check1519⟩
theorem ready : Complete prices 1516 1520 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1516) (EdenMoment.single ok1517)) (EdenMoment.merge (EdenMoment.single ok1518) (EdenMoment.single ok1519)))
end TiltSeg0379
#print axioms TiltSeg0379.ready
