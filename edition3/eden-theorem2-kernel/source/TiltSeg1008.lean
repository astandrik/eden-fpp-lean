import TiltDB
import TiltImport
import Zone0504
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1008

private noncomputable def pk4032 : Packet EdenMoment.prices 4032 Bundle0504.v0 :=
  witness% EdenMoment.prices 4032 Zone504.valid0 Bundle0504.v0
private theorem check4032 : test 4032 Bundle0504.v0 (EdenMoment.prices 4032) pk4032.result = true := by decide +kernel
theorem ok4032 : Done EdenMoment.prices 4032 := ⟨Bundle0504.v0,pk4032,check4032⟩

private noncomputable def pk4033 : Packet EdenMoment.prices 4033 Bundle0504.v1 :=
  witness% EdenMoment.prices 4033 Zone504.valid1 Bundle0504.v1
private theorem check4033 : test 4033 Bundle0504.v1 (EdenMoment.prices 4033) pk4033.result = true := by decide +kernel
theorem ok4033 : Done EdenMoment.prices 4033 := ⟨Bundle0504.v1,pk4033,check4033⟩

private noncomputable def pk4034 : Packet EdenMoment.prices 4034 Bundle0504.v2 :=
  witness% EdenMoment.prices 4034 Zone504.valid2 Bundle0504.v2
private theorem check4034 : test 4034 Bundle0504.v2 (EdenMoment.prices 4034) pk4034.result = true := by decide +kernel
theorem ok4034 : Done EdenMoment.prices 4034 := ⟨Bundle0504.v2,pk4034,check4034⟩

private noncomputable def pk4035 : Packet EdenMoment.prices 4035 Bundle0504.v3 :=
  witness% EdenMoment.prices 4035 Zone504.valid3 Bundle0504.v3
private theorem check4035 : test 4035 Bundle0504.v3 (EdenMoment.prices 4035) pk4035.result = true := by decide +kernel
theorem ok4035 : Done EdenMoment.prices 4035 := ⟨Bundle0504.v3,pk4035,check4035⟩
theorem ready : Complete prices 4032 4036 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4032) (EdenMoment.single ok4033)) (EdenMoment.merge (EdenMoment.single ok4034) (EdenMoment.single ok4035)))
end TiltSeg1008
#print axioms TiltSeg1008.ready
