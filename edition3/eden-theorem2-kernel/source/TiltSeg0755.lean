import TiltDB
import TiltImport
import Zone0377
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0755

private noncomputable def pk3020 : Packet EdenMoment.prices 3020 Bundle0377.v4 :=
  witness% EdenMoment.prices 3020 Zone377.valid4 Bundle0377.v4
private theorem check3020 : test 3020 Bundle0377.v4 (EdenMoment.prices 3020) pk3020.result = true := by decide +kernel
theorem ok3020 : Done EdenMoment.prices 3020 := ⟨Bundle0377.v4,pk3020,check3020⟩

private noncomputable def pk3021 : Packet EdenMoment.prices 3021 Bundle0377.v5 :=
  witness% EdenMoment.prices 3021 Zone377.valid5 Bundle0377.v5
private theorem check3021 : test 3021 Bundle0377.v5 (EdenMoment.prices 3021) pk3021.result = true := by decide +kernel
theorem ok3021 : Done EdenMoment.prices 3021 := ⟨Bundle0377.v5,pk3021,check3021⟩

private noncomputable def pk3022 : Packet EdenMoment.prices 3022 Bundle0377.v6 :=
  witness% EdenMoment.prices 3022 Zone377.valid6 Bundle0377.v6
private theorem check3022 : test 3022 Bundle0377.v6 (EdenMoment.prices 3022) pk3022.result = true := by decide +kernel
theorem ok3022 : Done EdenMoment.prices 3022 := ⟨Bundle0377.v6,pk3022,check3022⟩

private noncomputable def pk3023 : Packet EdenMoment.prices 3023 Bundle0377.v7 :=
  witness% EdenMoment.prices 3023 Zone377.valid7 Bundle0377.v7
private theorem check3023 : test 3023 Bundle0377.v7 (EdenMoment.prices 3023) pk3023.result = true := by decide +kernel
theorem ok3023 : Done EdenMoment.prices 3023 := ⟨Bundle0377.v7,pk3023,check3023⟩
theorem ready : Complete prices 3020 3024 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3020) (EdenMoment.single ok3021)) (EdenMoment.merge (EdenMoment.single ok3022) (EdenMoment.single ok3023)))
end TiltSeg0755
#print axioms TiltSeg0755.ready
