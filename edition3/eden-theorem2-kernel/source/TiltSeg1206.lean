import TiltDB
import TiltImport
import Zone0603
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1206

private noncomputable def pk4824 : Packet EdenMoment.prices 4824 Bundle0603.v0 :=
  witness% EdenMoment.prices 4824 Zone603.valid0 Bundle0603.v0
private theorem check4824 : test 4824 Bundle0603.v0 (EdenMoment.prices 4824) pk4824.result = true := by decide +kernel
theorem ok4824 : Done EdenMoment.prices 4824 := ⟨Bundle0603.v0,pk4824,check4824⟩

private noncomputable def pk4825 : Packet EdenMoment.prices 4825 Bundle0603.v1 :=
  witness% EdenMoment.prices 4825 Zone603.valid1 Bundle0603.v1
private theorem check4825 : test 4825 Bundle0603.v1 (EdenMoment.prices 4825) pk4825.result = true := by decide +kernel
theorem ok4825 : Done EdenMoment.prices 4825 := ⟨Bundle0603.v1,pk4825,check4825⟩

private noncomputable def pk4826 : Packet EdenMoment.prices 4826 Bundle0603.v2 :=
  witness% EdenMoment.prices 4826 Zone603.valid2 Bundle0603.v2
private theorem check4826 : test 4826 Bundle0603.v2 (EdenMoment.prices 4826) pk4826.result = true := by decide +kernel
theorem ok4826 : Done EdenMoment.prices 4826 := ⟨Bundle0603.v2,pk4826,check4826⟩

private noncomputable def pk4827 : Packet EdenMoment.prices 4827 Bundle0603.v3 :=
  witness% EdenMoment.prices 4827 Zone603.valid3 Bundle0603.v3
private theorem check4827 : test 4827 Bundle0603.v3 (EdenMoment.prices 4827) pk4827.result = true := by decide +kernel
theorem ok4827 : Done EdenMoment.prices 4827 := ⟨Bundle0603.v3,pk4827,check4827⟩
theorem ready : Complete prices 4824 4828 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4824) (EdenMoment.single ok4825)) (EdenMoment.merge (EdenMoment.single ok4826) (EdenMoment.single ok4827)))
end TiltSeg1206
#print axioms TiltSeg1206.ready
