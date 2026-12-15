import TiltDB
import TiltImport
import Zone0723
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1446

private noncomputable def pk5784 : Packet EdenMoment.prices 5784 Bundle0723.v0 :=
  witness% EdenMoment.prices 5784 Zone723.valid0 Bundle0723.v0
private theorem check5784 : test 5784 Bundle0723.v0 (EdenMoment.prices 5784) pk5784.result = true := by decide +kernel
theorem ok5784 : Done EdenMoment.prices 5784 := ⟨Bundle0723.v0,pk5784,check5784⟩

private noncomputable def pk5785 : Packet EdenMoment.prices 5785 Bundle0723.v1 :=
  witness% EdenMoment.prices 5785 Zone723.valid1 Bundle0723.v1
private theorem check5785 : test 5785 Bundle0723.v1 (EdenMoment.prices 5785) pk5785.result = true := by decide +kernel
theorem ok5785 : Done EdenMoment.prices 5785 := ⟨Bundle0723.v1,pk5785,check5785⟩

private noncomputable def pk5786 : Packet EdenMoment.prices 5786 Bundle0723.v2 :=
  witness% EdenMoment.prices 5786 Zone723.valid2 Bundle0723.v2
private theorem check5786 : test 5786 Bundle0723.v2 (EdenMoment.prices 5786) pk5786.result = true := by decide +kernel
theorem ok5786 : Done EdenMoment.prices 5786 := ⟨Bundle0723.v2,pk5786,check5786⟩

private noncomputable def pk5787 : Packet EdenMoment.prices 5787 Bundle0723.v3 :=
  witness% EdenMoment.prices 5787 Zone723.valid3 Bundle0723.v3
private theorem check5787 : test 5787 Bundle0723.v3 (EdenMoment.prices 5787) pk5787.result = true := by decide +kernel
theorem ok5787 : Done EdenMoment.prices 5787 := ⟨Bundle0723.v3,pk5787,check5787⟩
theorem ready : Complete prices 5784 5788 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5784) (EdenMoment.single ok5785)) (EdenMoment.merge (EdenMoment.single ok5786) (EdenMoment.single ok5787)))
end TiltSeg1446
#print axioms TiltSeg1446.ready
