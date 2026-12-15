import TiltDB
import TiltImport
import Zone0515
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1031

private noncomputable def pk4124 : Packet EdenMoment.prices 4124 Bundle0515.v4 :=
  witness% EdenMoment.prices 4124 Zone515.valid4 Bundle0515.v4
private theorem check4124 : test 4124 Bundle0515.v4 (EdenMoment.prices 4124) pk4124.result = true := by decide +kernel
theorem ok4124 : Done EdenMoment.prices 4124 := ⟨Bundle0515.v4,pk4124,check4124⟩

private noncomputable def pk4125 : Packet EdenMoment.prices 4125 Bundle0515.v5 :=
  witness% EdenMoment.prices 4125 Zone515.valid5 Bundle0515.v5
private theorem check4125 : test 4125 Bundle0515.v5 (EdenMoment.prices 4125) pk4125.result = true := by decide +kernel
theorem ok4125 : Done EdenMoment.prices 4125 := ⟨Bundle0515.v5,pk4125,check4125⟩

private noncomputable def pk4126 : Packet EdenMoment.prices 4126 Bundle0515.v6 :=
  witness% EdenMoment.prices 4126 Zone515.valid6 Bundle0515.v6
private theorem check4126 : test 4126 Bundle0515.v6 (EdenMoment.prices 4126) pk4126.result = true := by decide +kernel
theorem ok4126 : Done EdenMoment.prices 4126 := ⟨Bundle0515.v6,pk4126,check4126⟩

private noncomputable def pk4127 : Packet EdenMoment.prices 4127 Bundle0515.v7 :=
  witness% EdenMoment.prices 4127 Zone515.valid7 Bundle0515.v7
private theorem check4127 : test 4127 Bundle0515.v7 (EdenMoment.prices 4127) pk4127.result = true := by decide +kernel
theorem ok4127 : Done EdenMoment.prices 4127 := ⟨Bundle0515.v7,pk4127,check4127⟩
theorem ready : Complete prices 4124 4128 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4124) (EdenMoment.single ok4125)) (EdenMoment.merge (EdenMoment.single ok4126) (EdenMoment.single ok4127)))
end TiltSeg1031
#print axioms TiltSeg1031.ready
