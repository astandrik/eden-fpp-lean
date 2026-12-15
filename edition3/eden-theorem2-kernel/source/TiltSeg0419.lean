import TiltDB
import TiltImport
import Zone0209
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0419

private noncomputable def pk1676 : Packet EdenMoment.prices 1676 Bundle0209.v4 :=
  witness% EdenMoment.prices 1676 Zone209.valid4 Bundle0209.v4
private theorem check1676 : test 1676 Bundle0209.v4 (EdenMoment.prices 1676) pk1676.result = true := by decide +kernel
theorem ok1676 : Done EdenMoment.prices 1676 := ⟨Bundle0209.v4,pk1676,check1676⟩

private noncomputable def pk1677 : Packet EdenMoment.prices 1677 Bundle0209.v5 :=
  witness% EdenMoment.prices 1677 Zone209.valid5 Bundle0209.v5
private theorem check1677 : test 1677 Bundle0209.v5 (EdenMoment.prices 1677) pk1677.result = true := by decide +kernel
theorem ok1677 : Done EdenMoment.prices 1677 := ⟨Bundle0209.v5,pk1677,check1677⟩

private noncomputable def pk1678 : Packet EdenMoment.prices 1678 Bundle0209.v6 :=
  witness% EdenMoment.prices 1678 Zone209.valid6 Bundle0209.v6
private theorem check1678 : test 1678 Bundle0209.v6 (EdenMoment.prices 1678) pk1678.result = true := by decide +kernel
theorem ok1678 : Done EdenMoment.prices 1678 := ⟨Bundle0209.v6,pk1678,check1678⟩

private noncomputable def pk1679 : Packet EdenMoment.prices 1679 Bundle0209.v7 :=
  witness% EdenMoment.prices 1679 Zone209.valid7 Bundle0209.v7
private theorem check1679 : test 1679 Bundle0209.v7 (EdenMoment.prices 1679) pk1679.result = true := by decide +kernel
theorem ok1679 : Done EdenMoment.prices 1679 := ⟨Bundle0209.v7,pk1679,check1679⟩
theorem ready : Complete prices 1676 1680 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1676) (EdenMoment.single ok1677)) (EdenMoment.merge (EdenMoment.single ok1678) (EdenMoment.single ok1679)))
end TiltSeg0419
#print axioms TiltSeg0419.ready
