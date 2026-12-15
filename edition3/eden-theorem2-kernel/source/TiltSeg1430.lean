import TiltDB
import TiltImport
import Zone0715
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1430

private noncomputable def pk5720 : Packet EdenMoment.prices 5720 Bundle0715.v0 :=
  witness% EdenMoment.prices 5720 Zone715.valid0 Bundle0715.v0
private theorem check5720 : test 5720 Bundle0715.v0 (EdenMoment.prices 5720) pk5720.result = true := by decide +kernel
theorem ok5720 : Done EdenMoment.prices 5720 := ⟨Bundle0715.v0,pk5720,check5720⟩

private noncomputable def pk5721 : Packet EdenMoment.prices 5721 Bundle0715.v1 :=
  witness% EdenMoment.prices 5721 Zone715.valid1 Bundle0715.v1
private theorem check5721 : test 5721 Bundle0715.v1 (EdenMoment.prices 5721) pk5721.result = true := by decide +kernel
theorem ok5721 : Done EdenMoment.prices 5721 := ⟨Bundle0715.v1,pk5721,check5721⟩

private noncomputable def pk5722 : Packet EdenMoment.prices 5722 Bundle0715.v2 :=
  witness% EdenMoment.prices 5722 Zone715.valid2 Bundle0715.v2
private theorem check5722 : test 5722 Bundle0715.v2 (EdenMoment.prices 5722) pk5722.result = true := by decide +kernel
theorem ok5722 : Done EdenMoment.prices 5722 := ⟨Bundle0715.v2,pk5722,check5722⟩

private noncomputable def pk5723 : Packet EdenMoment.prices 5723 Bundle0715.v3 :=
  witness% EdenMoment.prices 5723 Zone715.valid3 Bundle0715.v3
private theorem check5723 : test 5723 Bundle0715.v3 (EdenMoment.prices 5723) pk5723.result = true := by decide +kernel
theorem ok5723 : Done EdenMoment.prices 5723 := ⟨Bundle0715.v3,pk5723,check5723⟩
theorem ready : Complete prices 5720 5724 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5720) (EdenMoment.single ok5721)) (EdenMoment.merge (EdenMoment.single ok5722) (EdenMoment.single ok5723)))
end TiltSeg1430
#print axioms TiltSeg1430.ready
