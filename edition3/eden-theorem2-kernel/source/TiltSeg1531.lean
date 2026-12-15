import TiltDB
import TiltImport
import Zone0765
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1531

private noncomputable def pk6124 : Packet EdenMoment.prices 6124 Bundle0765.v4 :=
  witness% EdenMoment.prices 6124 Zone765.valid4 Bundle0765.v4
private theorem check6124 : test 6124 Bundle0765.v4 (EdenMoment.prices 6124) pk6124.result = true := by decide +kernel
theorem ok6124 : Done EdenMoment.prices 6124 := ⟨Bundle0765.v4,pk6124,check6124⟩

private noncomputable def pk6125 : Packet EdenMoment.prices 6125 Bundle0765.v5 :=
  witness% EdenMoment.prices 6125 Zone765.valid5 Bundle0765.v5
private theorem check6125 : test 6125 Bundle0765.v5 (EdenMoment.prices 6125) pk6125.result = true := by decide +kernel
theorem ok6125 : Done EdenMoment.prices 6125 := ⟨Bundle0765.v5,pk6125,check6125⟩

private noncomputable def pk6126 : Packet EdenMoment.prices 6126 Bundle0765.v6 :=
  witness% EdenMoment.prices 6126 Zone765.valid6 Bundle0765.v6
private theorem check6126 : test 6126 Bundle0765.v6 (EdenMoment.prices 6126) pk6126.result = true := by decide +kernel
theorem ok6126 : Done EdenMoment.prices 6126 := ⟨Bundle0765.v6,pk6126,check6126⟩

private noncomputable def pk6127 : Packet EdenMoment.prices 6127 Bundle0765.v7 :=
  witness% EdenMoment.prices 6127 Zone765.valid7 Bundle0765.v7
private theorem check6127 : test 6127 Bundle0765.v7 (EdenMoment.prices 6127) pk6127.result = true := by decide +kernel
theorem ok6127 : Done EdenMoment.prices 6127 := ⟨Bundle0765.v7,pk6127,check6127⟩
theorem ready : Complete prices 6124 6128 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6124) (EdenMoment.single ok6125)) (EdenMoment.merge (EdenMoment.single ok6126) (EdenMoment.single ok6127)))
end TiltSeg1531
#print axioms TiltSeg1531.ready
