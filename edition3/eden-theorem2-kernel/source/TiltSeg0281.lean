import TiltDB
import TiltImport
import Zone0140
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0281

private noncomputable def pk1124 : Packet EdenMoment.prices 1124 Bundle0140.v4 :=
  witness% EdenMoment.prices 1124 Zone140.valid4 Bundle0140.v4
private theorem check1124 : test 1124 Bundle0140.v4 (EdenMoment.prices 1124) pk1124.result = true := by decide +kernel
theorem ok1124 : Done EdenMoment.prices 1124 := ⟨Bundle0140.v4,pk1124,check1124⟩

private noncomputable def pk1125 : Packet EdenMoment.prices 1125 Bundle0140.v5 :=
  witness% EdenMoment.prices 1125 Zone140.valid5 Bundle0140.v5
private theorem check1125 : test 1125 Bundle0140.v5 (EdenMoment.prices 1125) pk1125.result = true := by decide +kernel
theorem ok1125 : Done EdenMoment.prices 1125 := ⟨Bundle0140.v5,pk1125,check1125⟩

private noncomputable def pk1126 : Packet EdenMoment.prices 1126 Bundle0140.v6 :=
  witness% EdenMoment.prices 1126 Zone140.valid6 Bundle0140.v6
private theorem check1126 : test 1126 Bundle0140.v6 (EdenMoment.prices 1126) pk1126.result = true := by decide +kernel
theorem ok1126 : Done EdenMoment.prices 1126 := ⟨Bundle0140.v6,pk1126,check1126⟩

private noncomputable def pk1127 : Packet EdenMoment.prices 1127 Bundle0140.v7 :=
  witness% EdenMoment.prices 1127 Zone140.valid7 Bundle0140.v7
private theorem check1127 : test 1127 Bundle0140.v7 (EdenMoment.prices 1127) pk1127.result = true := by decide +kernel
theorem ok1127 : Done EdenMoment.prices 1127 := ⟨Bundle0140.v7,pk1127,check1127⟩
theorem ready : Complete prices 1124 1128 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1124) (EdenMoment.single ok1125)) (EdenMoment.merge (EdenMoment.single ok1126) (EdenMoment.single ok1127)))
end TiltSeg0281
#print axioms TiltSeg0281.ready
