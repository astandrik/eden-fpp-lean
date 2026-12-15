import TiltDB
import TiltImport
import Zone0734
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1468

private noncomputable def pk5872 : Packet EdenMoment.prices 5872 Bundle0734.v0 :=
  witness% EdenMoment.prices 5872 Zone734.valid0 Bundle0734.v0
private theorem check5872 : test 5872 Bundle0734.v0 (EdenMoment.prices 5872) pk5872.result = true := by decide +kernel
theorem ok5872 : Done EdenMoment.prices 5872 := ⟨Bundle0734.v0,pk5872,check5872⟩

private noncomputable def pk5873 : Packet EdenMoment.prices 5873 Bundle0734.v1 :=
  witness% EdenMoment.prices 5873 Zone734.valid1 Bundle0734.v1
private theorem check5873 : test 5873 Bundle0734.v1 (EdenMoment.prices 5873) pk5873.result = true := by decide +kernel
theorem ok5873 : Done EdenMoment.prices 5873 := ⟨Bundle0734.v1,pk5873,check5873⟩

private noncomputable def pk5874 : Packet EdenMoment.prices 5874 Bundle0734.v2 :=
  witness% EdenMoment.prices 5874 Zone734.valid2 Bundle0734.v2
private theorem check5874 : test 5874 Bundle0734.v2 (EdenMoment.prices 5874) pk5874.result = true := by decide +kernel
theorem ok5874 : Done EdenMoment.prices 5874 := ⟨Bundle0734.v2,pk5874,check5874⟩

private noncomputable def pk5875 : Packet EdenMoment.prices 5875 Bundle0734.v3 :=
  witness% EdenMoment.prices 5875 Zone734.valid3 Bundle0734.v3
private theorem check5875 : test 5875 Bundle0734.v3 (EdenMoment.prices 5875) pk5875.result = true := by decide +kernel
theorem ok5875 : Done EdenMoment.prices 5875 := ⟨Bundle0734.v3,pk5875,check5875⟩
theorem ready : Complete prices 5872 5876 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5872) (EdenMoment.single ok5873)) (EdenMoment.merge (EdenMoment.single ok5874) (EdenMoment.single ok5875)))
end TiltSeg1468
#print axioms TiltSeg1468.ready
