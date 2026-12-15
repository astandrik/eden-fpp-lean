import TiltDB
import TiltImport
import Zone0501
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1002

private noncomputable def pk4008 : Packet EdenMoment.prices 4008 Bundle0501.v0 :=
  witness% EdenMoment.prices 4008 Zone501.valid0 Bundle0501.v0
private theorem check4008 : test 4008 Bundle0501.v0 (EdenMoment.prices 4008) pk4008.result = true := by decide +kernel
theorem ok4008 : Done EdenMoment.prices 4008 := ⟨Bundle0501.v0,pk4008,check4008⟩

private noncomputable def pk4009 : Packet EdenMoment.prices 4009 Bundle0501.v1 :=
  witness% EdenMoment.prices 4009 Zone501.valid1 Bundle0501.v1
private theorem check4009 : test 4009 Bundle0501.v1 (EdenMoment.prices 4009) pk4009.result = true := by decide +kernel
theorem ok4009 : Done EdenMoment.prices 4009 := ⟨Bundle0501.v1,pk4009,check4009⟩

private noncomputable def pk4010 : Packet EdenMoment.prices 4010 Bundle0501.v2 :=
  witness% EdenMoment.prices 4010 Zone501.valid2 Bundle0501.v2
private theorem check4010 : test 4010 Bundle0501.v2 (EdenMoment.prices 4010) pk4010.result = true := by decide +kernel
theorem ok4010 : Done EdenMoment.prices 4010 := ⟨Bundle0501.v2,pk4010,check4010⟩

private noncomputable def pk4011 : Packet EdenMoment.prices 4011 Bundle0501.v3 :=
  witness% EdenMoment.prices 4011 Zone501.valid3 Bundle0501.v3
private theorem check4011 : test 4011 Bundle0501.v3 (EdenMoment.prices 4011) pk4011.result = true := by decide +kernel
theorem ok4011 : Done EdenMoment.prices 4011 := ⟨Bundle0501.v3,pk4011,check4011⟩
theorem ready : Complete prices 4008 4012 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4008) (EdenMoment.single ok4009)) (EdenMoment.merge (EdenMoment.single ok4010) (EdenMoment.single ok4011)))
end TiltSeg1002
#print axioms TiltSeg1002.ready
