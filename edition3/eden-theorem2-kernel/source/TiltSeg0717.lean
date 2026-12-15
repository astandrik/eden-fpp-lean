import TiltDB
import TiltImport
import Zone0358
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0717

private noncomputable def pk2868 : Packet EdenMoment.prices 2868 Bundle0358.v4 :=
  witness% EdenMoment.prices 2868 Zone358.valid4 Bundle0358.v4
private theorem check2868 : test 2868 Bundle0358.v4 (EdenMoment.prices 2868) pk2868.result = true := by decide +kernel
theorem ok2868 : Done EdenMoment.prices 2868 := ⟨Bundle0358.v4,pk2868,check2868⟩

private noncomputable def pk2869 : Packet EdenMoment.prices 2869 Bundle0358.v5 :=
  witness% EdenMoment.prices 2869 Zone358.valid5 Bundle0358.v5
private theorem check2869 : test 2869 Bundle0358.v5 (EdenMoment.prices 2869) pk2869.result = true := by decide +kernel
theorem ok2869 : Done EdenMoment.prices 2869 := ⟨Bundle0358.v5,pk2869,check2869⟩

private noncomputable def pk2870 : Packet EdenMoment.prices 2870 Bundle0358.v6 :=
  witness% EdenMoment.prices 2870 Zone358.valid6 Bundle0358.v6
private theorem check2870 : test 2870 Bundle0358.v6 (EdenMoment.prices 2870) pk2870.result = true := by decide +kernel
theorem ok2870 : Done EdenMoment.prices 2870 := ⟨Bundle0358.v6,pk2870,check2870⟩

private noncomputable def pk2871 : Packet EdenMoment.prices 2871 Bundle0358.v7 :=
  witness% EdenMoment.prices 2871 Zone358.valid7 Bundle0358.v7
private theorem check2871 : test 2871 Bundle0358.v7 (EdenMoment.prices 2871) pk2871.result = true := by decide +kernel
theorem ok2871 : Done EdenMoment.prices 2871 := ⟨Bundle0358.v7,pk2871,check2871⟩
theorem ready : Complete prices 2868 2872 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2868) (EdenMoment.single ok2869)) (EdenMoment.merge (EdenMoment.single ok2870) (EdenMoment.single ok2871)))
end TiltSeg0717
#print axioms TiltSeg0717.ready
