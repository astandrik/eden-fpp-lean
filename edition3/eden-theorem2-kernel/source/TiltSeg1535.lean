import TiltDB
import TiltImport
import Zone0767
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1535

private noncomputable def pk6140 : Packet EdenMoment.prices 6140 Bundle0767.v4 :=
  witness% EdenMoment.prices 6140 Zone767.valid4 Bundle0767.v4
private theorem check6140 : test 6140 Bundle0767.v4 (EdenMoment.prices 6140) pk6140.result = true := by decide +kernel
theorem ok6140 : Done EdenMoment.prices 6140 := ⟨Bundle0767.v4,pk6140,check6140⟩

private noncomputable def pk6141 : Packet EdenMoment.prices 6141 Bundle0767.v5 :=
  witness% EdenMoment.prices 6141 Zone767.valid5 Bundle0767.v5
private theorem check6141 : test 6141 Bundle0767.v5 (EdenMoment.prices 6141) pk6141.result = true := by decide +kernel
theorem ok6141 : Done EdenMoment.prices 6141 := ⟨Bundle0767.v5,pk6141,check6141⟩

private noncomputable def pk6142 : Packet EdenMoment.prices 6142 Bundle0767.v6 :=
  witness% EdenMoment.prices 6142 Zone767.valid6 Bundle0767.v6
private theorem check6142 : test 6142 Bundle0767.v6 (EdenMoment.prices 6142) pk6142.result = true := by decide +kernel
theorem ok6142 : Done EdenMoment.prices 6142 := ⟨Bundle0767.v6,pk6142,check6142⟩

private noncomputable def pk6143 : Packet EdenMoment.prices 6143 Bundle0767.v7 :=
  witness% EdenMoment.prices 6143 Zone767.valid7 Bundle0767.v7
private theorem check6143 : test 6143 Bundle0767.v7 (EdenMoment.prices 6143) pk6143.result = true := by decide +kernel
theorem ok6143 : Done EdenMoment.prices 6143 := ⟨Bundle0767.v7,pk6143,check6143⟩
theorem ready : Complete prices 6140 6144 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6140) (EdenMoment.single ok6141)) (EdenMoment.merge (EdenMoment.single ok6142) (EdenMoment.single ok6143)))
end TiltSeg1535
#print axioms TiltSeg1535.ready
