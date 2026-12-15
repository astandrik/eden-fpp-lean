import TiltDB
import TiltImport
import Zone0001
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0003

private noncomputable def pk12 : Packet EdenMoment.prices 12 Bundle0001.v4 :=
  witness% EdenMoment.prices 12 Zone1.valid4 Bundle0001.v4
private theorem check12 : test 12 Bundle0001.v4 (EdenMoment.prices 12) pk12.result = true := by decide +kernel
theorem ok12 : Done EdenMoment.prices 12 := ⟨Bundle0001.v4,pk12,check12⟩

private noncomputable def pk13 : Packet EdenMoment.prices 13 Bundle0001.v5 :=
  witness% EdenMoment.prices 13 Zone1.valid5 Bundle0001.v5
private theorem check13 : test 13 Bundle0001.v5 (EdenMoment.prices 13) pk13.result = true := by decide +kernel
theorem ok13 : Done EdenMoment.prices 13 := ⟨Bundle0001.v5,pk13,check13⟩

private noncomputable def pk14 : Packet EdenMoment.prices 14 Bundle0001.v6 :=
  witness% EdenMoment.prices 14 Zone1.valid6 Bundle0001.v6
private theorem check14 : test 14 Bundle0001.v6 (EdenMoment.prices 14) pk14.result = true := by decide +kernel
theorem ok14 : Done EdenMoment.prices 14 := ⟨Bundle0001.v6,pk14,check14⟩

private noncomputable def pk15 : Packet EdenMoment.prices 15 Bundle0001.v7 :=
  witness% EdenMoment.prices 15 Zone1.valid7 Bundle0001.v7
private theorem check15 : test 15 Bundle0001.v7 (EdenMoment.prices 15) pk15.result = true := by decide +kernel
theorem ok15 : Done EdenMoment.prices 15 := ⟨Bundle0001.v7,pk15,check15⟩
theorem ready : Complete prices 12 16 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok12) (EdenMoment.single ok13)) (EdenMoment.merge (EdenMoment.single ok14) (EdenMoment.single ok15)))
end TiltSeg0003
#print axioms TiltSeg0003.ready
