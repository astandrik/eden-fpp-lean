import TiltDB
import TiltImport
import Zone0025
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0051

private noncomputable def pk204 : Packet EdenMoment.prices 204 Bundle0025.v4 :=
  witness% EdenMoment.prices 204 Zone25.valid4 Bundle0025.v4
private theorem check204 : test 204 Bundle0025.v4 (EdenMoment.prices 204) pk204.result = true := by decide +kernel
theorem ok204 : Done EdenMoment.prices 204 := ⟨Bundle0025.v4,pk204,check204⟩

private noncomputable def pk205 : Packet EdenMoment.prices 205 Bundle0025.v5 :=
  witness% EdenMoment.prices 205 Zone25.valid5 Bundle0025.v5
private theorem check205 : test 205 Bundle0025.v5 (EdenMoment.prices 205) pk205.result = true := by decide +kernel
theorem ok205 : Done EdenMoment.prices 205 := ⟨Bundle0025.v5,pk205,check205⟩

private noncomputable def pk206 : Packet EdenMoment.prices 206 Bundle0025.v6 :=
  witness% EdenMoment.prices 206 Zone25.valid6 Bundle0025.v6
private theorem check206 : test 206 Bundle0025.v6 (EdenMoment.prices 206) pk206.result = true := by decide +kernel
theorem ok206 : Done EdenMoment.prices 206 := ⟨Bundle0025.v6,pk206,check206⟩

private noncomputable def pk207 : Packet EdenMoment.prices 207 Bundle0025.v7 :=
  witness% EdenMoment.prices 207 Zone25.valid7 Bundle0025.v7
private theorem check207 : test 207 Bundle0025.v7 (EdenMoment.prices 207) pk207.result = true := by decide +kernel
theorem ok207 : Done EdenMoment.prices 207 := ⟨Bundle0025.v7,pk207,check207⟩
theorem ready : Complete prices 204 208 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok204) (EdenMoment.single ok205)) (EdenMoment.merge (EdenMoment.single ok206) (EdenMoment.single ok207)))
end TiltSeg0051
#print axioms TiltSeg0051.ready
