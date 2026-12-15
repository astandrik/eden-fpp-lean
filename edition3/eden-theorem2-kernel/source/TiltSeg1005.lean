import TiltDB
import TiltImport
import Zone0502
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1005

private noncomputable def pk4020 : Packet EdenMoment.prices 4020 Bundle0502.v4 :=
  witness% EdenMoment.prices 4020 Zone502.valid4 Bundle0502.v4
private theorem check4020 : test 4020 Bundle0502.v4 (EdenMoment.prices 4020) pk4020.result = true := by decide +kernel
theorem ok4020 : Done EdenMoment.prices 4020 := ⟨Bundle0502.v4,pk4020,check4020⟩

private noncomputable def pk4021 : Packet EdenMoment.prices 4021 Bundle0502.v5 :=
  witness% EdenMoment.prices 4021 Zone502.valid5 Bundle0502.v5
private theorem check4021 : test 4021 Bundle0502.v5 (EdenMoment.prices 4021) pk4021.result = true := by decide +kernel
theorem ok4021 : Done EdenMoment.prices 4021 := ⟨Bundle0502.v5,pk4021,check4021⟩

private noncomputable def pk4022 : Packet EdenMoment.prices 4022 Bundle0502.v6 :=
  witness% EdenMoment.prices 4022 Zone502.valid6 Bundle0502.v6
private theorem check4022 : test 4022 Bundle0502.v6 (EdenMoment.prices 4022) pk4022.result = true := by decide +kernel
theorem ok4022 : Done EdenMoment.prices 4022 := ⟨Bundle0502.v6,pk4022,check4022⟩

private noncomputable def pk4023 : Packet EdenMoment.prices 4023 Bundle0502.v7 :=
  witness% EdenMoment.prices 4023 Zone502.valid7 Bundle0502.v7
private theorem check4023 : test 4023 Bundle0502.v7 (EdenMoment.prices 4023) pk4023.result = true := by decide +kernel
theorem ok4023 : Done EdenMoment.prices 4023 := ⟨Bundle0502.v7,pk4023,check4023⟩
theorem ready : Complete prices 4020 4024 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4020) (EdenMoment.single ok4021)) (EdenMoment.merge (EdenMoment.single ok4022) (EdenMoment.single ok4023)))
end TiltSeg1005
#print axioms TiltSeg1005.ready
