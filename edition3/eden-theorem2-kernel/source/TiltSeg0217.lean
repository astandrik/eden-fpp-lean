import TiltDB
import TiltImport
import Zone0108
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0217

private noncomputable def pk868 : Packet EdenMoment.prices 868 Bundle0108.v4 :=
  witness% EdenMoment.prices 868 Zone108.valid4 Bundle0108.v4
private theorem check868 : test 868 Bundle0108.v4 (EdenMoment.prices 868) pk868.result = true := by decide +kernel
theorem ok868 : Done EdenMoment.prices 868 := ⟨Bundle0108.v4,pk868,check868⟩

private noncomputable def pk869 : Packet EdenMoment.prices 869 Bundle0108.v5 :=
  witness% EdenMoment.prices 869 Zone108.valid5 Bundle0108.v5
private theorem check869 : test 869 Bundle0108.v5 (EdenMoment.prices 869) pk869.result = true := by decide +kernel
theorem ok869 : Done EdenMoment.prices 869 := ⟨Bundle0108.v5,pk869,check869⟩

private noncomputable def pk870 : Packet EdenMoment.prices 870 Bundle0108.v6 :=
  witness% EdenMoment.prices 870 Zone108.valid6 Bundle0108.v6
private theorem check870 : test 870 Bundle0108.v6 (EdenMoment.prices 870) pk870.result = true := by decide +kernel
theorem ok870 : Done EdenMoment.prices 870 := ⟨Bundle0108.v6,pk870,check870⟩

private noncomputable def pk871 : Packet EdenMoment.prices 871 Bundle0108.v7 :=
  witness% EdenMoment.prices 871 Zone108.valid7 Bundle0108.v7
private theorem check871 : test 871 Bundle0108.v7 (EdenMoment.prices 871) pk871.result = true := by decide +kernel
theorem ok871 : Done EdenMoment.prices 871 := ⟨Bundle0108.v7,pk871,check871⟩
theorem ready : Complete prices 868 872 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok868) (EdenMoment.single ok869)) (EdenMoment.merge (EdenMoment.single ok870) (EdenMoment.single ok871)))
end TiltSeg0217
#print axioms TiltSeg0217.ready
