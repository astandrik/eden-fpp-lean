import TiltDB
import TiltImport
import Zone0018
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0036

private noncomputable def pk144 : Packet EdenMoment.prices 144 Bundle0018.v0 :=
  witness% EdenMoment.prices 144 Zone18.valid0 Bundle0018.v0
private theorem check144 : test 144 Bundle0018.v0 (EdenMoment.prices 144) pk144.result = true := by decide +kernel
theorem ok144 : Done EdenMoment.prices 144 := ⟨Bundle0018.v0,pk144,check144⟩

private noncomputable def pk145 : Packet EdenMoment.prices 145 Bundle0018.v1 :=
  witness% EdenMoment.prices 145 Zone18.valid1 Bundle0018.v1
private theorem check145 : test 145 Bundle0018.v1 (EdenMoment.prices 145) pk145.result = true := by decide +kernel
theorem ok145 : Done EdenMoment.prices 145 := ⟨Bundle0018.v1,pk145,check145⟩

private noncomputable def pk146 : Packet EdenMoment.prices 146 Bundle0018.v2 :=
  witness% EdenMoment.prices 146 Zone18.valid2 Bundle0018.v2
private theorem check146 : test 146 Bundle0018.v2 (EdenMoment.prices 146) pk146.result = true := by decide +kernel
theorem ok146 : Done EdenMoment.prices 146 := ⟨Bundle0018.v2,pk146,check146⟩

private noncomputable def pk147 : Packet EdenMoment.prices 147 Bundle0018.v3 :=
  witness% EdenMoment.prices 147 Zone18.valid3 Bundle0018.v3
private theorem check147 : test 147 Bundle0018.v3 (EdenMoment.prices 147) pk147.result = true := by decide +kernel
theorem ok147 : Done EdenMoment.prices 147 := ⟨Bundle0018.v3,pk147,check147⟩
theorem ready : Complete prices 144 148 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok144) (EdenMoment.single ok145)) (EdenMoment.merge (EdenMoment.single ok146) (EdenMoment.single ok147)))
end TiltSeg0036
#print axioms TiltSeg0036.ready
