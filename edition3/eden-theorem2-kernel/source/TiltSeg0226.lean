import TiltDB
import TiltImport
import Zone0113
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0226

private noncomputable def pk904 : Packet EdenMoment.prices 904 Bundle0113.v0 :=
  witness% EdenMoment.prices 904 Zone113.valid0 Bundle0113.v0
private theorem check904 : test 904 Bundle0113.v0 (EdenMoment.prices 904) pk904.result = true := by decide +kernel
theorem ok904 : Done EdenMoment.prices 904 := ⟨Bundle0113.v0,pk904,check904⟩

private noncomputable def pk905 : Packet EdenMoment.prices 905 Bundle0113.v1 :=
  witness% EdenMoment.prices 905 Zone113.valid1 Bundle0113.v1
private theorem check905 : test 905 Bundle0113.v1 (EdenMoment.prices 905) pk905.result = true := by decide +kernel
theorem ok905 : Done EdenMoment.prices 905 := ⟨Bundle0113.v1,pk905,check905⟩

private noncomputable def pk906 : Packet EdenMoment.prices 906 Bundle0113.v2 :=
  witness% EdenMoment.prices 906 Zone113.valid2 Bundle0113.v2
private theorem check906 : test 906 Bundle0113.v2 (EdenMoment.prices 906) pk906.result = true := by decide +kernel
theorem ok906 : Done EdenMoment.prices 906 := ⟨Bundle0113.v2,pk906,check906⟩

private noncomputable def pk907 : Packet EdenMoment.prices 907 Bundle0113.v3 :=
  witness% EdenMoment.prices 907 Zone113.valid3 Bundle0113.v3
private theorem check907 : test 907 Bundle0113.v3 (EdenMoment.prices 907) pk907.result = true := by decide +kernel
theorem ok907 : Done EdenMoment.prices 907 := ⟨Bundle0113.v3,pk907,check907⟩
theorem ready : Complete prices 904 908 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok904) (EdenMoment.single ok905)) (EdenMoment.merge (EdenMoment.single ok906) (EdenMoment.single ok907)))
end TiltSeg0226
#print axioms TiltSeg0226.ready
