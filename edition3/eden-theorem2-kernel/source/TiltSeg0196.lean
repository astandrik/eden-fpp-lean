import TiltDB
import TiltImport
import Zone0098
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0196

private noncomputable def pk784 : Packet EdenMoment.prices 784 Bundle0098.v0 :=
  witness% EdenMoment.prices 784 Zone98.valid0 Bundle0098.v0
private theorem check784 : test 784 Bundle0098.v0 (EdenMoment.prices 784) pk784.result = true := by decide +kernel
theorem ok784 : Done EdenMoment.prices 784 := ⟨Bundle0098.v0,pk784,check784⟩

private noncomputable def pk785 : Packet EdenMoment.prices 785 Bundle0098.v1 :=
  witness% EdenMoment.prices 785 Zone98.valid1 Bundle0098.v1
private theorem check785 : test 785 Bundle0098.v1 (EdenMoment.prices 785) pk785.result = true := by decide +kernel
theorem ok785 : Done EdenMoment.prices 785 := ⟨Bundle0098.v1,pk785,check785⟩

private noncomputable def pk786 : Packet EdenMoment.prices 786 Bundle0098.v2 :=
  witness% EdenMoment.prices 786 Zone98.valid2 Bundle0098.v2
private theorem check786 : test 786 Bundle0098.v2 (EdenMoment.prices 786) pk786.result = true := by decide +kernel
theorem ok786 : Done EdenMoment.prices 786 := ⟨Bundle0098.v2,pk786,check786⟩

private noncomputable def pk787 : Packet EdenMoment.prices 787 Bundle0098.v3 :=
  witness% EdenMoment.prices 787 Zone98.valid3 Bundle0098.v3
private theorem check787 : test 787 Bundle0098.v3 (EdenMoment.prices 787) pk787.result = true := by decide +kernel
theorem ok787 : Done EdenMoment.prices 787 := ⟨Bundle0098.v3,pk787,check787⟩
theorem ready : Complete prices 784 788 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok784) (EdenMoment.single ok785)) (EdenMoment.merge (EdenMoment.single ok786) (EdenMoment.single ok787)))
end TiltSeg0196
#print axioms TiltSeg0196.ready
