import TiltDB
import TiltImport
import Zone0604
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1208

private noncomputable def pk4832 : Packet EdenMoment.prices 4832 Bundle0604.v0 :=
  witness% EdenMoment.prices 4832 Zone604.valid0 Bundle0604.v0
private theorem check4832 : test 4832 Bundle0604.v0 (EdenMoment.prices 4832) pk4832.result = true := by decide +kernel
theorem ok4832 : Done EdenMoment.prices 4832 := ⟨Bundle0604.v0,pk4832,check4832⟩

private noncomputable def pk4833 : Packet EdenMoment.prices 4833 Bundle0604.v1 :=
  witness% EdenMoment.prices 4833 Zone604.valid1 Bundle0604.v1
private theorem check4833 : test 4833 Bundle0604.v1 (EdenMoment.prices 4833) pk4833.result = true := by decide +kernel
theorem ok4833 : Done EdenMoment.prices 4833 := ⟨Bundle0604.v1,pk4833,check4833⟩

private noncomputable def pk4834 : Packet EdenMoment.prices 4834 Bundle0604.v2 :=
  witness% EdenMoment.prices 4834 Zone604.valid2 Bundle0604.v2
private theorem check4834 : test 4834 Bundle0604.v2 (EdenMoment.prices 4834) pk4834.result = true := by decide +kernel
theorem ok4834 : Done EdenMoment.prices 4834 := ⟨Bundle0604.v2,pk4834,check4834⟩

private noncomputable def pk4835 : Packet EdenMoment.prices 4835 Bundle0604.v3 :=
  witness% EdenMoment.prices 4835 Zone604.valid3 Bundle0604.v3
private theorem check4835 : test 4835 Bundle0604.v3 (EdenMoment.prices 4835) pk4835.result = true := by decide +kernel
theorem ok4835 : Done EdenMoment.prices 4835 := ⟨Bundle0604.v3,pk4835,check4835⟩
theorem ready : Complete prices 4832 4836 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4832) (EdenMoment.single ok4833)) (EdenMoment.merge (EdenMoment.single ok4834) (EdenMoment.single ok4835)))
end TiltSeg1208
#print axioms TiltSeg1208.ready
