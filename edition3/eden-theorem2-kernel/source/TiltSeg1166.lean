import TiltDB
import TiltImport
import Zone0583
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1166

private noncomputable def pk4664 : Packet EdenMoment.prices 4664 Bundle0583.v0 :=
  witness% EdenMoment.prices 4664 Zone583.valid0 Bundle0583.v0
private theorem check4664 : test 4664 Bundle0583.v0 (EdenMoment.prices 4664) pk4664.result = true := by decide +kernel
theorem ok4664 : Done EdenMoment.prices 4664 := ⟨Bundle0583.v0,pk4664,check4664⟩

private noncomputable def pk4665 : Packet EdenMoment.prices 4665 Bundle0583.v1 :=
  witness% EdenMoment.prices 4665 Zone583.valid1 Bundle0583.v1
private theorem check4665 : test 4665 Bundle0583.v1 (EdenMoment.prices 4665) pk4665.result = true := by decide +kernel
theorem ok4665 : Done EdenMoment.prices 4665 := ⟨Bundle0583.v1,pk4665,check4665⟩

private noncomputable def pk4666 : Packet EdenMoment.prices 4666 Bundle0583.v2 :=
  witness% EdenMoment.prices 4666 Zone583.valid2 Bundle0583.v2
private theorem check4666 : test 4666 Bundle0583.v2 (EdenMoment.prices 4666) pk4666.result = true := by decide +kernel
theorem ok4666 : Done EdenMoment.prices 4666 := ⟨Bundle0583.v2,pk4666,check4666⟩

private noncomputable def pk4667 : Packet EdenMoment.prices 4667 Bundle0583.v3 :=
  witness% EdenMoment.prices 4667 Zone583.valid3 Bundle0583.v3
private theorem check4667 : test 4667 Bundle0583.v3 (EdenMoment.prices 4667) pk4667.result = true := by decide +kernel
theorem ok4667 : Done EdenMoment.prices 4667 := ⟨Bundle0583.v3,pk4667,check4667⟩
theorem ready : Complete prices 4664 4668 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4664) (EdenMoment.single ok4665)) (EdenMoment.merge (EdenMoment.single ok4666) (EdenMoment.single ok4667)))
end TiltSeg1166
#print axioms TiltSeg1166.ready
