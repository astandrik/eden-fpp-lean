import TiltDB
import TiltImport
import Zone0013
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0027

private noncomputable def pk108 : Packet EdenMoment.prices 108 Bundle0013.v4 :=
  witness% EdenMoment.prices 108 Zone13.valid4 Bundle0013.v4
private theorem check108 : test 108 Bundle0013.v4 (EdenMoment.prices 108) pk108.result = true := by decide +kernel
theorem ok108 : Done EdenMoment.prices 108 := ⟨Bundle0013.v4,pk108,check108⟩

private noncomputable def pk109 : Packet EdenMoment.prices 109 Bundle0013.v5 :=
  witness% EdenMoment.prices 109 Zone13.valid5 Bundle0013.v5
private theorem check109 : test 109 Bundle0013.v5 (EdenMoment.prices 109) pk109.result = true := by decide +kernel
theorem ok109 : Done EdenMoment.prices 109 := ⟨Bundle0013.v5,pk109,check109⟩

private noncomputable def pk110 : Packet EdenMoment.prices 110 Bundle0013.v6 :=
  witness% EdenMoment.prices 110 Zone13.valid6 Bundle0013.v6
private theorem check110 : test 110 Bundle0013.v6 (EdenMoment.prices 110) pk110.result = true := by decide +kernel
theorem ok110 : Done EdenMoment.prices 110 := ⟨Bundle0013.v6,pk110,check110⟩

private noncomputable def pk111 : Packet EdenMoment.prices 111 Bundle0013.v7 :=
  witness% EdenMoment.prices 111 Zone13.valid7 Bundle0013.v7
private theorem check111 : test 111 Bundle0013.v7 (EdenMoment.prices 111) pk111.result = true := by decide +kernel
theorem ok111 : Done EdenMoment.prices 111 := ⟨Bundle0013.v7,pk111,check111⟩
theorem ready : Complete prices 108 112 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok108) (EdenMoment.single ok109)) (EdenMoment.merge (EdenMoment.single ok110) (EdenMoment.single ok111)))
end TiltSeg0027
#print axioms TiltSeg0027.ready
