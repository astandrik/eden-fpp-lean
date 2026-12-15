import TiltDB
import TiltImport
import Zone0015
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0031

private noncomputable def pk124 : Packet EdenMoment.prices 124 Bundle0015.v4 :=
  witness% EdenMoment.prices 124 Zone15.valid4 Bundle0015.v4
private theorem check124 : test 124 Bundle0015.v4 (EdenMoment.prices 124) pk124.result = true := by decide +kernel
theorem ok124 : Done EdenMoment.prices 124 := ⟨Bundle0015.v4,pk124,check124⟩

private noncomputable def pk125 : Packet EdenMoment.prices 125 Bundle0015.v5 :=
  witness% EdenMoment.prices 125 Zone15.valid5 Bundle0015.v5
private theorem check125 : test 125 Bundle0015.v5 (EdenMoment.prices 125) pk125.result = true := by decide +kernel
theorem ok125 : Done EdenMoment.prices 125 := ⟨Bundle0015.v5,pk125,check125⟩

private noncomputable def pk126 : Packet EdenMoment.prices 126 Bundle0015.v6 :=
  witness% EdenMoment.prices 126 Zone15.valid6 Bundle0015.v6
private theorem check126 : test 126 Bundle0015.v6 (EdenMoment.prices 126) pk126.result = true := by decide +kernel
theorem ok126 : Done EdenMoment.prices 126 := ⟨Bundle0015.v6,pk126,check126⟩

private noncomputable def pk127 : Packet EdenMoment.prices 127 Bundle0015.v7 :=
  witness% EdenMoment.prices 127 Zone15.valid7 Bundle0015.v7
private theorem check127 : test 127 Bundle0015.v7 (EdenMoment.prices 127) pk127.result = true := by decide +kernel
theorem ok127 : Done EdenMoment.prices 127 := ⟨Bundle0015.v7,pk127,check127⟩
theorem ready : Complete prices 124 128 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok124) (EdenMoment.single ok125)) (EdenMoment.merge (EdenMoment.single ok126) (EdenMoment.single ok127)))
end TiltSeg0031
#print axioms TiltSeg0031.ready
