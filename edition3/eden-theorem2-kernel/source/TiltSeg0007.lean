import TiltDB
import TiltImport
import Zone0003
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0007

private noncomputable def pk28 : Packet EdenMoment.prices 28 Bundle0003.v4 :=
  witness% EdenMoment.prices 28 Zone3.valid4 Bundle0003.v4
private theorem check28 : test 28 Bundle0003.v4 (EdenMoment.prices 28) pk28.result = true := by decide +kernel
theorem ok28 : Done EdenMoment.prices 28 := ⟨Bundle0003.v4,pk28,check28⟩

private noncomputable def pk29 : Packet EdenMoment.prices 29 Bundle0003.v5 :=
  witness% EdenMoment.prices 29 Zone3.valid5 Bundle0003.v5
private theorem check29 : test 29 Bundle0003.v5 (EdenMoment.prices 29) pk29.result = true := by decide +kernel
theorem ok29 : Done EdenMoment.prices 29 := ⟨Bundle0003.v5,pk29,check29⟩

private noncomputable def pk30 : Packet EdenMoment.prices 30 Bundle0003.v6 :=
  witness% EdenMoment.prices 30 Zone3.valid6 Bundle0003.v6
private theorem check30 : test 30 Bundle0003.v6 (EdenMoment.prices 30) pk30.result = true := by decide +kernel
theorem ok30 : Done EdenMoment.prices 30 := ⟨Bundle0003.v6,pk30,check30⟩

private noncomputable def pk31 : Packet EdenMoment.prices 31 Bundle0003.v7 :=
  witness% EdenMoment.prices 31 Zone3.valid7 Bundle0003.v7
private theorem check31 : test 31 Bundle0003.v7 (EdenMoment.prices 31) pk31.result = true := by decide +kernel
theorem ok31 : Done EdenMoment.prices 31 := ⟨Bundle0003.v7,pk31,check31⟩
theorem ready : Complete prices 28 32 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok28) (EdenMoment.single ok29)) (EdenMoment.merge (EdenMoment.single ok30) (EdenMoment.single ok31)))
end TiltSeg0007
#print axioms TiltSeg0007.ready
