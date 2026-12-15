import TiltDB
import TiltImport
import Zone0269
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0539

private noncomputable def pk2156 : Packet EdenMoment.prices 2156 Bundle0269.v4 :=
  witness% EdenMoment.prices 2156 Zone269.valid4 Bundle0269.v4
private theorem check2156 : test 2156 Bundle0269.v4 (EdenMoment.prices 2156) pk2156.result = true := by decide +kernel
theorem ok2156 : Done EdenMoment.prices 2156 := ⟨Bundle0269.v4,pk2156,check2156⟩

private noncomputable def pk2157 : Packet EdenMoment.prices 2157 Bundle0269.v5 :=
  witness% EdenMoment.prices 2157 Zone269.valid5 Bundle0269.v5
private theorem check2157 : test 2157 Bundle0269.v5 (EdenMoment.prices 2157) pk2157.result = true := by decide +kernel
theorem ok2157 : Done EdenMoment.prices 2157 := ⟨Bundle0269.v5,pk2157,check2157⟩

private noncomputable def pk2158 : Packet EdenMoment.prices 2158 Bundle0269.v6 :=
  witness% EdenMoment.prices 2158 Zone269.valid6 Bundle0269.v6
private theorem check2158 : test 2158 Bundle0269.v6 (EdenMoment.prices 2158) pk2158.result = true := by decide +kernel
theorem ok2158 : Done EdenMoment.prices 2158 := ⟨Bundle0269.v6,pk2158,check2158⟩

private noncomputable def pk2159 : Packet EdenMoment.prices 2159 Bundle0269.v7 :=
  witness% EdenMoment.prices 2159 Zone269.valid7 Bundle0269.v7
private theorem check2159 : test 2159 Bundle0269.v7 (EdenMoment.prices 2159) pk2159.result = true := by decide +kernel
theorem ok2159 : Done EdenMoment.prices 2159 := ⟨Bundle0269.v7,pk2159,check2159⟩
theorem ready : Complete prices 2156 2160 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2156) (EdenMoment.single ok2157)) (EdenMoment.merge (EdenMoment.single ok2158) (EdenMoment.single ok2159)))
end TiltSeg0539
#print axioms TiltSeg0539.ready
