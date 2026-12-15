import TiltDB
import TiltImport
import Zone0735
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1470

private noncomputable def pk5880 : Packet EdenMoment.prices 5880 Bundle0735.v0 :=
  witness% EdenMoment.prices 5880 Zone735.valid0 Bundle0735.v0
private theorem check5880 : test 5880 Bundle0735.v0 (EdenMoment.prices 5880) pk5880.result = true := by decide +kernel
theorem ok5880 : Done EdenMoment.prices 5880 := ⟨Bundle0735.v0,pk5880,check5880⟩

private noncomputable def pk5881 : Packet EdenMoment.prices 5881 Bundle0735.v1 :=
  witness% EdenMoment.prices 5881 Zone735.valid1 Bundle0735.v1
private theorem check5881 : test 5881 Bundle0735.v1 (EdenMoment.prices 5881) pk5881.result = true := by decide +kernel
theorem ok5881 : Done EdenMoment.prices 5881 := ⟨Bundle0735.v1,pk5881,check5881⟩

private noncomputable def pk5882 : Packet EdenMoment.prices 5882 Bundle0735.v2 :=
  witness% EdenMoment.prices 5882 Zone735.valid2 Bundle0735.v2
private theorem check5882 : test 5882 Bundle0735.v2 (EdenMoment.prices 5882) pk5882.result = true := by decide +kernel
theorem ok5882 : Done EdenMoment.prices 5882 := ⟨Bundle0735.v2,pk5882,check5882⟩

private noncomputable def pk5883 : Packet EdenMoment.prices 5883 Bundle0735.v3 :=
  witness% EdenMoment.prices 5883 Zone735.valid3 Bundle0735.v3
private theorem check5883 : test 5883 Bundle0735.v3 (EdenMoment.prices 5883) pk5883.result = true := by decide +kernel
theorem ok5883 : Done EdenMoment.prices 5883 := ⟨Bundle0735.v3,pk5883,check5883⟩
theorem ready : Complete prices 5880 5884 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5880) (EdenMoment.single ok5881)) (EdenMoment.merge (EdenMoment.single ok5882) (EdenMoment.single ok5883)))
end TiltSeg1470
#print axioms TiltSeg1470.ready
