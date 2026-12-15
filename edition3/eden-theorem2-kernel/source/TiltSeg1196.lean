import TiltDB
import TiltImport
import Zone0598
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1196

private noncomputable def pk4784 : Packet EdenMoment.prices 4784 Bundle0598.v0 :=
  witness% EdenMoment.prices 4784 Zone598.valid0 Bundle0598.v0
private theorem check4784 : test 4784 Bundle0598.v0 (EdenMoment.prices 4784) pk4784.result = true := by decide +kernel
theorem ok4784 : Done EdenMoment.prices 4784 := ⟨Bundle0598.v0,pk4784,check4784⟩

private noncomputable def pk4785 : Packet EdenMoment.prices 4785 Bundle0598.v1 :=
  witness% EdenMoment.prices 4785 Zone598.valid1 Bundle0598.v1
private theorem check4785 : test 4785 Bundle0598.v1 (EdenMoment.prices 4785) pk4785.result = true := by decide +kernel
theorem ok4785 : Done EdenMoment.prices 4785 := ⟨Bundle0598.v1,pk4785,check4785⟩

private noncomputable def pk4786 : Packet EdenMoment.prices 4786 Bundle0598.v2 :=
  witness% EdenMoment.prices 4786 Zone598.valid2 Bundle0598.v2
private theorem check4786 : test 4786 Bundle0598.v2 (EdenMoment.prices 4786) pk4786.result = true := by decide +kernel
theorem ok4786 : Done EdenMoment.prices 4786 := ⟨Bundle0598.v2,pk4786,check4786⟩

private noncomputable def pk4787 : Packet EdenMoment.prices 4787 Bundle0598.v3 :=
  witness% EdenMoment.prices 4787 Zone598.valid3 Bundle0598.v3
private theorem check4787 : test 4787 Bundle0598.v3 (EdenMoment.prices 4787) pk4787.result = true := by decide +kernel
theorem ok4787 : Done EdenMoment.prices 4787 := ⟨Bundle0598.v3,pk4787,check4787⟩
theorem ready : Complete prices 4784 4788 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4784) (EdenMoment.single ok4785)) (EdenMoment.merge (EdenMoment.single ok4786) (EdenMoment.single ok4787)))
end TiltSeg1196
#print axioms TiltSeg1196.ready
