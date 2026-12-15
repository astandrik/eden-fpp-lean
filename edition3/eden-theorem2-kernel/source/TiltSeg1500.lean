import TiltDB
import TiltImport
import Zone0750
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1500

private noncomputable def pk6000 : Packet EdenMoment.prices 6000 Bundle0750.v0 :=
  witness% EdenMoment.prices 6000 Zone750.valid0 Bundle0750.v0
private theorem check6000 : test 6000 Bundle0750.v0 (EdenMoment.prices 6000) pk6000.result = true := by decide +kernel
theorem ok6000 : Done EdenMoment.prices 6000 := ⟨Bundle0750.v0,pk6000,check6000⟩

private noncomputable def pk6001 : Packet EdenMoment.prices 6001 Bundle0750.v1 :=
  witness% EdenMoment.prices 6001 Zone750.valid1 Bundle0750.v1
private theorem check6001 : test 6001 Bundle0750.v1 (EdenMoment.prices 6001) pk6001.result = true := by decide +kernel
theorem ok6001 : Done EdenMoment.prices 6001 := ⟨Bundle0750.v1,pk6001,check6001⟩

private noncomputable def pk6002 : Packet EdenMoment.prices 6002 Bundle0750.v2 :=
  witness% EdenMoment.prices 6002 Zone750.valid2 Bundle0750.v2
private theorem check6002 : test 6002 Bundle0750.v2 (EdenMoment.prices 6002) pk6002.result = true := by decide +kernel
theorem ok6002 : Done EdenMoment.prices 6002 := ⟨Bundle0750.v2,pk6002,check6002⟩

private noncomputable def pk6003 : Packet EdenMoment.prices 6003 Bundle0750.v3 :=
  witness% EdenMoment.prices 6003 Zone750.valid3 Bundle0750.v3
private theorem check6003 : test 6003 Bundle0750.v3 (EdenMoment.prices 6003) pk6003.result = true := by decide +kernel
theorem ok6003 : Done EdenMoment.prices 6003 := ⟨Bundle0750.v3,pk6003,check6003⟩
theorem ready : Complete prices 6000 6004 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6000) (EdenMoment.single ok6001)) (EdenMoment.merge (EdenMoment.single ok6002) (EdenMoment.single ok6003)))
end TiltSeg1500
#print axioms TiltSeg1500.ready
