import TiltDB
import TiltImport
import Zone0507
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1015

private noncomputable def pk4060 : Packet EdenMoment.prices 4060 Bundle0507.v4 :=
  witness% EdenMoment.prices 4060 Zone507.valid4 Bundle0507.v4
private theorem check4060 : test 4060 Bundle0507.v4 (EdenMoment.prices 4060) pk4060.result = true := by decide +kernel
theorem ok4060 : Done EdenMoment.prices 4060 := ⟨Bundle0507.v4,pk4060,check4060⟩

private noncomputable def pk4061 : Packet EdenMoment.prices 4061 Bundle0507.v5 :=
  witness% EdenMoment.prices 4061 Zone507.valid5 Bundle0507.v5
private theorem check4061 : test 4061 Bundle0507.v5 (EdenMoment.prices 4061) pk4061.result = true := by decide +kernel
theorem ok4061 : Done EdenMoment.prices 4061 := ⟨Bundle0507.v5,pk4061,check4061⟩

private noncomputable def pk4062 : Packet EdenMoment.prices 4062 Bundle0507.v6 :=
  witness% EdenMoment.prices 4062 Zone507.valid6 Bundle0507.v6
private theorem check4062 : test 4062 Bundle0507.v6 (EdenMoment.prices 4062) pk4062.result = true := by decide +kernel
theorem ok4062 : Done EdenMoment.prices 4062 := ⟨Bundle0507.v6,pk4062,check4062⟩

private noncomputable def pk4063 : Packet EdenMoment.prices 4063 Bundle0507.v7 :=
  witness% EdenMoment.prices 4063 Zone507.valid7 Bundle0507.v7
private theorem check4063 : test 4063 Bundle0507.v7 (EdenMoment.prices 4063) pk4063.result = true := by decide +kernel
theorem ok4063 : Done EdenMoment.prices 4063 := ⟨Bundle0507.v7,pk4063,check4063⟩
theorem ready : Complete prices 4060 4064 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4060) (EdenMoment.single ok4061)) (EdenMoment.merge (EdenMoment.single ok4062) (EdenMoment.single ok4063)))
end TiltSeg1015
#print axioms TiltSeg1015.ready
