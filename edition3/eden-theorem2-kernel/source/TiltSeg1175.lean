import TiltDB
import TiltImport
import Zone0587
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1175

private noncomputable def pk4700 : Packet EdenMoment.prices 4700 Bundle0587.v4 :=
  witness% EdenMoment.prices 4700 Zone587.valid4 Bundle0587.v4
private theorem check4700 : test 4700 Bundle0587.v4 (EdenMoment.prices 4700) pk4700.result = true := by decide +kernel
theorem ok4700 : Done EdenMoment.prices 4700 := ⟨Bundle0587.v4,pk4700,check4700⟩

private noncomputable def pk4701 : Packet EdenMoment.prices 4701 Bundle0587.v5 :=
  witness% EdenMoment.prices 4701 Zone587.valid5 Bundle0587.v5
private theorem check4701 : test 4701 Bundle0587.v5 (EdenMoment.prices 4701) pk4701.result = true := by decide +kernel
theorem ok4701 : Done EdenMoment.prices 4701 := ⟨Bundle0587.v5,pk4701,check4701⟩

private noncomputable def pk4702 : Packet EdenMoment.prices 4702 Bundle0587.v6 :=
  witness% EdenMoment.prices 4702 Zone587.valid6 Bundle0587.v6
private theorem check4702 : test 4702 Bundle0587.v6 (EdenMoment.prices 4702) pk4702.result = true := by decide +kernel
theorem ok4702 : Done EdenMoment.prices 4702 := ⟨Bundle0587.v6,pk4702,check4702⟩

private noncomputable def pk4703 : Packet EdenMoment.prices 4703 Bundle0587.v7 :=
  witness% EdenMoment.prices 4703 Zone587.valid7 Bundle0587.v7
private theorem check4703 : test 4703 Bundle0587.v7 (EdenMoment.prices 4703) pk4703.result = true := by decide +kernel
theorem ok4703 : Done EdenMoment.prices 4703 := ⟨Bundle0587.v7,pk4703,check4703⟩
theorem ready : Complete prices 4700 4704 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4700) (EdenMoment.single ok4701)) (EdenMoment.merge (EdenMoment.single ok4702) (EdenMoment.single ok4703)))
end TiltSeg1175
#print axioms TiltSeg1175.ready
