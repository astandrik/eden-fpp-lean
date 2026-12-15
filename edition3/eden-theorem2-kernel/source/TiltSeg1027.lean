import TiltDB
import TiltImport
import Zone0513
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1027

private noncomputable def pk4108 : Packet EdenMoment.prices 4108 Bundle0513.v4 :=
  witness% EdenMoment.prices 4108 Zone513.valid4 Bundle0513.v4
private theorem check4108 : test 4108 Bundle0513.v4 (EdenMoment.prices 4108) pk4108.result = true := by decide +kernel
theorem ok4108 : Done EdenMoment.prices 4108 := ⟨Bundle0513.v4,pk4108,check4108⟩

private noncomputable def pk4109 : Packet EdenMoment.prices 4109 Bundle0513.v5 :=
  witness% EdenMoment.prices 4109 Zone513.valid5 Bundle0513.v5
private theorem check4109 : test 4109 Bundle0513.v5 (EdenMoment.prices 4109) pk4109.result = true := by decide +kernel
theorem ok4109 : Done EdenMoment.prices 4109 := ⟨Bundle0513.v5,pk4109,check4109⟩

private noncomputable def pk4110 : Packet EdenMoment.prices 4110 Bundle0513.v6 :=
  witness% EdenMoment.prices 4110 Zone513.valid6 Bundle0513.v6
private theorem check4110 : test 4110 Bundle0513.v6 (EdenMoment.prices 4110) pk4110.result = true := by decide +kernel
theorem ok4110 : Done EdenMoment.prices 4110 := ⟨Bundle0513.v6,pk4110,check4110⟩

private noncomputable def pk4111 : Packet EdenMoment.prices 4111 Bundle0513.v7 :=
  witness% EdenMoment.prices 4111 Zone513.valid7 Bundle0513.v7
private theorem check4111 : test 4111 Bundle0513.v7 (EdenMoment.prices 4111) pk4111.result = true := by decide +kernel
theorem ok4111 : Done EdenMoment.prices 4111 := ⟨Bundle0513.v7,pk4111,check4111⟩
theorem ready : Complete prices 4108 4112 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4108) (EdenMoment.single ok4109)) (EdenMoment.merge (EdenMoment.single ok4110) (EdenMoment.single ok4111)))
end TiltSeg1027
#print axioms TiltSeg1027.ready
