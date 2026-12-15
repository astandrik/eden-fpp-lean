import TiltDB
import TiltImport
import Zone0004
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0008

private noncomputable def pk32 : Packet EdenMoment.prices 32 Bundle0004.v0 :=
  witness% EdenMoment.prices 32 Zone4.valid0 Bundle0004.v0
private theorem check32 : test 32 Bundle0004.v0 (EdenMoment.prices 32) pk32.result = true := by decide +kernel
theorem ok32 : Done EdenMoment.prices 32 := ⟨Bundle0004.v0,pk32,check32⟩

private noncomputable def pk33 : Packet EdenMoment.prices 33 Bundle0004.v1 :=
  witness% EdenMoment.prices 33 Zone4.valid1 Bundle0004.v1
private theorem check33 : test 33 Bundle0004.v1 (EdenMoment.prices 33) pk33.result = true := by decide +kernel
theorem ok33 : Done EdenMoment.prices 33 := ⟨Bundle0004.v1,pk33,check33⟩

private noncomputable def pk34 : Packet EdenMoment.prices 34 Bundle0004.v2 :=
  witness% EdenMoment.prices 34 Zone4.valid2 Bundle0004.v2
private theorem check34 : test 34 Bundle0004.v2 (EdenMoment.prices 34) pk34.result = true := by decide +kernel
theorem ok34 : Done EdenMoment.prices 34 := ⟨Bundle0004.v2,pk34,check34⟩

private noncomputable def pk35 : Packet EdenMoment.prices 35 Bundle0004.v3 :=
  witness% EdenMoment.prices 35 Zone4.valid3 Bundle0004.v3
private theorem check35 : test 35 Bundle0004.v3 (EdenMoment.prices 35) pk35.result = true := by decide +kernel
theorem ok35 : Done EdenMoment.prices 35 := ⟨Bundle0004.v3,pk35,check35⟩
theorem ready : Complete prices 32 36 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok32) (EdenMoment.single ok33)) (EdenMoment.merge (EdenMoment.single ok34) (EdenMoment.single ok35)))
end TiltSeg0008
#print axioms TiltSeg0008.ready
