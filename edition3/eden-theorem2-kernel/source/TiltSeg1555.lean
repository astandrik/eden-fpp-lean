import TiltDB
import TiltImport
import Zone0777
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1555

private noncomputable def pk6220 : Packet EdenMoment.prices 6220 Bundle0777.v4 :=
  witness% EdenMoment.prices 6220 Zone777.valid4 Bundle0777.v4
private theorem check6220 : test 6220 Bundle0777.v4 (EdenMoment.prices 6220) pk6220.result = true := by decide +kernel
theorem ok6220 : Done EdenMoment.prices 6220 := ⟨Bundle0777.v4,pk6220,check6220⟩

private noncomputable def pk6221 : Packet EdenMoment.prices 6221 Bundle0777.v5 :=
  witness% EdenMoment.prices 6221 Zone777.valid5 Bundle0777.v5
private theorem check6221 : test 6221 Bundle0777.v5 (EdenMoment.prices 6221) pk6221.result = true := by decide +kernel
theorem ok6221 : Done EdenMoment.prices 6221 := ⟨Bundle0777.v5,pk6221,check6221⟩

private noncomputable def pk6222 : Packet EdenMoment.prices 6222 Bundle0777.v6 :=
  witness% EdenMoment.prices 6222 Zone777.valid6 Bundle0777.v6
private theorem check6222 : test 6222 Bundle0777.v6 (EdenMoment.prices 6222) pk6222.result = true := by decide +kernel
theorem ok6222 : Done EdenMoment.prices 6222 := ⟨Bundle0777.v6,pk6222,check6222⟩

private noncomputable def pk6223 : Packet EdenMoment.prices 6223 Bundle0777.v7 :=
  witness% EdenMoment.prices 6223 Zone777.valid7 Bundle0777.v7
private theorem check6223 : test 6223 Bundle0777.v7 (EdenMoment.prices 6223) pk6223.result = true := by decide +kernel
theorem ok6223 : Done EdenMoment.prices 6223 := ⟨Bundle0777.v7,pk6223,check6223⟩
theorem ready : Complete prices 6220 6224 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6220) (EdenMoment.single ok6221)) (EdenMoment.merge (EdenMoment.single ok6222) (EdenMoment.single ok6223)))
end TiltSeg1555
#print axioms TiltSeg1555.ready
