import TiltDB
import TiltImport
import Zone0252
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0505

private noncomputable def pk2020 : Packet EdenMoment.prices 2020 Bundle0252.v4 :=
  witness% EdenMoment.prices 2020 Zone252.valid4 Bundle0252.v4
private theorem check2020 : test 2020 Bundle0252.v4 (EdenMoment.prices 2020) pk2020.result = true := by decide +kernel
theorem ok2020 : Done EdenMoment.prices 2020 := ⟨Bundle0252.v4,pk2020,check2020⟩

private noncomputable def pk2021 : Packet EdenMoment.prices 2021 Bundle0252.v5 :=
  witness% EdenMoment.prices 2021 Zone252.valid5 Bundle0252.v5
private theorem check2021 : test 2021 Bundle0252.v5 (EdenMoment.prices 2021) pk2021.result = true := by decide +kernel
theorem ok2021 : Done EdenMoment.prices 2021 := ⟨Bundle0252.v5,pk2021,check2021⟩

private noncomputable def pk2022 : Packet EdenMoment.prices 2022 Bundle0252.v6 :=
  witness% EdenMoment.prices 2022 Zone252.valid6 Bundle0252.v6
private theorem check2022 : test 2022 Bundle0252.v6 (EdenMoment.prices 2022) pk2022.result = true := by decide +kernel
theorem ok2022 : Done EdenMoment.prices 2022 := ⟨Bundle0252.v6,pk2022,check2022⟩

private noncomputable def pk2023 : Packet EdenMoment.prices 2023 Bundle0252.v7 :=
  witness% EdenMoment.prices 2023 Zone252.valid7 Bundle0252.v7
private theorem check2023 : test 2023 Bundle0252.v7 (EdenMoment.prices 2023) pk2023.result = true := by decide +kernel
theorem ok2023 : Done EdenMoment.prices 2023 := ⟨Bundle0252.v7,pk2023,check2023⟩
theorem ready : Complete prices 2020 2024 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2020) (EdenMoment.single ok2021)) (EdenMoment.merge (EdenMoment.single ok2022) (EdenMoment.single ok2023)))
end TiltSeg0505
#print axioms TiltSeg0505.ready
