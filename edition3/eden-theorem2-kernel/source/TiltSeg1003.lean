import TiltDB
import TiltImport
import Zone0501
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1003

private noncomputable def pk4012 : Packet EdenMoment.prices 4012 Bundle0501.v4 :=
  witness% EdenMoment.prices 4012 Zone501.valid4 Bundle0501.v4
private theorem check4012 : test 4012 Bundle0501.v4 (EdenMoment.prices 4012) pk4012.result = true := by decide +kernel
theorem ok4012 : Done EdenMoment.prices 4012 := ⟨Bundle0501.v4,pk4012,check4012⟩

private noncomputable def pk4013 : Packet EdenMoment.prices 4013 Bundle0501.v5 :=
  witness% EdenMoment.prices 4013 Zone501.valid5 Bundle0501.v5
private theorem check4013 : test 4013 Bundle0501.v5 (EdenMoment.prices 4013) pk4013.result = true := by decide +kernel
theorem ok4013 : Done EdenMoment.prices 4013 := ⟨Bundle0501.v5,pk4013,check4013⟩

private noncomputable def pk4014 : Packet EdenMoment.prices 4014 Bundle0501.v6 :=
  witness% EdenMoment.prices 4014 Zone501.valid6 Bundle0501.v6
private theorem check4014 : test 4014 Bundle0501.v6 (EdenMoment.prices 4014) pk4014.result = true := by decide +kernel
theorem ok4014 : Done EdenMoment.prices 4014 := ⟨Bundle0501.v6,pk4014,check4014⟩

private noncomputable def pk4015 : Packet EdenMoment.prices 4015 Bundle0501.v7 :=
  witness% EdenMoment.prices 4015 Zone501.valid7 Bundle0501.v7
private theorem check4015 : test 4015 Bundle0501.v7 (EdenMoment.prices 4015) pk4015.result = true := by decide +kernel
theorem ok4015 : Done EdenMoment.prices 4015 := ⟨Bundle0501.v7,pk4015,check4015⟩
theorem ready : Complete prices 4012 4016 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4012) (EdenMoment.single ok4013)) (EdenMoment.merge (EdenMoment.single ok4014) (EdenMoment.single ok4015)))
end TiltSeg1003
#print axioms TiltSeg1003.ready
