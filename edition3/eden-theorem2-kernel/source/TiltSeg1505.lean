import TiltDB
import TiltImport
import Zone0752
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1505

private noncomputable def pk6020 : Packet EdenMoment.prices 6020 Bundle0752.v4 :=
  witness% EdenMoment.prices 6020 Zone752.valid4 Bundle0752.v4
private theorem check6020 : test 6020 Bundle0752.v4 (EdenMoment.prices 6020) pk6020.result = true := by decide +kernel
theorem ok6020 : Done EdenMoment.prices 6020 := ⟨Bundle0752.v4,pk6020,check6020⟩

private noncomputable def pk6021 : Packet EdenMoment.prices 6021 Bundle0752.v5 :=
  witness% EdenMoment.prices 6021 Zone752.valid5 Bundle0752.v5
private theorem check6021 : test 6021 Bundle0752.v5 (EdenMoment.prices 6021) pk6021.result = true := by decide +kernel
theorem ok6021 : Done EdenMoment.prices 6021 := ⟨Bundle0752.v5,pk6021,check6021⟩

private noncomputable def pk6022 : Packet EdenMoment.prices 6022 Bundle0752.v6 :=
  witness% EdenMoment.prices 6022 Zone752.valid6 Bundle0752.v6
private theorem check6022 : test 6022 Bundle0752.v6 (EdenMoment.prices 6022) pk6022.result = true := by decide +kernel
theorem ok6022 : Done EdenMoment.prices 6022 := ⟨Bundle0752.v6,pk6022,check6022⟩

private noncomputable def pk6023 : Packet EdenMoment.prices 6023 Bundle0752.v7 :=
  witness% EdenMoment.prices 6023 Zone752.valid7 Bundle0752.v7
private theorem check6023 : test 6023 Bundle0752.v7 (EdenMoment.prices 6023) pk6023.result = true := by decide +kernel
theorem ok6023 : Done EdenMoment.prices 6023 := ⟨Bundle0752.v7,pk6023,check6023⟩
theorem ready : Complete prices 6020 6024 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6020) (EdenMoment.single ok6021)) (EdenMoment.merge (EdenMoment.single ok6022) (EdenMoment.single ok6023)))
end TiltSeg1505
#print axioms TiltSeg1505.ready
