import TiltDB
import TiltImport
import Zone0606
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1212

private noncomputable def pk4848 : Packet EdenMoment.prices 4848 Bundle0606.v0 :=
  witness% EdenMoment.prices 4848 Zone606.valid0 Bundle0606.v0
private theorem check4848 : test 4848 Bundle0606.v0 (EdenMoment.prices 4848) pk4848.result = true := by decide +kernel
theorem ok4848 : Done EdenMoment.prices 4848 := ⟨Bundle0606.v0,pk4848,check4848⟩

private noncomputable def pk4849 : Packet EdenMoment.prices 4849 Bundle0606.v1 :=
  witness% EdenMoment.prices 4849 Zone606.valid1 Bundle0606.v1
private theorem check4849 : test 4849 Bundle0606.v1 (EdenMoment.prices 4849) pk4849.result = true := by decide +kernel
theorem ok4849 : Done EdenMoment.prices 4849 := ⟨Bundle0606.v1,pk4849,check4849⟩

private noncomputable def pk4850 : Packet EdenMoment.prices 4850 Bundle0606.v2 :=
  witness% EdenMoment.prices 4850 Zone606.valid2 Bundle0606.v2
private theorem check4850 : test 4850 Bundle0606.v2 (EdenMoment.prices 4850) pk4850.result = true := by decide +kernel
theorem ok4850 : Done EdenMoment.prices 4850 := ⟨Bundle0606.v2,pk4850,check4850⟩

private noncomputable def pk4851 : Packet EdenMoment.prices 4851 Bundle0606.v3 :=
  witness% EdenMoment.prices 4851 Zone606.valid3 Bundle0606.v3
private theorem check4851 : test 4851 Bundle0606.v3 (EdenMoment.prices 4851) pk4851.result = true := by decide +kernel
theorem ok4851 : Done EdenMoment.prices 4851 := ⟨Bundle0606.v3,pk4851,check4851⟩
theorem ready : Complete prices 4848 4852 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4848) (EdenMoment.single ok4849)) (EdenMoment.merge (EdenMoment.single ok4850) (EdenMoment.single ok4851)))
end TiltSeg1212
#print axioms TiltSeg1212.ready
