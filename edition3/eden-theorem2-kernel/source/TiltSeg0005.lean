import TiltDB
import TiltImport
import Zone0002
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0005

private noncomputable def pk20 : Packet EdenMoment.prices 20 Bundle0002.v4 :=
  witness% EdenMoment.prices 20 Zone2.valid4 Bundle0002.v4
private theorem check20 : test 20 Bundle0002.v4 (EdenMoment.prices 20) pk20.result = true := by decide +kernel
theorem ok20 : Done EdenMoment.prices 20 := ⟨Bundle0002.v4,pk20,check20⟩

private noncomputable def pk21 : Packet EdenMoment.prices 21 Bundle0002.v5 :=
  witness% EdenMoment.prices 21 Zone2.valid5 Bundle0002.v5
private theorem check21 : test 21 Bundle0002.v5 (EdenMoment.prices 21) pk21.result = true := by decide +kernel
theorem ok21 : Done EdenMoment.prices 21 := ⟨Bundle0002.v5,pk21,check21⟩

private noncomputable def pk22 : Packet EdenMoment.prices 22 Bundle0002.v6 :=
  witness% EdenMoment.prices 22 Zone2.valid6 Bundle0002.v6
private theorem check22 : test 22 Bundle0002.v6 (EdenMoment.prices 22) pk22.result = true := by decide +kernel
theorem ok22 : Done EdenMoment.prices 22 := ⟨Bundle0002.v6,pk22,check22⟩

private noncomputable def pk23 : Packet EdenMoment.prices 23 Bundle0002.v7 :=
  witness% EdenMoment.prices 23 Zone2.valid7 Bundle0002.v7
private theorem check23 : test 23 Bundle0002.v7 (EdenMoment.prices 23) pk23.result = true := by decide +kernel
theorem ok23 : Done EdenMoment.prices 23 := ⟨Bundle0002.v7,pk23,check23⟩
theorem ready : Complete prices 20 24 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok20) (EdenMoment.single ok21)) (EdenMoment.merge (EdenMoment.single ok22) (EdenMoment.single ok23)))
end TiltSeg0005
#print axioms TiltSeg0005.ready
