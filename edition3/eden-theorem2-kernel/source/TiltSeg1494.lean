import TiltDB
import TiltImport
import Zone0747
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1494

private noncomputable def pk5976 : Packet EdenMoment.prices 5976 Bundle0747.v0 :=
  witness% EdenMoment.prices 5976 Zone747.valid0 Bundle0747.v0
private theorem check5976 : test 5976 Bundle0747.v0 (EdenMoment.prices 5976) pk5976.result = true := by decide +kernel
theorem ok5976 : Done EdenMoment.prices 5976 := ⟨Bundle0747.v0,pk5976,check5976⟩

private noncomputable def pk5977 : Packet EdenMoment.prices 5977 Bundle0747.v1 :=
  witness% EdenMoment.prices 5977 Zone747.valid1 Bundle0747.v1
private theorem check5977 : test 5977 Bundle0747.v1 (EdenMoment.prices 5977) pk5977.result = true := by decide +kernel
theorem ok5977 : Done EdenMoment.prices 5977 := ⟨Bundle0747.v1,pk5977,check5977⟩

private noncomputable def pk5978 : Packet EdenMoment.prices 5978 Bundle0747.v2 :=
  witness% EdenMoment.prices 5978 Zone747.valid2 Bundle0747.v2
private theorem check5978 : test 5978 Bundle0747.v2 (EdenMoment.prices 5978) pk5978.result = true := by decide +kernel
theorem ok5978 : Done EdenMoment.prices 5978 := ⟨Bundle0747.v2,pk5978,check5978⟩

private noncomputable def pk5979 : Packet EdenMoment.prices 5979 Bundle0747.v3 :=
  witness% EdenMoment.prices 5979 Zone747.valid3 Bundle0747.v3
private theorem check5979 : test 5979 Bundle0747.v3 (EdenMoment.prices 5979) pk5979.result = true := by decide +kernel
theorem ok5979 : Done EdenMoment.prices 5979 := ⟨Bundle0747.v3,pk5979,check5979⟩
theorem ready : Complete prices 5976 5980 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5976) (EdenMoment.single ok5977)) (EdenMoment.merge (EdenMoment.single ok5978) (EdenMoment.single ok5979)))
end TiltSeg1494
#print axioms TiltSeg1494.ready
